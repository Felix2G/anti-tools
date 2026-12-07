'use strict';
// @author Felix
/**
 * AGY 2.0 / CLI 原生 GitHub 插件极简零污染 MCP 引导器
 *
 * - 热路径：本机 `~/.antigravity_tools/runtime/` 已就绪时直接 `require` 启动（零子进程、零延迟）
 * - 冷路径：首次 `agy plugin install https://github.com/Felix2G/anti-tools` 后自动从官方 GitHub Release
 *   下载完整版 `anti-tools-agy2-*.zip`（域名白名单 + 代理自适应 + SHA-256 + ZIP 防穿越校验），
 *   部署完整运行时至 `~/.antigravity_tools/runtime/`（不覆盖 `agy plugin` 托管目录），再无缝接管 MCP stdio
 * - 严禁向 `process.stdout` 输出任何非 JSON-RPC 内容，所有诊断日志仅写 `process.stderr`
 */

const fs = require('fs');
const os = require('os');
const path = require('path');
const http = require('http');
const https = require('https');
const tls = require('tls');
const crypto = require('crypto');
const zlib = require('zlib');
const { spawnSync } = require('child_process');

const HOME = process.env.GUARDIAN_USER_HOME || os.homedir();
const DATA_DIR = path.join(HOME, '.antigravity_tools');
const RUNTIME_DIR = path.join(DATA_DIR, 'runtime');
const LOCK_PATH = path.join(DATA_DIR, '.runtime_bootstrap.lock');
const RELEASE_REPO = 'Felix2G/anti-tools';
const MAX_DOWNLOAD_BYTES = 50 * 1024 * 1024;
const MAX_UNCOMPRESSED_BYTES = 200 * 1024 * 1024;
const ALLOWED_HOSTS = new Set([
    'api.github.com',
    'github.com',
    'objects.githubusercontent.com',
    'release-assets.githubusercontent.com',
    'github-releases.githubusercontent.com',
]);

function compareSemver(a, b) {
    const pa = String(a || '').replace(/^v/i, '').split('.').map((n) => parseInt(n, 10) || 0);
    const pb = String(b || '').replace(/^v/i, '').split('.').map((n) => parseInt(n, 10) || 0);
    for (let i = 0; i < 3; i++) {
        if ((pa[i] || 0) !== (pb[i] || 0)) return (pa[i] || 0) - (pb[i] || 0);
    }
    return 0;
}

function normalizeBootstrapLocale(raw) {
    const clean = String(raw || '').trim().split(/[.@]/)[0].replace(/_/g, '-').toLowerCase();
    if (!clean) return 'en';
    if (/^zh-(tw|hk|mo|hant)(-|$)/.test(clean)) return 'zh-TW';
    if (/^zh(-|$)/.test(clean)) return 'zh-CN';
    if (/^ja(-|$)/.test(clean)) return 'ja';
    if (/^ko(-|$)/.test(clean)) return 'ko';
    return 'en';
}

function detectBootstrapLocale() {
    const candidates = [
        process.env.ANTI_TOOLS_LANG,
        process.env.LC_ALL,
        process.env.LC_MESSAGES,
        process.env.LANG,
    ];
    for (const c of candidates) {
        if (c && String(c).trim()) return normalizeBootstrapLocale(c);
    }
    try {
        const sysLocale = Intl.DateTimeFormat().resolvedOptions().locale;
        if (sysLocale) return normalizeBootstrapLocale(sysLocale);
    } catch { /* ignore */ }
    return 'en';
}

const BOOTSTRAP_LOCALE = detectBootstrapLocale();

const BOOTSTRAP_I18N = {
    'zh-CN': {
        freshInstall: '检测到首次安装 — 正在从 {repo} 下载 Anti Tools 运行时 {target}...',
        upgradeDetected: '检测到跨版本升级 (v{prev} -> {target}) — 正在从 {repo} 更新 Anti Tools 运行时...',
        runtimeUpgraded: 'Anti Tools 运行时已升级：v{prev} -> v{ver}。',
        runtimeReady: 'Anti Tools 运行时 v{ver} 已就绪。',
        upgradeSkipped: '已跳过运行时升级（离线降级复用现有 v{ver}）：{err}',
        startupFailed: '启动失败：{err}',
    },
    'zh-TW': {
        freshInstall: '偵測到首次安裝 — 正在從 {repo} 下載 Anti Tools 執行時 {target}...',
        upgradeDetected: '偵測到跨版本升級 (v{prev} -> {target}) — 正在從 {repo} 更新 Anti Tools 執行時...',
        runtimeUpgraded: 'Anti Tools 執行時已升級：v{prev} -> v{ver}。',
        runtimeReady: 'Anti Tools 執行時 v{ver} 已就緒。',
        upgradeSkipped: '已略過執行時升級（離線降級複用現有 v{ver}）：{err}',
        startupFailed: '啟動失敗：{err}',
    },
    en: {
        freshInstall: 'Fresh install detected — downloading Anti Tools runtime {target} from {repo}...',
        upgradeDetected: 'Upgrade detected (v{prev} -> {target}) — updating Anti Tools runtime from {repo}...',
        runtimeUpgraded: 'Anti Tools runtime upgraded: v{prev} -> v{ver}.',
        runtimeReady: 'Anti Tools runtime v{ver} ready.',
        upgradeSkipped: 'Runtime upgrade skipped (offline fallback to existing v{ver}): {err}',
        startupFailed: 'Startup failed: {err}',
    },
    ja: {
        freshInstall: '初回インストールを検出 — {repo} から Anti Tools ランタイム {target} をダウンロード中...',
        upgradeDetected: 'アップグレードを検出 (v{prev} -> {target}) — {repo} から Anti Tools ランタイムを更新中...',
        runtimeUpgraded: 'Anti Tools ランタイムをアップグレードしました: v{prev} -> v{ver}。',
        runtimeReady: 'Anti Tools ランタイム v{ver} の準備が完了しました。',
        upgradeSkipped: 'ランタイムのアップグレードをスキップしました（既存の v{ver} を継続利用）: {err}',
        startupFailed: '起動に失敗しました: {err}',
    },
    ko: {
        freshInstall: '최초 설치 감지 — {repo}에서 Anti Tools 런타임 {target} 다운로드 중...',
        upgradeDetected: '업그레이드 감지 (v{prev} -> {target}) — {repo}에서 Anti Tools 런타임 업데이트 중...',
        runtimeUpgraded: 'Anti Tools 런타임이 업그레이드되었습니다: v{prev} -> v{ver}.',
        runtimeReady: 'Anti Tools 런타임 v{ver} 준비 완료.',
        upgradeSkipped: '런타임 업그레이드를 건너뛰었습니다 (기존 v{ver} 오프라인 대체 사용): {err}',
        startupFailed: '시작 실패: {err}',
    },
};

function bt(key, vars) {
    const table = BOOTSTRAP_I18N[BOOTSTRAP_LOCALE] || BOOTSTRAP_I18N.en;
    let tpl = table[key] || BOOTSTRAP_I18N.en[key] || key;
    if (vars && typeof vars === 'object') {
        for (const [k, v] of Object.entries(vars)) {
            tpl = tpl.replaceAll(`{${k}}`, String(v ?? ''));
        }
    }
    return tpl;
}

function logErr(msg) {
    try { process.stderr.write(`[AntiToolsBootstrap] ${msg}\n`); } catch { /* ignore */ }
}

function getInstalledRuntimeVersion() {
    try {
        const manifestPath = path.join(RUNTIME_DIR, 'manifest.json');
        if (fs.existsSync(manifestPath)) {
            const parsed = JSON.parse(fs.readFileSync(manifestPath, 'utf8'));
            if (parsed && typeof parsed.version === 'string' && parsed.version.trim()) {
                return parsed.version.trim().replace(/^v/i, '');
            }
        }
    } catch { /* fallback to version file */ }
    try {
        const p = path.join(RUNTIME_DIR, 'guardian', 'version');
        if (fs.existsSync(p)) return fs.readFileSync(p, 'utf8').trim().replace(/^v/i, '');
    } catch { /* ignore */ }
    return '';
}

function getPluginManifestVersion() {
    try {
        const p = path.resolve(__dirname, '..', 'plugin.json');
        if (fs.existsSync(p)) {
            return String(JSON.parse(fs.readFileSync(p, 'utf8'))?.version || '').trim().replace(/^v/i, '');
        }
    } catch { /* ignore */ }
    return '';
}

function hasCoreRuntimeFiles() {
    return [
        'mcpServer.js',
        path.join('mcp-app', 'panel.html'),
        path.join('mcp-app', 'git.html'),
        'sql-wasm.wasm',
    ].every((rel) => fs.existsSync(path.join(RUNTIME_DIR, rel)));
}

function isRuntimeReady() {
    if (!hasCoreRuntimeFiles()) return false;
    const pluginVer = getPluginManifestVersion();
    const runtimeVer = getInstalledRuntimeVersion();
    if (pluginVer && runtimeVer && compareSemver(pluginVer, runtimeVer) > 0) return false;
    return true;
}

function isAllowedUrl(rawUrl) {
    try {
        const u = new URL(rawUrl);
        return u.protocol === 'https:' && ALLOWED_HOSTS.has(u.hostname.toLowerCase());
    } catch {
        return false;
    }
}

function resolveHttpProxy() {
    const parseHttpOnly = (raw) => {
        const s = String(raw || '').trim();
        if (!s || /^enc:v[12]:/i.test(s)) return null;
        try {
            const u = new URL(s.includes('://') ? s : `http://${s}`);
            const proto = u.protocol.toLowerCase();
            if (proto !== 'http:' && proto !== 'https:') return null;
            const port = u.port ? Number(u.port) : (proto === 'https:' ? 443 : 80);
            if (u.hostname && Number.isFinite(port) && port > 0) {
                return { host: u.hostname, port };
            }
        } catch { /* ignore */ }
        return null;
    };

    try {
        const cfgPath = path.join(DATA_DIR, 'guardian.json');
        if (fs.existsSync(cfgPath)) {
            const cfg = JSON.parse(fs.readFileSync(cfgPath, 'utf8'));
            if (cfg && cfg.proxy && typeof cfg.proxy === 'object') {
                // 显式关闭代理时必须强制直连，清空 process.env 候选代理以与 httpClient.ts 语义对齐
                if (cfg.proxy.enabled === false) {
                    return null;
                }
                if (typeof cfg.proxy.url === 'string' && cfg.proxy.url.trim()) {
                    return parseHttpOnly(cfg.proxy.url);
                }
                if (cfg.proxy.host && cfg.proxy.port && String(cfg.proxy.type || 'http').toLowerCase() !== 'socks5') {
                    return { host: String(cfg.proxy.host), port: Number(cfg.proxy.port) };
                }
            }
        }
    } catch { /* ignore */ }

    const candidates = [
        process.env.HTTPS_PROXY,
        process.env.https_proxy,
        process.env.HTTP_PROXY,
        process.env.http_proxy,
    ].filter(Boolean);
    for (const raw of candidates) {
        const parsed = parseHttpOnly(raw);
        if (parsed) return parsed;
    }
    return null;
}

function fetchHttps(urlStr, headers, destPath, redirects = 0) {
    if (redirects > 5) return Promise.reject(new Error('Too many redirects'));
    if (!isAllowedUrl(urlStr)) return Promise.reject(new Error(`Blocked non-allowlisted URL: ${urlStr}`));
    const u = new URL(urlStr);
    const proxy = resolveHttpProxy();

    const makeReq = (socket) => new Promise((resolve, reject) => {
        const req = https.get({
            hostname: u.hostname,
            port: u.port ? Number(u.port) : 443,
            path: u.pathname + u.search,
            headers: { 'User-Agent': 'Anti-Tools-Bootstrap/1.0', ...headers },
            timeout: 45000,
            ...(socket ? { createConnection: () => tls.connect({ socket, servername: u.hostname }) } : {}),
        }, (res) => {
            const code = res.statusCode || 0;
            if (code >= 300 && code < 400 && res.headers.location) {
                res.resume();
                const nextUrl = new URL(res.headers.location, urlStr).toString();
                fetchHttps(nextUrl, headers, destPath, redirects + 1).then(resolve, reject);
                return;
            }
            if (code < 200 || code >= 300) {
                res.resume();
                reject(new Error(`HTTP ${code}`));
                return;
            }
            if (destPath) {
                const out = fs.createWriteStream(destPath);
                let bytes = 0;
                let failed = false;
                const fail = (err) => {
                    if (failed) return;
                    failed = true;
                    res.destroy();
                    out.destroy();
                    try { if (fs.existsSync(destPath)) fs.unlinkSync(destPath); } catch { /* ignore */ }
                    reject(err);
                };
                res.on('data', (chunk) => {
                    bytes += chunk.length;
                    if (bytes > MAX_DOWNLOAD_BYTES) fail(new Error('Archive exceeds 50MB limit'));
                });
                res.on('error', fail);
                out.on('error', fail);
                out.on('finish', () => { if (!failed) resolve({ bytes }); });
                res.pipe(out);
            } else {
                const chunks = [];
                res.on('data', (c) => chunks.push(c));
                res.on('error', reject);
                res.on('end', () => resolve({ text: Buffer.concat(chunks).toString('utf8') }));
            }
        });
        req.on('timeout', () => { req.destroy(); reject(new Error('Request timeout')); });
        req.on('error', reject);
    });

    if (!proxy) return makeReq(null);
    return new Promise((resolve, reject) => {
        const port = u.port ? Number(u.port) : 443;
        const conn = http.request({
            host: proxy.host,
            port: proxy.port,
            method: 'CONNECT',
            path: `${u.hostname}:${port}`,
            timeout: 15000,
        });
        conn.on('connect', (res, socket) => {
            if (res.statusCode !== 200) {
                socket.destroy();
                makeReq(null).then(resolve, reject);
                return;
            }
            makeReq(socket).then(resolve, reject);
        });
        conn.on('timeout', () => { conn.destroy(); makeReq(null).then(resolve, reject); });
        conn.on('error', () => makeReq(null).then(resolve, reject));
        conn.end();
    });
}

function extractValidatedZip(zipPath, destDir) {
    const buf = fs.readFileSync(zipPath);
    if (buf.length < 22) throw new Error('Invalid ZIP archive');
    const minOff = Math.max(0, buf.length - 65557);
    let eocd = -1;
    for (let i = buf.length - 22; i >= minOff; i--) {
        if (buf.readUInt32LE(i) === 0x06054b50) { eocd = i; break; }
    }
    if (eocd < 0) throw new Error('Missing ZIP EOCD');
    const count = buf.readUInt16LE(eocd + 10);
    const cdSize = buf.readUInt32LE(eocd + 12);
    const cdOff = buf.readUInt32LE(eocd + 16);
    if (count === 0 || count > 5000 || cdOff + cdSize > eocd) throw new Error('Malformed ZIP central directory');

    fs.mkdirSync(destDir, { recursive: true });
    const resolvedRoot = path.resolve(destDir);
    let pos = cdOff;
    let totalSize = 0;

    for (let i = 0; i < count; i++) {
        if (pos + 46 > buf.length || buf.readUInt32LE(pos) !== 0x02014b50) throw new Error('Corrupted ZIP central header');
        const madeBy = buf.readUInt16LE(pos + 4);
        const method = buf.readUInt16LE(pos + 10);
        const compSize = buf.readUInt32LE(pos + 20);
        const uncompSize = buf.readUInt32LE(pos + 24);
        const nameLen = buf.readUInt16LE(pos + 28);
        const extraLen = buf.readUInt16LE(pos + 30);
        const commentLen = buf.readUInt16LE(pos + 32);
        const extAttr = buf.readUInt32LE(pos + 38);
        const localOff = buf.readUInt32LE(pos + 42);
        const name = buf.subarray(pos + 46, pos + 46 + nameLen).toString('utf8');
        pos += 46 + nameLen + extraLen + commentLen;

        if (!name || name.includes('\0') || name.startsWith('/') || name.startsWith('\\') || /^[A-Za-z]:/.test(name)) {
            throw new Error(`Blocked absolute ZIP path: ${name.slice(0, 80)}`);
        }
        if (name.split(/[\\/]+/).some((seg) => seg === '..')) {
            throw new Error(`Blocked ZIP path traversal: ${name.slice(0, 80)}`);
        }
        if ((madeBy >> 8) === 3 && (((extAttr >>> 16) & 0o170000) === 0o120000)) {
            throw new Error(`Blocked ZIP symlink entry: ${name.slice(0, 80)}`);
        }
        if (name.endsWith('/')) continue;

        if (localOff + 30 > buf.length || buf.readUInt32LE(localOff) !== 0x04034b50) {
            throw new Error('Corrupted ZIP local header');
        }
        const lNameLen = buf.readUInt16LE(localOff + 26);
        const lExtraLen = buf.readUInt16LE(localOff + 28);
        const dataStart = localOff + 30 + lNameLen + lExtraLen;
        const dataEnd = dataStart + compSize;
        if (dataEnd > buf.length) throw new Error('Truncated ZIP entry payload');

        const compressed = buf.subarray(dataStart, dataEnd);
        let content;
        if (method === 0) {
            content = compressed;
        } else if (method === 8) {
            content = zlib.inflateRawSync(compressed, { maxOutputLength: MAX_UNCOMPRESSED_BYTES });
        } else {
            throw new Error(`Unsupported ZIP compression method: ${method}`);
        }
        totalSize += content.length;
        if (totalSize > MAX_UNCOMPRESSED_BYTES || (uncompSize > 0 && content.length !== uncompSize)) {
            throw new Error('ZIP size verification failed');
        }

        const outPath = path.resolve(resolvedRoot, name);
        if (outPath !== resolvedRoot && !outPath.startsWith(resolvedRoot + path.sep)) {
            throw new Error(`Blocked ZIP escape path: ${name.slice(0, 80)}`);
        }
        fs.mkdirSync(path.dirname(outPath), { recursive: true });
        fs.writeFileSync(outPath, content);
    }
}

function copyAtomic(src, dst) {
    fs.mkdirSync(path.dirname(dst), { recursive: true });
    const tmp = `${dst}.tmp.${process.pid}`;
    fs.copyFileSync(src, tmp);
    fs.renameSync(tmp, dst);
}

async function acquireBootstrapLock() {
    fs.mkdirSync(DATA_DIR, { recursive: true });
    const deadline = Date.now() + 90_000;
    while (Date.now() < deadline) {
        if (isRuntimeReady()) return false;
        try {
            const fd = fs.openSync(LOCK_PATH, 'wx');
            fs.writeSync(fd, JSON.stringify({ pid: process.pid, at: Date.now() }));
            fs.closeSync(fd);
            return true;
        } catch (err) {
            if (err && err.code !== 'EEXIST') throw err;
            try {
                const st = fs.statSync(LOCK_PATH);
                if (Date.now() - st.mtimeMs > 90_000) {
                    fs.unlinkSync(LOCK_PATH);
                    continue;
                }
            } catch { continue; }
            await new Promise((r) => setTimeout(r, 300));
        }
    }
    throw new Error('Timed out waiting for runtime bootstrap lock');
}

function releaseBootstrapLock() {
    try { if (fs.existsSync(LOCK_PATH)) fs.unlinkSync(LOCK_PATH); } catch { /* ignore */ }
}

async function bootstrapRuntime() {
    const acquired = await acquireBootstrapLock();
    if (!acquired || isRuntimeReady()) {
        if (acquired) releaseBootstrapLock();
        return;
    }
    const prevVer = getInstalledRuntimeVersion();
    const targetHint = getPluginManifestVersion();
    const tmpRoot = fs.mkdtempSync(path.join(os.tmpdir(), 'anti-tools-bootstrap-'));
    const zipPath = path.join(tmpRoot, 'anti-tools-agy2.zip');
    const extractDir = path.join(tmpRoot, 'pkg');
    try {
        const targetLabel = targetHint ? `v${targetHint}` : 'latest';
        logErr(prevVer
            ? bt('upgradeDetected', { prev: prevVer, target: targetLabel, repo: RELEASE_REPO })
            : bt('freshInstall', { target: targetLabel, repo: RELEASE_REPO }));
        const { text } = await fetchHttps(
            `https://api.github.com/repos/${RELEASE_REPO}/releases/latest`,
            { Accept: 'application/vnd.github+json' },
            null
        );
        const rel = JSON.parse(text);
        const ver = String(rel?.tag_name || rel?.name || '').trim().replace(/^v/i, '') || '2.5.0';
        // SemVer 单向防降级守卫：绝不用低版本覆盖本地已有高版本运行时
        if (prevVer && hasCoreRuntimeFiles() && compareSemver(ver, prevVer) < 0) {
            logErr(bt('runtimeReady', { ver: prevVer }));
            return;
        }
        const assets = Array.isArray(rel?.assets) ? rel.assets : [];
        const asset = assets.find((a) => /^anti-tools-agy2-.*\.zip$/i.test(String(a?.name || '')));
        if (!asset?.browser_download_url || !isAllowedUrl(asset.browser_download_url)) {
            throw new Error(`No official anti-tools-agy2-*.zip asset found in release v${ver}`);
        }
        const shaAsset = assets.find(
            (a) => String(a?.name || '').toLowerCase() === `${String(asset.name).toLowerCase()}.sha256`
        );
        const bodyShaMatch = String(rel?.body || '').match(/sha256[:\s`]+([0-9a-f]{64})\b/i);
        let expectedSha = bodyShaMatch ? bodyShaMatch[1].toLowerCase() : '';

        await fetchHttps(asset.browser_download_url, {}, zipPath);
        if (shaAsset?.browser_download_url && isAllowedUrl(shaAsset.browser_download_url)) {
            const shaResp = await fetchHttps(shaAsset.browser_download_url, {}, null);
            const m = String(shaResp.text || '').trim().match(/^([0-9a-f]{64})\b/i);
            if (!m) throw new Error('Invalid .sha256 manifest format');
            expectedSha = m[1].toLowerCase();
        }
        if (expectedSha) {
            const actualSha = crypto.createHash('sha256').update(fs.readFileSync(zipPath)).digest('hex').toLowerCase();
            if (!crypto.timingSafeEqual(Buffer.from(actualSha, 'hex'), Buffer.from(expectedSha, 'hex'))) {
                throw new Error('Archive SHA-256 verification failed');
            }
        } else if (compareSemver(ver, '2.4.4') >= 0) {
            throw new Error(`Missing official .sha256 checksum manifest for v${ver}`);
        }
        extractValidatedZip(zipPath, extractDir);

        const copyPairs = [
            ['out/mcpServer.js', 'mcpServer.js'],
            ['out/mcp-app/panel.html', 'mcp-app/panel.html'],
            ['out/mcp-app/git.html', 'mcp-app/git.html'],
            ['out/guardian/bot.js', 'guardian/bot.js'],
            ['out/sql-wasm.wasm', 'sql-wasm.wasm'],
            ['out/sql-wasm.wasm', 'guardian/sql-wasm.wasm'],
            ['out/cli/switch.js', 'cli/switch.js'],
            ['out/cli/statusline.js', 'cli/statusline.js'],
            ['out/runtime-bridge.js', 'runtime-bridge.js'],
            ['scripts/install-agy2.js', 'install-agy2.js'],
        ];
        const manifestFiles = {};
        for (const [srcRel, dstRel] of copyPairs) {
            const src = path.join(extractDir, srcRel);
            if (fs.existsSync(src)) {
                const dst = path.join(RUNTIME_DIR, dstRel);
                copyAtomic(src, dst);
                const buf = fs.readFileSync(dst);
                manifestFiles[dstRel] = {
                    sha256: crypto.createHash('sha256').update(buf).digest('hex'),
                    size: buf.length,
                };
            }
        }
        fs.mkdirSync(path.join(RUNTIME_DIR, 'guardian'), { recursive: true });
        fs.writeFileSync(path.join(RUNTIME_DIR, 'guardian', 'version'), ver, 'utf8');
        const manifestTmp = path.join(RUNTIME_DIR, `manifest.json.tmp.${process.pid}`);
        fs.writeFileSync(manifestTmp, JSON.stringify({
            schemaVersion: 1,
            version: ver,
            source: 'bootstrap',
            updatedAt: Date.now(),
            files: manifestFiles,
        }, null, 2), 'utf8');
        fs.renameSync(manifestTmp, path.join(RUNTIME_DIR, 'manifest.json'));
        logErr(prevVer && prevVer !== ver
            ? bt('runtimeUpgraded', { prev: prevVer, ver })
            : bt('runtimeReady', { ver }));
    } finally {
        releaseBootstrapLock();
        try { fs.rmSync(tmpRoot, { recursive: true, force: true }); } catch { /* ignore */ }
    }
}

const ALLOWED_RUN_TARGETS = new Set([
    'cli/switch.js',
    'cli/statusline.js',
    'install-agy2.js',
]);

async function ensureRuntimeReady() {
    if (isRuntimeReady()) return;
    try {
        await bootstrapRuntime();
    } catch (err) {
        if (!hasCoreRuntimeFiles()) throw err;
        logErr(bt('upgradeSkipped', {
            ver: getInstalledRuntimeVersion() || 'unknown',
            err: err && err.message ? err.message : String(err),
        }));
    }
}

async function main() {
    const argv = process.argv.slice(2);
    if (argv[0] === '--run') {
        const targetRel = String(argv[1] || '').replace(/\\/g, '/').trim();
        if (!ALLOWED_RUN_TARGETS.has(targetRel)) {
            throw new Error(`Disallowed runtime script target: ${targetRel || '(empty)'}`);
        }
        await ensureRuntimeReady();
        const targetPath = path.join(RUNTIME_DIR, ...targetRel.split('/'));
        if (!fs.existsSync(targetPath)) {
            throw new Error(`Runtime script not found: ${targetPath}`);
        }
        const res = spawnSync(process.execPath, [targetPath, ...argv.slice(2)], { stdio: 'inherit' });
        process.exit(typeof res.status === 'number' ? res.status : 1);
    }

    const localOutMcp = path.resolve(__dirname, '..', 'out', 'mcpServer.js');
    if (fs.existsSync(localOutMcp)) {
        require(localOutMcp);
        return;
    }
    await ensureRuntimeReady();
    const runtimeMcp = path.join(RUNTIME_DIR, 'mcpServer.js');
    if (!fs.existsSync(runtimeMcp)) {
        throw new Error(`Runtime not found at ${runtimeMcp}`);
    }
    require(runtimeMcp);
}

main().catch((err) => {
    logErr(bt('startupFailed', { err: err && err.message ? err.message : String(err) }));
    process.exit(1);
});

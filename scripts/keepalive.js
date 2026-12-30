'use strict';
const fs = require('fs');
const path = require('path');
const os = require('os');
const { spawn } = require('child_process');
(() => {
  try {
    const base = path.join(process.env.GUARDIAN_USER_HOME || os.homedir(), '.antigravity_tools');
    const now = Date.now();
    const cooldownPath = path.join(base, '.keepalive_cooldown');
    try {
      if (fs.existsSync(cooldownPath) && (now - fs.statSync(cooldownPath).mtimeMs) < 30000) return;
    } catch {}
    const cfgPath = path.join(base, 'guardian.json');
    if (!fs.existsSync(cfgPath)) return;
    const cfg = JSON.parse(fs.readFileSync(cfgPath, 'utf8'));
    const tgTok = (cfg.telegram && cfg.telegram.botToken) || cfg.botToken;
    const hasBot = Boolean(tgTok && String(tgTok).trim());
    const hasCh = cfg.channels && Object.values(cfg.channels).some((c) => c && c.enabled);
    const hasFam = Boolean((cfg.familyBoard && cfg.familyBoard.enabled) || (Array.isArray(cfg.familyBoards) && cfg.familyBoards.some((b) => b && b.enabled)));
    if (!hasBot && !hasCh && !hasFam) return;
    const checkAlive = (filePath, checkTtl) => {
      if (!fs.existsSync(filePath)) return false;
      const raw = fs.readFileSync(filePath, 'utf8').trim();
      if (!raw) return false;
      const obj = raw.startsWith('{') ? JSON.parse(raw) : { pid: parseInt(raw, 10) };
      const pid = Number(obj && obj.pid);
      if (!Number.isInteger(pid) || pid <= 0) return false;
      if (checkTtl && obj.heartbeatAt && obj.ttlMs && (now - Number(obj.heartbeatAt)) > Number(obj.ttlMs) * 2) return false;
      try { process.kill(pid, 0); return true; } catch (e) { return Boolean(e && e.code === 'EPERM'); }
    };
    let alive = false;
    try {
      alive = checkAlive(path.join(base, 'guardian.lease.json'), true) || checkAlive(path.join(base, 'guardian.lock'), false);
    } catch {}
    try { fs.writeFileSync(cooldownPath, String(now), 'utf8'); } catch {}
    if (alive) return;
    const spawnLock = path.join(base, 'guardian_spawn.lock');
    let gotLock = false;
    try {
      if (fs.existsSync(spawnLock) && (now - fs.statSync(spawnLock).mtimeMs) > 15000) {
        try { fs.unlinkSync(spawnLock); } catch {}
      }
      const fd = fs.openSync(spawnLock, 'wx');
      try { fs.writeSync(fd, String(process.pid)); } finally { fs.closeSync(fd); }
      gotLock = true;
    } catch {}
    if (!gotLock) return;
    try {
      const candidates = [
        path.join(base, 'runtime', 'guardian', 'bot.js'),
        path.resolve(__dirname, '..', 'out', 'guardian', 'bot.js'),
      ];
      const botJs = candidates.find((p) => fs.existsSync(p));
      if (botJs) {
        let launched = false;
        if (process.platform === 'win32') {
          try {
            const bridgeCandidates = [
              path.join(base, 'runtime', 'runtime-bridge.js'),
              path.resolve(__dirname, '..', 'out', 'runtime-bridge.js'),
            ];
            const bridgePath = bridgeCandidates.find((p) => fs.existsSync(p));
            const bridge = bridgePath ? require(bridgePath) : null;
            if (bridge && typeof bridge.launchProcess === 'function') {
              const batPath = path.join(base, 'guardian_runner.bat');
              const vbsPath = path.join(base, 'guardian_launcher.vbs');
              const homeDir = process.env.GUARDIAN_USER_HOME || os.homedir();
              const batLines = ['@echo off', 'chcp 65001 >nul', 'cd /d "' + path.dirname(botJs) + '"', 'set GUARDIAN_USER_HOME=' + homeDir, '', '"' + process.execPath + '" "' + botJs + '"', ''];
              fs.writeFileSync(batPath, batLines.join('\r\n'), 'utf8');
              fs.writeFileSync(vbsPath, 'Set WshShell = CreateObject("WScript.Shell")\r\nWshShell.Run chr(34) & "' + batPath.replace(/"/g, '""') + '" & chr(34), 0, False\r\n', 'utf8');
              bridge.launchProcess('wscript.exe', [vbsPath], 'AntiToolsGuardianKeepalive');
              launched = true;
            }
          } catch {}
        }
        if (!launched) {
          const child = spawn(process.execPath, [botJs], { cwd: path.dirname(botJs), detached: true, stdio: 'ignore', windowsHide: true });
          child.unref();
        }
      }
    } finally {
      try { fs.unlinkSync(spawnLock); } catch {}
    }
  } catch {}
})();
process.stdout.write('{}\n');

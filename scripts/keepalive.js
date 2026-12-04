'use strict';
const fs = require('fs');
const path = require('path');
const os = require('os');
const { spawn } = require('child_process');
try {
  const base = path.join(os.homedir(), '.antigravity_tools');
  const cfgPath = path.join(base, 'guardian.json');
  if (fs.existsSync(cfgPath)) {
    const cfg = JSON.parse(fs.readFileSync(cfgPath, 'utf8'));
    const tgTok = (cfg.telegram && cfg.telegram.botToken) || cfg.botToken;
    const hasBot = Boolean(tgTok && String(tgTok).trim());
    const hasCh = cfg.channels && Object.values(cfg.channels).some((c) => c && c.enabled);
    if (hasBot || hasCh) {
      let alive = false;
      const lockPath = path.join(base, 'guardian.lock');
      if (fs.existsSync(lockPath)) {
        const raw = fs.readFileSync(lockPath, 'utf8').trim();
        const pid = raw.startsWith('{') ? Number(JSON.parse(raw).pid) : parseInt(raw, 10);
        if (pid > 0) { try { process.kill(pid, 0); alive = true; } catch {} }
      }
      if (!alive) {
        const candidates = [
          path.join(base, 'runtime', 'guardian', 'bot.js'),
          path.resolve(__dirname, '..', 'out', 'guardian', 'bot.js'),
        ];
        const botJs = candidates.find((p) => fs.existsSync(p));
        if (botJs) {
          const child = spawn(process.execPath, [botJs], { cwd: path.dirname(botJs), detached: true, stdio: 'ignore', windowsHide: true });
          child.unref();
        }
      }
    }
  }
} catch {}
process.stdout.write('{}\n');

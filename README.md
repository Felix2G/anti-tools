# Anti Tools

[🇺🇸 English](#english) | [🇨🇳 简体中文](#中文说明)

## English

![Views](https://komarev.com/ghpvc/?username=Felix2CN&label=Views&color=blue&style=flat)

**Antigravity Account Management, Automation & Remote Control Extension**

Anti Tools is a full-featured toolkit for **Antigravity AI IDE**, **Antigravity 2.0 (AGY 2.0)**, and **Antigravity CLI (`agy`)** across **Windows, macOS, and Linux**, providing multi-account switching, local-first dual-bucket (`5H` + `Weekly`) quota monitoring, **Antigravity ↔ Gemini App two-way MCP handoff**, self-hosted Family Usage Board sync with **local-vs-group quota delta**, CDP automation, AI Chat, **standalone Read-Only Git MCP App**, **24/7 single-owner 5-channel Bot remote control** (Telegram / WeChat / QQ / WeCom / Feishu) with **pure CLI headless execution**, and full **multi-language support** (English / Chinese / Japanese / Korean).

- 🏪 **OpenVSX**: [open-vsx.org/extension/Felix2CN/anti-tools](https://open-vsx.org/extension/Felix2CN/anti-tools)
- 📦 **IDE Manual Install**: Download latest `anti-tools-2.6.7.vsix` from [Releases](https://github.com/Felix2G/anti-tools/releases) → `Extensions: Install from VSIX...`
- 🚀 **Pure AGY 2.0 & Pure AGY CLI (`agy --cli-only`) Install**: Send the one-prompt install message below directly to AGY 2.0, run the one-line installer (`install.ps1` / `install.sh`), or download `anti-tools-agy2-2.6.7.zip` from [Releases](https://github.com/Felix2G/anti-tools/releases) — **zero Node.js setup required** (automatically falls back to Antigravity's built-in `agy-node`)!

> 🤖 **Fastest Install — Copy & Send to Antigravity 2.0 (Zero Manual Setup)**:
>
> Please install Anti Tools for Antigravity 2.0 from https://github.com/Felix2G/anti-tools (read the README first). Run the official one-line installer for my OS (install.ps1 on Windows or install.sh on macOS/Linux), preferring local Node.js 20+ or automatically falling back to Antigravity's built-in agy-node. Keep my existing accounts, settings, and other plugins untouched, do not force-quit Antigravity, then verify with --status and tell me how to open the Anti Tools panel.

---

## 📸 Core Features Overview *(Click any thumbnail to zoom)*

| Preview *(Click to Zoom)* | Feature & Highlights |
|:---:|:---|
| [<img src="doc/images/panel-accounts.webp" width="240" alt="Multi-Account & Dual-Bucket Quotas" />](doc/images/panel-accounts.webp) | **🔐 Multi-Account & Dual-Bucket Quotas (`5H` + `W`)**<br/>Instant switching across IDE / AGY 2.0 / CLI with OS Keyring sync, Local-LS-first safe mode (0 background cloud calls by default), manual multi-account refresh, notes, device fingerprint isolation & password-gated JSON import/export. |
| [<img src="doc/images/panel-handoff.webp" width="240" alt="Antigravity to Gemini App Two-Way Handoff MCP" />](doc/images/panel-handoff.webp) | **🔗 Antigravity ↔ Gemini App Two-Way Handoff (MCP)**<br/>Independent background MCP service (works even when Antigravity is closed/out of quota) via official Connected Apps + OAuth 2.1 PKCE. Choose **Tailscale Fixed** or **Cloudflare Tunnel**, 1 URL for N projects, built-in quick guide, 3 hot-reload permission tiers, strict static client mode, idle auto-shutdown & real-time audit log. |
| [<img src="doc/images/panel-family-board.webp" width="240" alt="Family Usage Board & Local vs Group Quota Delta" />](doc/images/panel-family-board.webp) | **👨‍👩‍👧‍👦 Family Share Board & Local-vs-Group Quota Delta (`Δ`)**<br/>Opt-in self-hosted team usage sync with dual-pool (`5H` + `W`) gauges, **real-time local matched account actual remaining vs family board delta (`Δ`)**, member dual-pool bars, cloud/unattributed gap tracking & mobile dual-theme HTML reports. |
| [<img src="doc/images/panel-usage-analytics.webp" width="240" alt="Local Usage & 53W Cache Analytics" />](doc/images/panel-usage-analytics.webp) | **📊 Local Usage & 53-Week Cache Analytics**<br/>Read-only local telemetry: 53W activity heatmap, cache hit rate & estimated savings, short-gap cache-drop alerts, model throughput (`tok/s` / TTFT) & reference cost. |
| [<img src="doc/images/panel-bots-cron.webp" width="240" alt="Multi-Channel Bot Center" />](doc/images/panel-bots-cron.webp) | **📱 5-Channel Bot Center**<br/>Remote control via Telegram, WeChat iLink QR, QQ Bot, Feishu & WeCom, auto system proxy, one-tap test notify & batch channel toggle. |
| [<img src="doc/images/panel-hostui-pet.webp" width="240" alt="Dedicated Appearance Studio & ACG Pets" />](doc/images/panel-hostui-pet.webp) | **✨ Dedicated Appearance Studio, Live Preview & ACG Pets**<br/>Standalone Appearance tab with an interactive WYSIWYG live preview stage, per-host switches (`AGY 2.0` / `IDE`), effort-reactive glass wash & inline/floating quota capsule, starry effort slider, 6 built-in animated pets & custom `PNG/GIF/WebP/SVG` upload (`≤512KB`). |
| [<img src="doc/images/host-ui-composer.webp" width="240" alt="Optical Composer, Quota Capsule & Animated Pet" />](doc/images/host-ui-composer.webp) | **🐾 Effort-Reactive Glass Wash · Inline/Floating Quota Capsule · Interactive Pet**<br/>6-tier shallow-to-deep effort glass wash synced live with slider drag, default toolbar-inline dual-ring `5H` + `W` quota gauge (auto-floats on narrow windows & instant right-click toggle to draggable floating mode), and interactive composer pets (task patrol, scruff-lift pendulum drag + jelly landing, typing tracking, thinking sparkles, idle nap & petting). |
| [<img src="doc/images/host-effort-slider.webp" width="240" alt="Starry Thinking Effort Slider" />](doc/images/host-effort-slider.webp) | **🌌 Starry Thinking Effort Slider**<br/>Independently toggleable starry purple effort slider inside the model selector menu with automatic per-model tier detection (single-tier models auto-lock). |
| [<img src="doc/images/panel-memory.webp" width="240" alt="Local SQLite AI Memory Engine" />](doc/images/panel-memory.webp) | **🧠 Local SQLite AI Memory Engine (MCP)**<br/>100% local persistent memory with full-text search, project notes, AI session compression, `<private>` tag filtering & GitHub/cloud knowledge base sync. |
| [<img src="doc/images/ide-ai-chat.webp" width="240" alt="IDE Built-in AI Chat & Agent Mode" />](doc/images/ide-ai-chat.webp) | **💬 IDE AI Chat "Prism Glass Pro" & Agent Mode**<br/>Adaptive light/dark frosted glass UI, 12 provider presets (OpenAI/Claude/Gemini/Deepseek/Ollama), collapsible reasoning chains, streaming Markdown tables & syntax highlighting, `@` workspace context & `/` slash commands, context usage bar with one-click compression, Plan/Act tool timeline & multimodal image input. |
| [<img src="doc/images/ide-statusbar-hud.webp" width="240" alt="IDE StatusBar Dual-Bucket Quota & Agent Token Export" />](doc/images/ide-statusbar-hud.webp) | **📌 IDE StatusBar Quota Switcher & Live Token Export**<br/>Hover status bar to inspect 5H + Weekly quotas & switch displayed model with one click, or view live Agent token count, 95% cache hit rate & export transcripts to Desktop / Telegram / QQ / WeChat. |
| [<img src="doc/images/bot-telegram-remote.webp" width="240" alt="Telegram Bot & Guardian 24/7 Remote Inline Menu" />](doc/images/bot-telegram-remote.webp) | **🤖 Telegram Bot & Guardian 24/7 Remote Control**<br/>Instant IDE startup & quota push notifications, one-tap model switching, and Guardian 24/7 inline button menu (`/quotas`, `/switch`, `/screenshot`, `/boot`, `/cmd`, `/file_get`). |
| [<img src="doc/images/cli-statusline-switch.webp" width="240" alt="AGY CLI Btop StatusLine & Terminal Switch" />](doc/images/cli-statusline-switch.webp) | **⚡ AGY CLI Btop StatusLine & Fast Switching**<br/>Native bottom dual-bucket quota micro-bar for `agy` CLI + interactive `anti-switch` / `/antisw` terminal table with seamless OS Keyring credential sharing. |

---

## 🌟 Core Features

### 🔗 Antigravity ↔ Gemini App Two-Way Handoff (MCP) ✨ *New*
- **Seamless Quota-Exhaustion Continuity & Auto-Start (Zero Account-Ban Risk)**: Runs as an independent zero-dependency background daemon (`handoffServer.js`) via official **Gemini Connected Apps** + self-hosted **OAuth 2.1 + PKCE (`S256`)** — stays online even after closing/restarting Antigravity, with one-click **Remember & Auto-Start** and hot-switchable token lifetimes (`30d / 90d / 180d / 365d / Never`, auto-extending paired clients).
- **Cross-Platform Tunnel Choice (`Windows / macOS / Linux` × `AGY 2.0 / IDE / CLI`)**: Freely switch between **Tailscale Funnel (Fixed Domain — no re-pairing across restarts, auto-detects Funnel readiness with one-click enable link)**, **Cloudflare Quick Tunnel**, **Cloudflare Named Tunnel**, or **Local-Only**. Preview and copy the MCP URL, 8-digit PIN, and static Client ID/Secret directly from the dedicated **🔗 Handoff** tab (with built-in 4-step quick guide).
- **One MCP URL for Multiple Projects, Batch Editing & Parallel Session Archives**: Auto-discovers your Antigravity projects (auto-filtering home/system roots), hot-reloads checked workspaces without restarting, supports `workspace_list_projects`, **batch `workspace_read_files` (up to 8 files per call)**, **multi-keyword contextual `workspace_search`**, **multi-hunk `workspace_patch_file` (`edits`) & multi-file `workspace_batch_edit` (up to 8 files per call)** to maximize single-turn productivity, an auto-cleaned `.handoff/scratch/` temp script area + `python -m py_compile` / `type-check` / `test:unit` checks, per-topic **`.handoff/sessions/` multi-session archives** (`handoff_push(session=...)` + Antigravity-side `handoff_list_sessions` / `handoff_read_session` with unarchived change-trail fallback), and automatic pre-edit backup snapshots + one-step `workspace_rollback` (including newly created files).
- **6-Layer Security Hardening**: Strict Static Client Mode (public anonymous DCR disabled by default; enforces Client ID + Secret), OAuth rate limit (20 req/min), 5-strike PIN rotation + 15-min IP lockout, 3 hot-reload permission tiers (`Read-Only` / `Read-Write No Cmd` / `Full + Safe Cmd`), idle auto-shutdown tunnel timer, de-fingerprinted public endpoints, hard path blocks (`.git`/`.env*`/`*.key`/`.antigravity_tools`), and a real-time zero-secret audit log.

### ✨ Host UI Enhancer, Live Preview & Animated Composer Pets ✨ *Updated*
- **WYSIWYG Live Preview & Update Auto-Reload**: Dedicated Appearance tab includes a real-time interactive preview stage (light/dark toggle, state simulator, live account quota popover, pet petting & smooth 6-tier effort slider); both AGY 2.0 panel and IDE auto-detect newly installed plugin updates and offer one-click reload/restart.
- **Zero-ASAR Runtime Injection (Default OFF & Lossless Teardown)**: Enhances both **AGY 2.0** and **Antigravity IDE Agent** without touching `app.asar` or live databases. Independent per-host switches (`AGY 2.0` / `IDE Agent`), automatic yield when third-party beautifiers (e.g. Obsidian Prism) are detected, and 100% clean one-click `teardown()`.
- **6-Tier Effort-Reactive Glass Wash**: Seamless single-card watercolor glass wash & feathered underside glow that smoothly deepens from Minimal to Ultra and responds in real time as you drag the effort slider (near-zero idle GPU usage).
- **Inline / Floating Dual-Ring Mini Quota Capsule**: Defaults to a native ghost capsule seamlessly embedded next to the model selector with responsive narrow-window auto-float protection; right-click anytime to toggle instantly between toolbar-inline and free-floating draggable mode (with cross-restart position memory, expandable quota popover, and automatic pet avoidance).
- **Independent Starry Thinking Effort Slider**: Independently toggleable continuous-drag starry effort slider inside the model picker menu with per-model tier detection and live composer preview.
- **Animated Composer Pets (6 Built-in Original ACG Archetypes + Custom Upload)**:
  - **6 Built-in Vector Animated Pets**: Shadow Black Cat (`玄影黑猫`), Sakura Kitsune (`樱狐团子`), Soft Mochi Cat (`软糯麻薯`), Bongo Cat (`拍框 Bongo`), Peeking Big-Eyes Cat (`探头大眼`), and Retro Pixel Neko (`像素奶猫`), with 4 coat palettes and 3 size presets (`S / M / L`).
  - **Live Reactivity, Task Patrol Walking & Scruff-Lift Drag Physics**: Tracks typing in the composer, strolls leisurely along the composer edge while the agent runs tasks (with turn-around pauses, sparkles, fading paw prints, automatic capsule avoidance, smooth return & a right-click `🐾 Task Patrol` toggle), auto-naps (`Zzz`) after 45s idle, purrs with floating hearts (`♥`) when petted, and supports vivid scruff-lift dragging (stretched body, airplane ears, kicking paws, `>_<` sweat expression, velocity-driven spring pendulum sway, jelly landing bounce, cross-restart position memory) + right-click quick settings menu.
  - **Custom Image / Animated GIF Upload**: Upload your own transparent `PNG`, animated `GIF`, animated `WebP`, or static `SVG` (`≤ 512 KB`, magic-byte verified, SVG XSS-sanitized, SHA-256 fingerprint cached) via either the AGY 2.0 Control Panel or the IDE menu.
- **8-Check Environment Doctor & Auto-Fix**: One-click health diagnostics across CDP ports, proxy reachability, Guardian lease/IPC, OS Keyring permissions, duplicate MCP/Skill detection, multi-instance isolation, Host UI anchor status, and AGY CLI headless backend health (`cli_backend`).

### 👨‍👩‍👧‍👦 Self-Hosted Family / Team Usage Board Sync & Mobile Cloud Support *(Opt-in, Default Off)*
- **Protocol-Compatible Native Client & Vendored Pure Server (`family-server/`)**: Optionally connects to a self-hosted `agy-family`-compatible board (`agyfam://join?...` invite URI) from **Usage → Family Share** in the Control Panel or via `/family` across all 5 Bot channels, supporting **multi-board / multi-seat bindings** and **local multi-account selection**. A clean, zero-dependency pure-server copy (excluded from `.vsix`) is also preserved in [`family-server/`](./family-server/README.md) for Cloudflare Workers, Docker, or Node.js 22+ self-hosting, now including `cloud` source tracking (`/api/sync/cloud`).
- **Antigravity Mobile (Remote Control & Remote Agents Cloud) & Local-vs-Group Quota Delta (`Δ`)**: Use `/antifamily` or built-in MCP tools (`family_get_board`, `family_sync_now`, `family_get_login_url`) directly from desktop or Mobile Remote Control to inspect live shared pools, **compare your local matched account's actual remaining quota (`5H` + `W`) against the family board pool (`Δ = Local Actual − Family Board`)** across the Control Panel, exported dual-theme HTML reports & Bot summaries, view independent Gemini/Claude dual-pool member cards with expandable device details & collapsible 24h/model/token charts, cloud/unattributed gaps, and export dual-theme HTML reports. For **Remote Agents (Cloud)** sessions, download the zero-dependency personal skill bundle [`anti-family-cloud.zip`](https://github.com/Felix2G/anti-tools/releases/latest/download/anti-family-cloud.zip) in one line (`curl -fsSL https://github.com/Felix2G/anti-tools/releases/latest/download/anti-family-cloud.zip -o /tmp/afc.zip && unzip -oq /tmp/afc.zip -d .agents/skills && rm -f /tmp/afc.zip`) or export locally via `node scripts/install-agy2.js --export-cloud-skill` to upload under **Plugins > Skills** (authenticated via Antigravity **Network Secrets**).
- **Privacy & Compliance Guarantees**: **Disabled by default** (zero outbound traffic unless explicitly joined). Uploads **only** anonymous hourly numeric token/step aggregates and matched local remaining quota ratios—never prompts, replies, file paths, or Google OAuth credentials. All board secrets (`token` / `viewKey` / `adminKey`) are encrypted at rest inside `guardian.json` (`enc:v2:` OS master key), and the exact last uploaded JSON payload is inspectable anytime via **Inspect Payload**.
- **Account Isolation & Coexistence**: Automatically flushes the local attribution ledger before switching accounts across IDE / Guardian / CLI so personal accounts never mix into shared group usage, and detects standalone `~/.config/agy-family/client.json` installs to prevent duplicate counting.

### 🔐 Safe Local-First Account & Quota Management
- **Direct Switching in IDE**: Instant account switching via offline zero-lock database injection with dual-insurance architecture (no cloud quota call triggered on switch).
- **Local-LS-First Safe Mode (Default)**: Automatically reads real-time quota strictly from the locally running official Language Server / `agy --hub` (`127.0.0.1`) with **0 background Google cloud calls**. Multi-account cloud refresh is **manual-only by default** (with an opt-in risk-warned toggle, 3–6s random jitter, 429 backoff, and 30-min 403 cooldown).
- **Real-time Quota Monitoring**: Sidebar quota panel, low-quota warnings, status bar tooltips.
- **Device Fingerprint Management**: Built-in Device Profile binding and randomization.

### 🚀 Antigravity 2.0 (AGY 2.0) Native Control Panel, Read-Only Git MCP App & Standalone Plugin ✨ *2026-12*
- **Dual Native MCP Apps (`Anti Tools` & `Anti Tools · Git`)**: `Anti Tools` registers in both AGY 2.0's right side pane (`⋮ → Plugins`) and left global sidebar (`Plugins`), while `Anti Tools · Git` registers exclusively in the right side pane (`aux_pane`) to keep the left sidebar icon clean (auto light/dark theme, zero external CDN):
  - **7-Tab Zero-IDE Console (`ui://anti-tools/panel.html`)**: **⚡ Accounts** (`5H` + `Weekly` Local-LS-first safe mode, notes, device fingerprints, password-gated import/export), **📊 Usage & Family Board** (53-week heatmap, cache efficiency & cost + Family Share with **local actual vs group quota delta**), **🔗 Handoff** (Gemini App two-way MCP bridge with TS/CF tunnels, multi-project & security guardrails), **🤖 Bots** (5 channels + WeChat QR + proxy), **✨ Appearance** (dedicated Host UI enhancer & 6 ACG pets), **🛡️ Guardian** (daemon/logs/CDP/8-check Doctor/cleanup), and **🧠 Memory** (local SQLite AI memory & session viewer).
  - **Standalone Read-Only Git Inspector (`ui://anti-tools/git.html`)** ✨: 100% L0 read-only Git workspace viewer (`open_git_panel` + `git_action`) supporting status, unified diffs, commit history, branches, and Git Worktrees — with `pathGuard` symlink/boundary protection and automatic masking of sensitive files (`.env`, `*.pem`, `guardian.json`).
- **Tri-Host Zero-Conflict Coexistence (`IDE` + `AGY 2.0` + `AGY CLI`)**: Protected by atomic daemon lease (`guardian.lease.json`), tri-host ref-counting (`guardian_owners.json`), and standard `SessionStart` keepalive hook (legacy `PreInvocation` removed).
- **Smart Multi-Host Routing, Online Quota Cards & Terminal Switcher (`/use`, `/more`, `@agy` / `@ide` / `@cli`)**: `/start` and `/status` show active account, subscription tier, current model, `5H + Weekly` quota summary, live status across all installed terminals (AGY 2.0 / IDE / CLI), and push live startup quota cards whenever any of the 3 hosts comes online. Single-host users enjoy zero-distraction direct dispatch; when multiple terminals are online, the first message prompts to pick a target and pins it until you switch via the interactive **🔀 Switch Terminal** panel (`/use` / `/app` / `/terminals`), override one message with `@agy` / `@ide` / `@cli`, or smart-boot offline GUI hosts via `/boot [ide|agy]`.
- **One-Command Cross-Platform Installer (`install-agy2.js`)**: Supports both AGY 2.0 and pure CLI (`--cli-only`) deployment, preserving existing credentials/envs and never touching `~/.gemini/config/config.json`.

### ⚡ AGY CLI (`agy`) Headless `stream-json` Remote Engine, Status Line & Switching ✨ *2026-12*
- **Pure CLI Headless Execution Engine**: Runs `agy --input-format stream-json --output-format stream-json` directly with `cwd` workspace binding, unified proxy env inheritance, multi-turn `--resume`, mid-flight `/stop` preserving partial output, `/mode [auto|accept-edits|plan]`, `/effort [low|medium|high|xhigh|max]`, `/sessions`, inbound media saving to `tg_upload/`, and automatic dual-theme HTML status snapshots when OS screenshots are unavailable.
- **Btop-styled Micro Bar Status Line**: CLI native bottom status line rendering active account and live model quotas (Flash / Pro / Claude) with reset countdowns.
- **Cross-Platform Credential Sync**: Synchronizes credentials across IDE, AGY 2.0, and `agy` CLI to OS Credential Managers (Windows Generic Credential / macOS Keychain / Linux Secret Service).
- **Terminal Fast Switching**: Interactive `/antisw` skill and `cli/switch.js` terminal table for rapid account switching directly from the command line.

### 📱 Bot Center — 24/7 Single-Owner Multi-channel Remote Control ✨ *2026-12*
- **24/7 Single-Owner Guardian Architecture**: Guardian exclusively hosts Telegram, WeChat iLink, QQ Bot, WeCom, and Feishu 24/7 — eliminating IDE/Guardian Telegram polling `409 Conflict` and restart downtime. When IDE is open, it runs as a lightweight control-plane responder + async notification producer.
- **Telegram / WeChat iLink / QQ / WeCom / Feishu**: Full bidirectional text/image/voice/file messaging, dual-auth group guards, two-level model & effort picker, **paginated multi-host `/sessions` switcher** (inline buttons on Telegram + text pagination on WeChat/QQ/Feishu/WeCom across AGY 2.0 / IDE / CLI), and shared cross-channel commands:
  - Routing & Agent: `/use` (`/app`, `/terminals`), `/more`, `@agy` / `@ide` / `@cli`, `/send`, `/stop`, `/new`, `/continue`, `/latest`, `/models`, `/select`, `/export`, `/mode`, `/effort`, `/sessions`, `/cdp`, `/slash` / `//`
  - DevOps & Info: `/quotas`, `/family`, `/switch`, `/channels`, `/git` (`status`/`log`/`diff`/`worktrees`), `/memory` (`stats`/`recent`/`search`), `/proxy`, `/screenshot`, `/sendfile` / `/file_get`, `/boot`, `/shutdown`, `/recent`, `/open`, `/cmd`
- **Auto-restart / Hot Reload**: Updating Bot or proxy config reloads cleanly without manual daemon restarts.

### 🤖 High-performance Auto-Accept (CDP)
- **Deep CDP Injection**: Penetrates Shadow DOM and Iframes for millisecond-level automated clicking.
- **Queued Messages Protection** ✨: Safely excludes queued follow-up message cards and "Send Now" buttons while Agent is busy so messages sent mid-task stay safely queued without accidental dismissal.
- **Auto-Open Agent Chat**: Automatically opens Agent Chat if detected as closed.
- **Auto-Model Detection**: Real-time model reading and switching via CDP.
- **Security Guard**: Built-in dangerous command blacklist to prevent high-risk automation.
- **Token Usage Stats**: Status bar real-time `🧠 Token 👣 Files 💾 Storage`, refreshing every 10s.

### 🧠 Enterprise MCP Memory Engine ✨ *100% Local*
- **Standard MCP Architecture**: Decoupled persistent memory layer supporting `search` and `getDetail` (L1-L3) progressive retrieval.
- **AGY AI Agent Native Curation (`/antimem`)** ✨: Organize, deduplicate, resolve conflicts, and archive sessions directly with AGY's own AI Agent (zero third-party API key, preview before apply + auto backup), plus one-click instant duplicate cleanup in the Control Panel.
- **Auto-Session Compression**: AI-driven long-term memory dimensionality reduction via Gemini Flash to prevent context bloat.
- **Virtual Document Visualization**: Built-in `💡 16KB` status bar toggle for native VS Code Markdown memory base reading.
- **Privacy & Safety**: `<private>` tags for selective persistence and automatic Token desensitization.
- **Cloud Sync Support**: Cross-device memory synchronization via GitHub / Cloud Drive.

### 💬 AI Chat Assistant ("Prism Glass Pro")
- **Adaptive Light / Dark Frosted Glass UI & 12 Preset Templates**: OpenAI, Claude, Gemini, Deepseek, Kimi, Ollama, etc., with customizable max tokens, temperature, and one-click connection speed testing.
- **Deep Reasoning & Streaming Markdown**: Collapsible thinking chain cards with duration timers for reasoning models, plus smooth streaming Markdown with tables, task lists, strikethrough, syntax highlighting, and image lightbox preview.
- **Workspace `@` Context & `/` Slash Commands**: Fuzzy `@` context picker (`@file`, `@selection`, `@diagnostics`, `@openFiles`), `/` slash command menu, top context-window usage bar with one-click compression, and history search / inline rename / Markdown export.
- **Agent Mode & Tool Timeline** ✨: Plan/Act AI-driven tool calling (read/edit/create/delete files, run terminal commands) with aggregated per-step & total-duration timeline, fine-grained auto-approve shield pills, and multimodal image paste/drag-and-drop.

### 📖 Sandbox Preview & Professional Export ✨ *2026-04-15*
- **Isolated HTML Preview**: Safe Sandbox `iframe` preview for workspace HTML files with zero CSS/JS conflict.
- **Headless PDF Export**: Professional Edge/Chrome Headless-level PDF report generation with one-click.
- **Markdown Live Reload**: Real-time rendering with GitHub-themed styles.

### ☁️ Cloud Sync & Token Management *(IDE + AGY 2.0 Cross-Compatible)*
- **Cloud Folder Sync**: OneDrive / Google Drive / Dropbox / iCloud local sync folder with one-click auto-detection.
- **GitHub Gist Sync**: Private Gist with auto-create and update.
- **GitHub Knowledge Sync** ✨: Push/pull knowledge base, workflows, and skills to a private GitHub repo (with snapshot history & category restore).
- **AES-256 Encryption & Cross-Host Token Vault**: All synced data encrypted; tokens and security password can be managed directly in both Antigravity IDE and the AGY 2.0 Control Panel with bidirectional sync.
- **Bot Config Sync**: Telegram Bot token + multi-channel credentials (QQ / WeChat / WeCom / Feishu) are included in the encrypted sync payload.

### 🌐 Unified Environment-Variable Proxy & Bot `/proxy`
- **Cross-Platform & Zero Binary Injection**: Unified `HTTP_PROXY` / `HTTPS_PROXY` / `ALL_PROXY` / `NO_PROXY` configuration stored in `guardian.json` (`http://` / `https://` only, automatically bypassing `localhost,127.0.0.1,::1`).
- **Auto System Proxy & Circuit-Breaker Failover**: Automatically detects active Windows / macOS / Linux system proxy when set to `auto`, with automatic failover if an offline proxy port is detected.
- **Remote Bot & Panel Control**: Manage via `/proxy [status|on|off|set <url>|auto]` across all Bot channels (mutations protected by `/unlock`), MCP tools (`get_proxy_status` / `toggle_proxy`), or the MCP App panel.

### 🔐 Unified Security Password
- **IDE side**: Set via command palette; required for sensitive actions (API key copy, export).
- **Multi-Channel Bot**: Unified `/unlock`, `/lock`, `/setpwd` protection with lockout across Telegram, WeChat, QQ, Feishu & WeCom; remote `/cmd` execution is disabled by default (`anti-tools.telegram.allowRemoteCmd`).

### 🛡️ 24/7 Single-Owner Guardian Daemon
- **Cross-Platform Native Autostart & Atomic Lease** ✨: Silent background hosting via Windows Startup (`Anti Tools Guardian.vbs`), macOS LaunchAgent, and Linux `systemd --user`, guarded by `guardian.lease.json` and tri-host `guardian_owners.json` ref-counting.
- **Always-On 5-Channel Ownership**: Guardian permanently owns Telegram & all 4 non-TG channels with zero IDE handoff downtime or `409 Conflict`, while monitoring IDE heartbeats to clean up frozen processes and process async `notify_queue` alerts.
- **Adaptive Proxy & Failover**: Auto-detects system proxy across Windows / macOS / Linux with automatic failover when an offline proxy port is detected.

### 🖥️ Multi-instance Management ✨ *2026-03-19*
- **Instance Isolation**: Each instance has its own account, workspace, and CDP port.
- **TG Remote Scheduling**: `/instance_use` to switch active instance; `/instances` for global status.

### 🪟 Multi-window Management ✨ *2026-03-27*
- **Smart Window Discovery**: `/shutdown` and `/status` use CDP port scanning to detect all active project windows.
- **Selective Window Close**: Choose which project window to close via inline buttons.
- **Screenshot Focus**: `bringToFront` ensures the target window is captured correctly.

### 📖 Markdown Preview & Export ✨ *2026-03-27*
- **Rich Preview**: One-click GitHub-styled Markdown preview from the editor title bar.
- **HTML Export**: Export rendered Markdown as a standalone HTML file.
- **PDF Export**: Generate PDF via Edge/Chrome headless (cross-platform); falls back to browser print.
- **Live Reload**: Preview auto-refreshes as you edit the source file.

---

## 🌐 Language / 语言

The extension interface and Telegram Bot support **English and Chinese**. Language is auto-detected from your IDE locale, or you can manually set it in the extension settings.

| Setting | Options | Default |
|:---|:---|:---|
| `anti-tools.language` | `auto` / `zh-cn` / `en` | `auto` |
| `anti-tools.telegram.botLanguage` | `auto` / `zh-cn` / `en` | `auto` |

- **IDE UI** — Follows your IDE display language automatically.
- **Bot replies** — Follows `botLanguage` setting; `auto` tracks the IDE language.
- **First-run prompt** — Non-Chinese IDE users receive a one-time prompt to switch to English.

---

## 📋 System Requirements

| Item | Requirements |
|:---|:---|
| **OS** | Windows 10/11, macOS, Linux |
| **Host** | Antigravity AI IDE (VS Code-based), **Antigravity 2.0 (`AGY 2.0`)**, and/or **Antigravity CLI (`agy`)** |
| **Dependencies** | None ✅ (Self-contained bundles; standalone AGY 2.0 / CLI installer uses local Node.js 20+ or automatically falls back to Antigravity's built-in `agy-node`) |

---

## 🛠️ Pure Antigravity 2.0 & AGY CLI (`agy`) Installation (Without IDE)

If you **only** use **Antigravity 2.0** and/or **Antigravity CLI (`agy`)** (both share `~/.gemini/config/plugins/` instead of VS Code `.vsix`), install via any method below on Windows, macOS, or Linux:

1. **One-Line Fully Automated Install & Upgrade (Recommended — Zero Manual Steps)**:
   - **Windows (PowerShell)**:
     ```powershell
     irm https://raw.githubusercontent.com/Felix2G/anti-tools/main/install.ps1 | iex
     ```
   - **macOS / Linux**:
     ```bash
     curl -fsSL https://raw.githubusercontent.com/Felix2G/anti-tools/main/install.sh | bash
     ```
   *(Auto-detects fresh install vs in-place upgrade, works even while AGY 2.0 is running with zero folder-lock errors, requires no Node.js setup via built-in `agy-node`, and automatically configures Guardian autostart, CDP `:19000` & CLI StatusLine.)*
2. **Native `agy` CLI Direct Install (For Fresh Installation)**:
   ```bash
   agy plugin install https://github.com/Felix2G/anti-tools
   ```
   *(Requires `node` in PATH; automatically registers the native plugin manifest, icon, skills & MCP App control panel, and downloads the verified full runtime from Releases on first launch. For subsequent upgrades without manual steps, use Method 1 above or the Control Panel's one-click update.)*
3. **From Standalone Release Zip (Zero build dependencies, also drop-in ready)**:
   Download `anti-tools-agy2-2.6.7.zip` from [Releases](https://github.com/Felix2G/anti-tools/releases), unzip it, and run:
   ```bash
   node scripts/install-agy2.js            # Auto-detect AGY 2.0 / CLI
   node scripts/install-agy2.js --cli-only # Headless Pure CLI deployment (skips desktop :19000 launchers)
   ```
   *(Or unzip directly into `~/.gemini/config/plugins/anti-tools/` for instant `${PLUGIN_ROOT}` plug-and-play.)*
4. **From Release `.vsix`**:
   ```bash
   unzip anti-tools-2.6.7.vsix -d anti-tools-pkg
   node anti-tools-pkg/extension/scripts/install-agy2.js
   ```
5. **From Source Repository**:
   ```bash
   npm install && npm run compile
   npm run setup:agy2
   ```
- **Opening the Control Panel in AGY 2.0**:
  - After installation, reload MCP servers (or restart AGY 2.0) and open **Anti Tools** from either the right-top menu **`⋮ → Plugins > Anti Tools`** (side pane) or the left sidebar **`Plugins → Anti Tools`** (full page).
- **Using in Antigravity CLI (`agy`)**:
  - **Live Bottom Quota Status Line**: Auto-configured in `~/.gemini/antigravity-cli/settings.json` (`type: "command"`, `stack_with_default: true`) to render dual-bucket (`5H` + `Weekly`) gauges and reset countdowns below the prompt. Use `/statusline off` or `/statusline reset` inside `agy` to toggle anytime.
  - **Slash Commands inside `agy`**:
    - `/antisw` (or `/anti-tools:antisw`): List all accounts & live quotas; pass `<index|email>` to switch with OS Keyring sync, `--add` for browser OAuth onboarding, or `--sync` to import current login.
    - `/antibot` (or `/anti-tools:antibot`): Configure Telegram / WeChat QR / Feishu / WeCom / QQ Bots and manage Guardian daemon.
  - **Direct Terminal Commands (outside `agy`)**:
    - Interactive arrow-key account switcher: `node ~/.antigravity_tools/runtime/cli/switch.js`
    - Bot wizard / WeChat QR / Status / Update: `node ~/.antigravity_tools/runtime/install-agy2.js` (`--config` | `--wechat-login` | `--status` | `--check-update` | `--update`)
  - **Built-in MCP Tools**: Local SQLite memory (`memory_*`), cross-channel notifications (`notify_user_channel`), knowledge sync (`sync_knowledge_base`), and workspace cleanup (`clean_workspace_artifacts`) load automatically inside `agy`.
- **Automatic Update Alerts & One-Click In-Place Upgrade** (for AGY 2.0 & CLI-only users):
  - Automatically notifies you of new releases across the AGY 2.0 Control Panel top banner, AGY 2.0 bottom status bar badge, CLI status line & `/antisw` table, and Guardian Bot alerts.
  - Click **Update Now** inside the Control Panel or run `node ~/.antigravity_tools/runtime/install-agy2.js --update` to download the latest runtime in place and smoothly restart Guardian.
- **Bot Configuration & Management** (anytime after install via `~/.antigravity_tools/runtime/install-agy2.js` or `/antibot` in AGY 2.0 chat):
  - `--config` — Interactive multi-channel menu (Telegram + Proxy / WeChat iLink QR Scan / Feishu / WeCom / QQ)
  - `--wechat-login` — One-command personal WeChat QR scan binding (opens QR page in browser, auto-restarts daemon)
  - `--bot-token=XXX` `--user-ids=123456` `[--proxy=http://127.0.0.1:7890]` `-y` — Headless Telegram setup
  - `--check-update` / `--update` — Check for new releases or perform one-click in-place runtime upgrade
  - `--status` / `--restart` / `--uninstall` — Inspect status, restart daemon, or cleanly uninstall (preserving account/memory data)
- **Zero-State Account Onboarding & Switching** (`/antisw` in AGY 2.0 chat):
  - First run automatically imports your active AGY 2.0 Google account; run `/antisw --add` (or press `a` in interactive table) to bind additional Google accounts directly via browser OAuth.

---

## 🔒 System Operations Disclosure

| Action | Path | Description |
|:---|:---|:---|
| **Config** | `~/.antigravity_tools/` | Account data, fingerprints, `guardian.json`, etc. |
| **Guardian** | `~/.antigravity_tools/guardian/` (or `runtime/guardian/`) | Daemon deployment path |
| **AGY 2.0 Plugin** | `~/.gemini/config/plugins/anti-tools/` | Native AGY 2.0 MCP, `/antisw`, `/antibot` & keepalive hook |
| **Database** | `state.vscdb` & `~/.gemini/antigravity/` + OS Keyring | Login state injection & cross-platform credential sync |
| **CDP** | `argv.json` / `.lnk` / `.app` / `.desktop` | Adds `--remote-debugging-port=9000` (IDE) & `19000` (AGY 2.0) |

---

## 🚀 Telegram Bot Setup Guide

1. **Create Bot & Get Token**
   - Search for **@BotFather** in Telegram.
   - Send `/newbot`, set a name and a username (must end in `bot`).
   - Copy the HTTP API **Token** (e.g., `123456:ABC-DEF...`).
2. **Get Your User ID**
   - Search for **@userinfobot** or **@getmyid_bot**.
   - Send `/start` and copy your numerical **ID** (e.g., `123456789`).
3. **Configure in IDE**
   - Open Settings (`Ctrl + ,`), search for `Anti Tools Telegram`.
   - **Telegram: Enabled**: Check this to enable the bot.
   - **Telegram: Bot Token**: Paste the token from Step 1.
   - **Telegram: Allowed User Ids**: Paste your User ID from Step 2. (Mandatory for security).
   - **Telegram: Enable Guardian**: (Recommended) Check this to allow background daemon processing, auto-start, and remote IDE boot/control.
4. **Apply Settings**
   - **Restart the IDE** (or Reload Window).
   - Go to your Bot in Telegram and send `/start` or `/status` to verify the connection.

---

## 🤖 Telegram Bot Commands

### Basic & Multi-Host Routing
| Command | Description |
|:---|:---|
| `/start` | Show account/model/quota brief, live 3-host status & slim 3×2 main menu |
| `/status` | Guardian, IDE, AGY 2.0 & AGY CLI live status, account quota, windows & active target |
| `/use [agy\|ide\|cli\|auto]` | Open interactive terminal switcher or pin/reset target (alias `/app`, `/terminals`) |
| `/more` | Open secondary tools panel (export, file browser, proxy, channels, boot/shutdown & AGY CLI settings) |
| `@agy` / `@ide` / `@cli <msg>` | Per-message target override without changing pinned route |
| `/help` | Full help (Telegram `/` menu shows top 12 universal commands; all 30+ commands work via input) |

### Agent & Pure CLI Control
| Command | Description |
|:---|:---|
| `/send <msg>` | Send to Agent (supports `--model` param, or send text/media directly) |
| `/new` | Start a new conversation (IDE / AGY 2.0 / CLI) |
| `/continue` | Continue previous turn (CLI uses `--resume`) |
| `/stop` | Stop current generation (CLI returns partial output) |
| `/latest` | Get latest reply |
| `/models` | Available model list with quotas |
| `/select <query>` | Switch model by keyword, index, or ID |
| `/export` | Export current session as Markdown |
| `/mode [auto\|accept-edits\|plan]` | View or switch AGY CLI permission preset |
| `/effort [low\|medium\|high\|xhigh\|max]` | View or switch AGY CLI reasoning effort |
| `/sessions [list\|idx\|uuid]` | List or resume local AGY CLI sessions |
| `/cdp` / `/slash <cmd>` / `//<cmd>` | CDP element click (GUI) or passthrough slash commands |

### Account, Git, Memory & Proxy
| Command | Description |
|:---|:---|
| `/quotas` | All account quota summary + switch & local/cloud refresh |
| `/switch <id>` | Remote account switch |
| `/git [status\|log\|diff\|worktrees]` | Read-only Git inspector (sends dual-theme HTML diff attachment) |
| `/memory [stats\|recent\|search]` | Local SQLite AI memory query |
| `/proxy [status\|on\|off\|set\|auto]` | Unified env proxy status & hot control |
| `/screenshot` | Capture CDP/OS screenshot (auto HTML snapshot fallback on headless CLI) |
| `/instances` / `/instance_use` | Multi-instance status & switch |

### Remote Control (Guardian)
| Command | Description |
|:---|:---|
| `/boot [ide\|agy]` | Smart-boot offline GUI hosts (auto-starts single offline host or prompts when multiple are offline) |
| `/shutdown` | Remote close IDE / AGY 2.0 |
| `/recent` / `/open <dir>` | Open recent project with multi-host picker (AGY 2.0 / IDE / CLI workspace `cwd`) |
| `/new_project` | Interactive new project (with multi-host opener) |
| `/channels` | View multi-channel Bot live status (Telegram / WeChat / QQ / WeCom / Feishu) |
| `/cmd <cmd>` | Shell command (disabled by default, requires unlock) |
| `/file_get <path>` | Interactive workspace file browser / search / download |
| `/unlock` / `/lock` / `/setpwd <pwd>` | 🔐 Unified security password management |

---

## ⌨️ Keybindings

| Keys | Feature |
|:---|:---|
| `Ctrl+Alt+Shift+U` | Toggle Auto-Accept (ON/OFF) |

---

## 📄 Credits

- **Core inspiration**: [Antigravity-Manager](https://github.com/lbjlaq/Antigravity-Manager) by [lbjlaq](https://github.com/lbjlaq)
- **CDP inspiration**: [auto-accept-agent](https://github.com/Munkhin/auto-accept-agent) by [Munkhin](https://github.com/Munkhin)
- **UI reference**: [vscode-antigravity-cockpit](https://github.com/jlcodes99/vscode-antigravity-cockpit) by [jlcodes99](https://github.com/jlcodes99)
- **Family Usage Board protocol & self-hosted server**: [agy-family](https://github.com/xy-tuoren/agy-family) by [xy-tuoren](https://github.com/xy-tuoren) (MIT License; clean pure-server copy archived in [`family-server/`](./family-server/README.md))

---

## 📜 License

MIT License. For educational and efficiency purposes only. Please comply with platform terms of use.

**Author**: [Felix2CN](https://github.com/Felix2G) | **Changelog**: [CHANGELOG.md](CHANGELOG.md)

---

## 中文说明

[🇺🇸 English](#english) | [🇨🇳 简体中文](#中文说明)

Anti Tools 是面向 **Antigravity AI IDE**、**Antigravity 2.0 (AGY 2.0)** 与 **Antigravity CLI（`agy`）** 打造的全平台（**Windows / macOS / Linux**）三端统一效率套件，提供多账号极速切换、纯本机服务优先的双周期（`5H` + `周度 W`）实时配额监控、**Antigravity ↔ Gemini App 双向接力 MCP**、自托管家庭共享看板（含**本机实际剩余额度与家庭组差异对比**）、CDP 自动化、AI Chat、**独立只读 Git MCP App 面板**、**24/7 单主 5 渠道 Bot 远程控制**（Telegram / 微信 / QQ / 企微 / 飞书）与**纯 CLI 无头远程执行引擎**，以及完整的**多语言界面**（简/繁/英/日/韩）。

- 🏪 **Open VSX**: [open-vsx.org/extension/Felix2CN/anti-tools](https://open-vsx.org/extension/Felix2CN/anti-tools)
- 📦 **IDE 手动安装**：从 [Releases](https://github.com/Felix2G/anti-tools/releases) 下载 `anti-tools-2.6.7.vsix` → `Extensions: Install from VSIX...`
- 🚀 **纯 AGY 2.0 / 纯 AGY CLI（`agy --cli-only`）独立安装**：直接复制下方提示词发给 AGY 2.0 自动安装，或执行一行远程命令（`install.ps1` / `install.sh`）——**无需安装 IDE，也无需预先安装 Node.js**（自动回退使用 Antigravity 内置 `agy-node`）！

> 🤖 **最简安装 — 复制下面这段话直接发给 Antigravity 2.0 自动安装（零环境依赖）**：
>
> 请帮我安装 Anti Tools（Antigravity 2.0 版）：https://github.com/Felix2G/anti-tools 。先阅读 README，按当前操作系统执行官方一行安装脚本（Windows 用 install.ps1，macOS/Linux 用 install.sh），优先使用本机 Node.js 20+，若未安装则自动回退使用 Antigravity 自带的 agy-node。保留我现有的账号、设置与其他插件，不要强制关闭当前客户端；安装完成后执行 --status 核对结果并告诉我如何打开 Anti Tools 控制面板。

---

## 📸 全功能一览 *(点击任意小图可放大查看高清原图)*

| 功能预览 *(点击放大)* | 核心功能说明 |
|:---:|:---|
| [<img src="doc/images/panel-accounts.webp" width="240" alt="多账号与双池配额控制台" />](doc/images/panel-accounts.webp) | **🔐 多账号极速切换 & 双池配额（`5H` + `周度 W`）**<br/>支持 IDE / AGY 2.0 / CLI 三端凭据与系统 Keyring 同步、纯本机 LS 优先安全模式（默认 0 后台云端调用）、手动多账号刷新、备注、设备指纹隔离及加密 JSON 导入导出。 |
| [<img src="doc/images/panel-handoff.webp" width="240" alt="Gemini App 双向接力同步 MCP 面板" />](doc/images/panel-handoff.webp) | **🔗 Antigravity ↔ Gemini App 双向接力（MCP）**<br/>独立后台托管（关闭反重力仍在线），走官方 Connected Apps + 自建 OAuth 2.1 PKCE 零封号风险。自由切换 **Tailscale 固定域名 / Cloudflare 隧道**，1 链接管理多项目，内置 3 步操作指引、严格静态认证、三档热切换权限、空闲自动停机与实时审计日志。 |
| [<img src="doc/images/panel-family-board.webp" width="240" alt="家庭共享看板与实际账号差异对比" />](doc/images/panel-family-board.webp) | **👨‍👩‍👧‍👦 家庭共享看板 & 本机实际/家庭组额度差异（`Δ`）**<br/>自托管共享看板同步：双池水位卡片新增 **本机对应账号实际剩余额度 vs 家庭组看板差异量（`Δ`）** 一目了然，支持成员双池进度、云端/未归因缺口识别与手机双主题 HTML 报表。 |
| [<img src="doc/images/panel-usage-analytics.webp" width="240" alt="本地用量与53周热力图分析" />](doc/images/panel-usage-analytics.webp) | **📊 本地用量与 53 周缓存效率分析**<br/>纯只读解析本地日志：53 周活跃热力图、缓存命中率与省钱估算、掉缓存告警、各模型生成速度（`tok/s` / TTFT）与标准 API 参考费用。 |
| [<img src="doc/images/panel-bots-cron.webp" width="240" alt="5渠道Bot中心" />](doc/images/panel-bots-cron.webp) | **📱 5 渠道 Bot 远程控制中心**<br/>支持 Telegram、个人微信 iLink 扫码、QQ、飞书与企业微信远程操控对话与截图，支持系统代理自探测、一键测试推送与批量启停。 |
| [<img src="doc/images/panel-hostui-pet.webp" width="240" alt="独立界面美化页签与6款二次元宠物" />](doc/images/panel-hostui-pet.webp) | **✨ 独立「界面美化」页签 · 实时预览舞台与 6 款二次元宠物**<br/>内置所见即所得交互预览舞台，支持按端独立开关（`AGY 2.0` / `IDE`）、推理等级玻璃微浸染、内嵌/浮动双模配额胶囊、星空推理滑块、6 款原创动图宠物及本地 `PNG/GIF/WebP/SVG` 自定义上传（`≤512KB`）。 |
| [<img src="doc/images/host-ui-composer.webp" width="240" alt="光学输入框、配额胶囊与玄影黑猫" />](doc/images/host-ui-composer.webp) | **🐾 玻璃微浸染输入框 · 内嵌/浮动双环胶囊 · 互动桌面宠物**<br/>6 档推理等级由浅入深玻璃微浸染并与滑块拖拽实时联动；默认内嵌工具栏的双环 `5H` + `W` 配额胶囊（窄窗自动弹浮避让，右键秒切浮动可拖拽并跨重启记忆），以及支持任务巡逻、拎后颈晃荡与果冻落地、打字盯看/打盹/摸头互动的桌面宠物。 |
| [<img src="doc/images/host-effort-slider.webp" width="240" alt="模型菜单星空推理等级滑块" />](doc/images/host-effort-slider.webp) | **🌌 模型菜单星空紫推理等级滑块**<br/>支持独立开关控制，自动识别当前模型支持的思考档位并在模型下拉菜单底部挂载可拖拽星空滑块，单档位模型自动锁定。 |
| [<img src="doc/images/panel-memory.webp" width="240" alt="本地SQLite AI记忆库" />](doc/images/panel-memory.webp) | **🧠 本地 SQLite AI 记忆引擎（标准 MCP）**<br/>100% 本地长效记忆存储，支持全文语义检索、项目笔记碎片、AI 历史会话自动压缩、`<private>` 隐私屏蔽与 GitHub 知识库同步。 |
| [<img src="doc/images/ide-ai-chat.webp" width="240" alt="IDE内置AI Chat与Agent模式" />](doc/images/ide-ai-chat.webp) | **💬 IDE 内置 AI Chat「流光棱镜 Pro」& Agent 模式**<br/>明暗自适应全栈毛玻璃界面、12 种模型厂商模板、深度思考折叠卡片、流式 Markdown 表格与代码高亮、`@` 工作区上下文与 `/` 快捷指令、上下文进度条与一键压缩、Plan/Act 工具耗时时间线与多模态图片上传。 |
| [<img src="doc/images/ide-statusbar-hud.webp" width="240" alt="IDE状态栏双池配额切换与Agent Token会话导出" />](doc/images/ide-statusbar-hud.webp) | **📌 IDE 状态栏双池配额切换 & Agent Token 实时导出**<br/>悬浮状态栏一键切换展示任意模型 5H/周度配额；悬浮 `🧠 Token` 查看当前会话缓存命中率、步骤数，并一键导出对话到桌面、Telegram、QQ 或个人微信。 |
| [<img src="doc/images/bot-telegram-remote.webp" width="240" alt="Telegram机器人启动推送与Guardian 24h远程控制菜单" />](doc/images/bot-telegram-remote.webp) | **🤖 Telegram 机器人 & Guardian 24h 远程操控面板**<br/>IDE 启动自动推送 CDP/模型/配额卡片并支持一键切模型；IDE 关闭后 Guardian 守护进程 24h 在线，提供远程截图、切号、启动 IDE/AGY 2.0 与文件取回内联按钮。 |
| [<img src="doc/images/cli-statusline-switch.webp" width="240" alt="AGY CLI原生状态栏与终端切号" />](doc/images/cli-statusline-switch.webp) | **⚡ AGY CLI 原生 Btop 状态栏 & 终端极速切号**<br/>`agy` CLI 底部常驻渲染彩色双池配额刻度条与重置倒计时，配合 `anti-switch` / `/antisw` 终端交互表格一键切号并共享系统凭据。 |

---

## 🌟 核心功能

### 🔗 Antigravity ↔ Gemini App 双向接力同步（MCP） ✨ *全新*
- **反重力断粮无缝接力 & 记住自动启动（零封号风险）**：采用纯 Node 零依赖独立后台守护进程（`handoffServer.js`），完全走官方 **Gemini Connected Apps** 与自建 **OAuth 2.1 + PKCE（`S256`）** 认证，绝不触碰任何 Google/反重力内部凭据；关闭或重启反重力后依然独立在线，支持勾选 **记住并自动启动** 与 **30天 / 90天 / 180天 / 365天 / 永不过期** 令牌有效期热切换（自动顺延已绑定设备，免重新配对）。
- **三端系统 × 三宿主统一体验 & 自由选 TS / CF 通道**：完整支持 **Windows / macOS / Linux** 及 **AGY 2.0 / Antigravity IDE / AGY CLI**；在独立 **🔗 跨端接力** 页签自由选择 **Tailscale Funnel（固定域名，重启免重配，自动探测 Funnel 权限并附一键开通链接）**、**Cloudflare 临时隧道**、**Cloudflare 固定隧道** 或 **仅本地**，选中通道即可一键复制 MCP 网址、8 位一次性 PIN 与静态客户端 ID/密钥，内置 4 步快速操作指引。
- **1 个链接多项目、批量编辑/搜索 & 多会话独立存档**：自动发现本机项目工作区（自动过滤用户主目录与系统高危路径），支持运行中热勾选多项目与设默认项目；提供 **`workspace_read_files` 批量读文件**、**多词带上下文 `workspace_search`**、**同文件多处补丁（`edits`）与 `workspace_batch_edit` 多文件批量编辑/写入（单次最多 8 个文件）** 显著减少单轮往返步数，内置自动清理的 `.handoff/scratch/` 临时脚本区并支持 `python -m py_compile`、`type-check`、`test:unit` 等常用检查；支持按主题归档至 **`.handoff/sessions/` 多会话交接槽**（切回反重力通过 `handoff_list_sessions` / `handoff_read_session` 一句话接续并自动兜底未归档改动轨迹），以及改前自动快照与 `workspace_rollback`（含新建文件）秒级回滚。
- **6 重深度安全加固**：默认开启**严格静态客户端模式**（禁用公开匿名 DCR `/oauth/register`，强制校验静态客户端 ID + 密钥）、公网 OAuth 限流（20 次/分）、PIN 错 5 次自动轮换并冷却来源 IP 15 分钟、运行中三档权限热切换（`纯只读` / `仅读写禁命令` / `读写+白名单命令`）、空闲自动停机收回公网隧道、未认证接口去指纹化、硬拦截 `.git`/`.env*`/`*.key`/`.antigravity_tools`，以及零明文密钥泄露的实时审计日志。

### ✨ 宿主界面光学美化、实时预览与二次元桌面宠物 ✨ *焕新*
- **所见即所得实时预览与插件更新自动重载**：独立「界面美化」页签内置交互式实时预览舞台（明暗画布切换、多交互状态模拟、真实账号配额弹窗、宠物摸头与 6 档滑块拖拽）；AGY 2.0 面板与 IDE 端自动检测新版覆盖安装，顶部直接提示一键重载/重启生效。
- **零改包运行期轻量化注入（默认关闭 · 一键无痕还原）**：同时支持 **AGY 2.0** 与 **Antigravity IDE Agent**，绝不修改 `app.asar` 与在线数据库；支持按端独立开关（`🚀 AGY 2.0` / `💻 IDE Agent`）、检测到第三方美化插件（如 Obsidian Prism）自动退让，关闭时 100% 无损清理还原。
- **6 档推理等级「玻璃微浸染」**：单框无缝水彩空气渐层与卡片背面柔羽底晕，随推理等级从「极低」到「超高」由浅入深柔和变化，拖动滑块 0ms 实时联动，待机几乎零 GPU 占用。
- **工具栏内嵌 / 浮动双模双环配额胶囊**：复用本地缓存配额（零额外请求），默认以无框原生样式内嵌于模型选择按钮右侧，并在窗口变窄时自动精简与临时弹浮防挤压；右键随时秒切浮动拖拽模式（跨重启/跨窗口记忆位置），点击展开双池进度弹窗，启用桌面宠物时自动平滑避让。
- **独立可控的星空推理等级滑块**：与输入框美化拆分独立开关，自动感知当前模型可选推理档位并在模型下拉菜单底部挂载连续跟手拖拽的星空滑块，支持实时预览与单档位模型自动锁定。
- **输入框二次元动画桌面宠物（6 款内置原创 + 自定义上传动图）**：
  - **6 款内置原创矢量形象**：玄影小黑猫（大金瞳灵尾）、樱狐小团子（神社红绳铃铛）、软糯麻薯猫（肥腮粉肉垫）、拍框 Bongo 猫（打字双爪狂拍边框）、探头水汪汪大眼猫、复古像素小奶猫；支持 4 种毛色与小/中/大 3 档尺寸。
  - **真实状态互动、任务巡逻走动与「拎后颈晃荡」拖拽物理**：打字时眼神追踪光标/双爪拍框；Agent 执行任务时沿输入框边缘悠闲巡逻踱步（适配全部 6 款形象与自定义图片，自动避让同高度配额胶囊，伴随停顿星光与淡出脚印，右键可开关「🐾 任务巡逻走动」，任务结束小跑归位）；闲置 45 秒自动趴低打盹 `Zzz`、点击摸头触发开心眯眼与爱心 ♥；拖动时呈现拎起拉长、飞机耳、双爪乱蹬、冒汗 + `>_<` 呆萌表情、速度弹簧钟摆摆动及松手 Q 弹果冻落地回弹，且跨重启持久记忆拖拽位置。
  - **支持自定义上传本地图片/动图**：在 AGY 2.0 控制面板或 IDE 菜单一键上传透明 `PNG`、动态 `GIF`、动态 `WebP` 或静态 `SVG`（`≤ 512 KB`，魔数头校验 + SVG 去脚本/外链防 XSS + SHA-256 指纹缓存防重传），静态图亦自动叠加呼吸浮沉与摸头爱心特效。
- **8 项一键环境体检与自愈 (Doctor)**：一站式排查并修复 CDP 端口、代理连通性、Guardian 租约锁与 IPC、系统 Keyring 权限、MCP/Skill 重复冲突、多实例隔离、宿主美化锚点与 AGY CLI 无头执行引擎（`cli_backend`）状态。

### 👨‍👩‍👧‍👦 自托管家庭 / 团队共享看板同步与手机云端支持（默认关闭 · 自选开启）
- **原生协议级接入与内置纯服务端留档（`family-server/`）**：支持在控制面板 **「用量统计 → 家庭共享」** 粘贴自托管看板邀请码（`agyfam://join?...`），或在全部 5 个 Bot 渠道使用 `/family [list|序号|today|7d|cycle|30d|sync]` 查看共享池双池余量、☁️ 云端用量、云端/未归因配额缺口与成员进度；支持**多席位/多看板共存**及**本机多账号勾选白名单**。本仓库 [`family-server/`](./family-server/README.md) 同时内置了净化版零依赖纯服务端（不打入 `.vsix`），支持 Cloudflare Workers / Docker / Node.js 22+ 独立自托管，并新增 `cloud` 云端用量幂等记账（`/api/sync/cloud`）。
- **Antigravity Mobile 手机端与本机实际/家庭组额度差异对比（`Δ`）**：控制面板 **「用量统计 → 家庭共享」** 顶部双池卡片、手机/桌面导出的双主题 HTML 报表及 `/family` / `family_get_board` 文本汇总均支持自动匹配当前绑定对应的本机账号，纯本地只读展示 **本机实际剩余额度与家庭组看板显示余量的差异量（`Δ = 本机实际% − 家庭组%`）**；同时支持双池独立进度卡片（点击展开设备明细与折叠 24h/按日走势/模型/Token 构成图）、签发 90 秒免密网页短链；纯云端 **Remote Agents** 会话支持一行下载个人技能包 `curl -fsSL https://github.com/Felix2G/anti-tools/releases/latest/download/anti-family-cloud.zip -o /tmp/afc.zip && unzip -oq /tmp/afc.zip -d .agents/skills && rm -f /tmp/afc.zip`（或本机运行 `install-agy2.js --export-cloud-skill` 上传至桌面端 **Plugins > Skills**），结合官方 **Network Secrets** 安全使用。
- **隐私与合规边界**：**默认完全关闭**（未主动加入前零外发请求）；启用后**仅上传**匿名小时级数值统计（Token / 步数 / 估算参考值）及本机已匹配账号的公开剩余配额比例，**绝不上传**对话原文、代码路径或任何 Google OAuth 凭据；看板密钥均以 `enc:v2:` 系统主密钥加密存于 `guardian.json`，并支持随时点击 **「审计载荷」** 核验最近一次发送的完整 JSON。
- **跨号隔离与冲突保护**：在 IDE / Guardian / CLI 三端切号前自动落盘归属账本，避免个人号与共享号同小时用量混计；自动探测本机独立 `~/.config/agy-family/client.json` 配置并提示去重，防止重复计数。

### 🔐 安全本机优先的账号与配额管理
- **IDE 内极速零锁切换**：通过退出后离线零锁注入与启动兜底双保险机制实现安全切号，切号全程不发起云端配额请求，等待本机官方服务就绪后自动同步。
- **默认纯本机 LS 安全模式（0 后台云端调用）**：默认仅从本机运行中的官方 Language Server / `agy --hub`（`127.0.0.1`）读取当前账号实时配额并同步本地缓存；多账号云端刷新默认**仅手动触发**，并提供带风险二次确认提示的「自动云端刷新」开关、3–6 秒随机抖动、429 退避与明确 403 的 30 分钟风控冷却。
- **实时配额监控**：侧边栏配额面板、低配额警告、状态栏 Tooltip。
- **设备指纹管理**：内置 Device Profile 绑定与随机化。

### 🚀 Antigravity 2.0 (AGY 2.0) 原生控制面板、只读 Git MCP App 与独立插件 ✨ *2026-12*
- **双原生 MCP App 面板（`Anti Tools` 主控台 + `Anti Tools · Git` 只读面板）**：`Anti Tools` 主控台同时注册于 AGY 2.0 右侧辅助栏（`⋮ → Plugins`）与左侧全局导航栏（`Plugins`），`Anti Tools · Git` 独立注册于右侧辅助栏（`aux_pane`）以保持左侧导航单一图标；均自适应明暗双主题、零外链 CDN：
  - **7 大核心控制台标签页（`ui://anti-tools/panel.html`）**：**⚡ 账号配额**（纯本机 LS 安全模式、带风险提示的自动云端刷新开关、切号自动重启、备注、设备指纹绑定与安全密码保护下的导入导出）、**📊 用量统计**（53 周热力图、缓存效率与参考费用 + 家庭共享看板含**实际/家庭组额度差异对比**）、**🔗 跨端接力**（Gemini App 双向同步 MCP、TS/CF 通道、多项目热选与安全加固）、**🤖 Bot 中心**（5 渠道 + 个人微信扫码 + 代理）、**✨ 界面美化**（独立宿主美化与 6 款宠物上传）、**🛡️ 守护与系统**（Guardian 守护/日志/CDP/8 项 Doctor 体检/清理），以及 **🧠 记忆库与云同步**（本地 SQLite AI 记忆库检索、AGY AI Agent 原生智能整理与快速去重、30–200 条带项目筛选的会话用量导出、云同步 / Token 管理 / 安全密码设置）；左侧边栏入口原生感知并提示新版本更新。
  - **独立只读 Git 面板（`ui://anti-tools/git.html`）** ✨：100% L0 只读仓库浏览器（`open_git_panel` + `git_action`），支持变更状态、单文件/工作区 Diff、提交历史、分支与 Git Worktrees；内置 `pathGuard` 软链/边界校验与敏感文件（`.env`、`*.pem`、`guardian.json`）脱敏阻断。
- **三端零冲突共存（`IDE` + `AGY 2.0` + `AGY CLI`）**：通过原子守护租约锁（`guardian.lease.json`）、三端宿主引用计数（`guardian_owners.json`）与官方 `SessionStart` 保活 Hook（彻底移除旧 `PreInvocation`），实现三端并存零误杀、零 409 冲突。
- **三端实时配额卡、上线推送与交互式终端切换（`/use`、`/more`、`@agy` / `@ide` / `@cli`）**：`/start` 与 `/status` 实时展示当前账号、订阅等级、当前模型、`5H + 周度` 双池配额及全部已安装终端（AGY 2.0 / IDE / CLI）状态，三端任意上线即自动推送状态配额卡片；单端直发零打扰，多终端在线时首条消息弹窗选择并持久固定，随时可通过 **「🔀 切换终端」** 面板原地切换、`@agy`/`@ide`/`@cli` 单条临时跨端，或通过 `/boot [ide|agy]` 智能唤醒离线端自动续发。
- **跨平台一键安装引导（`install-agy2.js`）**：同时支持 AGY 2.0 与纯 CLI（`--cli-only`）无头部署，严格保留既有凭据与环境变量，绝不修改 `~/.gemini/config/config.json`。

### ⚡ AGY CLI（`agy`）无头 `stream-json` 远程执行引擎、状态栏与切号协同 ✨ *2026-12*
- **纯 CLI 无头远程执行引擎**：直连 `agy --input-format stream-json --output-format stream-json`，经 `cwd` 绑定工作区并自动继承统一代理环境变量；支持多轮 `--resume` 续聊、中途 `/stop` 保留已输出片段、`/mode [auto|accept-edits|plan]`、`/effort [low|medium|high|xhigh|max]`、`/sessions` 历史会话恢复、入站附件落盘 `tg_upload/`，以及无桌面环境 `/screenshot` 自动降级明暗双主题 HTML 快照。
- **Btop 风格微型刻度条状态栏**：CLI 原生底层常驻渲染当前账号与各模型（Flash / Pro / Claude）实时百分比配额及重置倒计时。
- **三端系统级凭据无缝共享**：切号时自动跨平台同步至系统凭据管理器（Windows Generic Credential / macOS Keychain / Linux Secret Service），实现 IDE、AGY 2.0 与 `agy` CLI 凭据 100% 共享。
- **终端交互式极速切号**：提供 `/antisw` 技能与 `cli/switch.js` 命令行切号表，终端方向键选号即时生效。

### 📱 Bot 中心 — 24/7 单主多渠道远程控制 ✨ *2026-12*
- **24/7 单主 Guardian 托管架构**：Guardian 统一独占托管 Telegram、个人微信 iLink、QQ Bot、企业微信与飞书全部 5 大渠道，彻底消除 IDE 与 Guardian 双端争抢 Polling 引发的 `409 Conflict` 与启停断档；IDE 运行时仅作为瘦控制面响应器与异步通知生产者。
- **全 5 渠道统一能力矩阵**（支持 IDE / AGY 2.0 / 纯 CLI 三端无缝协同，含**三端会话选择与自动分页 `/sessions`**）：
  - 路由与对话：`/use`（`/app`、`/terminals`、`/切换终端`）、`/more`、`@agy` / `@ide` / `@cli`、`/send`、`/stop`、`/new`、`/continue`、`/latest`、`/models`、`/select`、`/export`、`/mode`、`/effort`、`/sessions`、`/cdp`、`/slash` / `//`
  - 运维与只读查询：`/quotas`、`/family`、`/switch`、`/channels`、`/git`（`status`/`log`/`diff`/`worktrees`）、`/memory`（`stats`/`recent`/`search`）、`/proxy`、`/screenshot`、`/sendfile` / `/file_get`、`/boot`、`/shutdown`、`/recent`、`/open`、`/cmd`
- **配置热更新**：修改渠道或代理配置自动平滑生效，无需手动重启进程。

### 🤖 高性能自动接受（CDP）
- **深度 CDP 注入**：穿透 Shadow DOM 和 Iframe，毫秒级自动点击。
- **运行期排队消息安全保护** ✨：Agent 忙碌时自动跳过排队追发消息卡片与「立即发送」按钮，避免运行中补发的消息被误点丢失。
- **自动打开 Agent Chat**：检测到未打开时自动唤起。
- **自动模型检测**：通过 CDP 实时读取并切换当前模型。
- **安全守卫**：内置危险命令黑名单，防止高风险自动化。
- **Token 用量统计**：状态栏实时显示 `🧠 Token 👣 文件 💾 存储`，每 10 秒刷新。

### 🧠 企业级 MCP 记忆引擎 ✨ *100% 本地*
- **标准 MCP 架构**：解耦的长效记忆持久层，支持 `search` 与 `getDetail` (L1-L3) 渐进式检索。
- **AGY AI Agent 原生整理（`/antimem`）** ✨：无需配置第三方 API Key，在面板一键触发或直接输入 `/antimem`，由 AGY 自身 AI Agent 分析去重、消解冲突并归档会话摘要（先预览确认再落盘 + 自动备份），另支持面板一键快速去重。
- **Session 自动压缩**：基于 Gemini Flash 的 AI 驱动降维算法，防止长会话 context 爆裂。
- **原生可视化大盘**：内建 `💡 16KB` 状态栏常驻开关，支持 VS Code 原生级 Markdown 记忆库阅读。
- **隐私与脱敏**：支持 `<private>` 标签选择性持久化及敏感 Token 自动脱敏。
- **云端同步**：支持通过 GitHub 或云盘进行跨设备记忆库无缝同步。

### 💬 AI Chat 助手（「流光棱镜 Pro」）
- **明暗自适应毛玻璃界面 & 12 种预设模板**：支持 OpenAI、Claude、Gemini、Deepseek、Kimi、Ollama 等 12 种厂商模板，支持自定义最大输出长度、温度参数及一键「测试连接」测速。
- **深度思考链 & 流式 Markdown 引擎**：支持推理模型思考过程流式折叠展示与耗时统计，支持表格、任务清单、删除线、轻量代码语法高亮与图片灯箱预览。
- **工作区 `@` 上下文 & `/` 快捷指令**：支持 `@` 模糊搜索附加文件、选中代码、问题诊断与已打开文件，提供 `/` 指令菜单、顶部上下文容量进度条与一键手动压缩，以及会话搜索、内联重命名与 Markdown 导出。
- **Agent 模式与工具耗时时间线** ✨：Plan/Act 驱动的文件读写与终端执行，内置聚合工具调用时间线（单步/总耗时）、细粒度权限盾牌胶囊及多模态图片粘贴/拖拽上传。

### 📖 沙盒预览与专业导出 ✨ *2026-04-15*
- **隔离 HTML 预览**：针对工作区 HTML 文件的安全 `iframe` 沙盒预览，零样式干扰。
- **Headless PDF 导出**：一键调用 Edge/Chrome Headless 级内核生成专业 PDF 报告。
- **Markdown 实时预览**：支持 GitHub 风格主题的高性能渲染与实时刷新。

### ☁️ 云同步与 Token 管理 *（IDE 与 AGY 2.0 双端互通）*
- **云盘文件夹同步**：自动探测 OneDrive / Google Drive / Dropbox / iCloud 本地同步目录，一键加密上传与还原。
- **GitHub Gist 同步**：私有 Gist，自动创建与更新。
- **GitHub 知识库同步** ✨：将知识库、工作流、Skills 推送/拉取到 GitHub 私有仓库（支持历史快照与按分类还原）。
- **AES-256 加密与双端加密 Token 管理**：所有同步数据端到端加密；IDE 与 AGY 2.0 控制面板均支持 Token 与安全密码管理，且双端配置与 Token 双向同步。
- **Bot 配置同步**：Telegram Bot Token 及多渠道凭据（QQ / 微信 / 企微 / 飞书）一并纳入加密同步载荷。

### 🌐 统一环境变量代理 & Bot `/proxy` 控制
- **全平台零 DLL 注入**：基于 `guardian.json` 统一管理 `HTTP_PROXY` / `HTTPS_PROXY` / `ALL_PROXY` / `NO_PROXY`（仅支持 `http://` / `https://`，默认自动绕过 `localhost,127.0.0.1,::1`），覆盖 Guardian 出网与 CLI 子进程。
- **系统代理自适应与熔断降级**：默认 `auto` 模式自动探测 Windows / macOS / Linux 系统代理，端口离线时自动熔断顺位切换或回退直连。
- **多入口热控制**：支持全渠道 Bot `/proxy [status|on|off|set <url>|auto]`（变更受 `/unlock` 保护，群聊禁访）、MCP 工具及 AGY 2.0 控制面板即时热生效。

### 🔐 统一安全密码
- **IDE 端**：通过命令面板设置；敏感操作（复制 API Key、导出文件）需验证。
- **多渠道 Bot 端**：Telegram / 微信 / QQ / 飞书 / 企微统一支持 `/unlock`、`/lock`、`/setpwd` 解锁与防爆破锁定；远程 `/cmd` 执行默认关闭（需手动开启 `anti-tools.telegram.allowRemoteCmd`）。

### 🛡️ 24/7 单主 Guardian 守护进程
- **跨平台原生自启动与原子租约锁** ✨：支持 Windows 启动项（`Anti Tools Guardian.vbs`）、macOS LaunchAgent 与 Linux `systemd --user` 静默后台托管，并由 `guardian.lease.json` 与三端 `guardian_owners.json` 引用计数防冲突。
- **24/7 全渠道常驻托管**：Guardian 永久独占托管 Telegram 与 4 大非 TG 渠道，IDE 启停零中断、零 `409 Conflict`，同时巡检 IDE 假死残留并消费异步 `notify_queue` 通知。
- **自适应代理与熔断切换**：跨平台自动探测系统代理，遇失效代理端口自动顺位切换或降级直连。

### 🖥️ 多实例管理 ✨ *2026-03-19*
- **实例隔离**：每个实例绑定独立账号、工作区和 CDP 端口。
- **TG 远程调度**：`/instance_use` 切换操控实例；`/instances` 查看全局状态。

### 🪟 多窗口管理 ✨ *2026-03-27*
- **智能窗口发现**：`/shutdown` 和 `/status` 通过 CDP 端口扫描发现所有活动项目窗口。
- **选择性关闭窗口**：通过内联按钮选择要关闭的项目窗口。
- **截图聚焦**：`bringToFront` 确保目标窗口正确截取。

### 📖 Markdown 预览与导出 ✨ *2026-03-27*
- **富文本预览**：编辑器标题栏一键打开 GitHub 风格 Markdown 预览。
- **HTML 导出**：将渲染后的 Markdown 导出为独立 HTML 文件。
- **PDF 导出**：通过 Edge/Chrome headless 生成 PDF（跨平台）；未找到浏览器时自动降级。
- **实时刷新**：编辑源文件时预览自动同步更新。

---

## 🌐 语言设置

插件界面与 Telegram Bot 回复支持**中英文双语**，自动跟随 IDE 语言，也可手动设置。

| 设置项 | 可选值 | 默认值 |
|:---|:---|:---|
| `anti-tools.language` | `auto` / `zh-cn` / `en` | `auto` |
| `anti-tools.telegram.botLanguage` | `auto` / `zh-cn` / `en` | `auto` |

- **IDE 界面** — 自动跟随 IDE 显示语言。
- **Bot 回复** — 跟随 `botLanguage` 设置；`auto` 时与 IDE 语言联动。
- **首次使用提示** — 非中文 IDE 用户将收到一次切换至英文的提示。

---

## 📋 系统要求

| 项目 | 要求 |
|:---|:---|
| **操作系统** | Windows 10/11、macOS、Linux |
| **宿主环境** | Antigravity AI IDE（基于 VS Code）、**Antigravity 2.0（`AGY 2.0`）** 及/或 **Antigravity CLI（`agy`）** |
| **运行依赖** | 无 ✅（单文件自包含打包；纯 AGY 2.0 / CLI 安装脚本优先使用本机 Node.js 20+，未安装时自动回退复用 Antigravity 内置 `agy-node`） |

---

## 🛠️ 纯 Antigravity 2.0 & AGY CLI（`agy`）独立安装指南（未安装 IDE）

如果你的电脑**仅安装了 Antigravity 2.0 和/或 Antigravity CLI（`agy`）**（两者共用 `~/.gemini/config/plugins/` 原生插件体系，不支持直接导入 `.vsix`），在 Windows / macOS / Linux 下任选一种方式即可一键部署全部功能：

1. **方式一：一行命令全自动安装 / 无锁热升级（推荐，全程免手动操作）**
   - **Windows (PowerShell)**：
     ```powershell
     irm https://raw.githubusercontent.com/Felix2G/anti-tools/main/install.ps1 | iex
     ```
   - **macOS / Linux**：
     ```bash
     curl -fsSL https://raw.githubusercontent.com/Felix2G/anti-tools/main/install.sh | bash
     ```
   *(自动识别首次安装与覆盖升级，即使 AGY 2.0 运行中也能无锁热覆盖，未装 Node.js 时自动复用内置 `agy-node`，并一并配好 Guardian 开机自启、CDP `:19000` 与 CLI 状态栏。)*
2. **方式二：官方原生 `agy` CLI 一行直装（适合首次全新安装）**
   ```bash
   agy plugin install https://github.com/Felix2G/anti-tools
   ```
   *(需系统 `PATH` 可用 `node`；自动安装原生插件清单、图标、`/antisw` `/antibot` 技能与 MCP App 控制面板，首次启动时自动从官方 Release 校验并拉取完整运行时。后续覆盖升级请直接使用方式一或控制面板内「一键立即更新」，全程免手动操作。)*
3. **方式三：下载纯 AGY 2.0 独立压缩包安装（免编译，同时支持即插即用与纯 CLI 模式）**
   从 [Releases](https://github.com/Felix2G/anti-tools/releases) 下载 `anti-tools-agy2-2.6.7.zip`，解压后执行：
   ```bash
   node scripts/install-agy2.js            # 自动探测 AGY 2.0 / CLI
   node scripts/install-agy2.js --cli-only # 纯 CLI 无头部署（跳过桌面 :19000 快捷方式）
   ```
   *(压缩包本身已内置 `${PLUGIN_ROOT}` 标准插件清单，也可直接解压至 `~/.gemini/config/plugins/anti-tools/` 即插即用。)*
4. **方式四：从 Release `.vsix` 解压安装**
   ```bash
   unzip anti-tools-2.6.7.vsix -d anti-tools-pkg
   node anti-tools-pkg/extension/scripts/install-agy2.js
   ```
5. **方式五：从源码仓库编译安装**
   ```bash
   npm install && npm run compile
   npm run setup:agy2
   ```
- **在 AGY 2.0 中打开控制面板**：
  - 安装完成并重载 MCP 服务（或重启 AGY 2.0）后，可通过右上角 **`⋮ → Plugins > Anti Tools`**（右侧辅助栏）或左侧边栏 **`Plugins → Anti Tools`**（全屏主控台）打开控制面板；只读 Git 面板可在右侧辅助栏 **`+ / ⋮ → Plugins > Anti Tools · Git`** 直接打开。
- **在 Antigravity CLI（`agy`）中使用**：
  - **底部实时配额状态栏**：安装时自动写入 `~/.gemini/antigravity-cli/settings.json`（`type: "command"`、`stack_with_default: true`），启动 `agy` 即在底部展示 Btop 风格彩色双池（`5H` + `周度 W`）配额与重置倒计时；在 `agy` 中可随时用 `/statusline off` 关闭或 `/statusline reset` 恢复默认。
  - **`agy` 内斜杠指令**：
    - `/antisw`（或 `/anti-tools:antisw`）：查看全部账号实时配额；加 `<序号|邮箱>` 极速切号并自动同步系统 Keyring；加 `--add` 拉起浏览器 OAuth 绑定新账号；加 `--sync` 导入当前已登录账号。
    - `/antibot`（或 `/anti-tools:antibot`）：引导配置 Telegram / 个人微信扫码 / 飞书 / 企微 / QQ 机器人与管理 Guardian 守护进程。
  - **独立终端命令（不进 `agy` 也能用）**：
    - 方向键交互切号面板：`node ~/.antigravity_tools/runtime/cli/switch.js`
    - 渠道配置 / 微信扫码 / 状态检查 / 升级：`node ~/.antigravity_tools/runtime/install-agy2.js`（`--config` | `--wechat-login` | `--status` | `--check-update` | `--update`）
  - **自动加载的 MCP 能力**：本地 SQLite 记忆库（`memory_*`）、跨渠道消息推送（`notify_user_channel`）、知识库同步（`sync_knowledge_base`）与工作区临时文件清理（`clean_workspace_artifacts`）均在 `agy` 中开箱即用。
- **自动更新提醒与一键原地升级**（专为仅使用 AGY 2.0 或 CLI 的用户提供）：
  - 发现新版本后自动在 AGY 2.0 控制面板顶部横幅、AGY 2.0 底部状态栏小红点、CLI 底部状态栏及 `/antisw` 切号表、Guardian 机器人推送四处温和提醒。
  - 可直接在控制面板点击「一键立即更新」，或执行 `node ~/.antigravity_tools/runtime/install-agy2.js --update` 原地下载最新运行时并平滑重启 Guardian。
- **Bot 渠道配置与日常管理**（安装后脚本会自动常驻保存至 `~/.antigravity_tools/runtime/install-agy2.js`，也可直接在 AGY 2.0 对话框输入 `/antibot` 让 AI 引导配置）：
  - `--config` — 打开全渠道交互配置菜单（Telegram + 代理 / 个人微信 iLink 扫码直连 / 飞书 / 企微 / QQ）
  - `--wechat-login` — 一键拉起个人微信二维码页面扫码绑定并自动热重启生效（无需公网 IP 与开发者认证）
  - `--bot-token=XXX` `--user-ids=123456` `[--proxy=http://127.0.0.1:7890]` `-y` — 无交互一键配置 Telegram
  - `--check-update` / `--update` — 检查最新版本或一键原地下载并平滑升级运行时
  - `--status` / `--restart` / `--uninstall` — 查看渠道与进程状态、平滑重启守护进程或干净卸载（完整保留账号与记忆数据库）
- **零状态账号导入与多账号绑定**（直接在 AGY 2.0 对话框输入 `/antisw`）：
  - 首次运行自动导入当前 AGY 2.0 已登录账号；执行 `/antisw --add`（或在交互式表格按 `a`）可直接拉起浏览器完成 Google OAuth 登录绑定多个账号，无需安装旧版 IDE。

---

## 🔒 系统操作说明

| 操作 | 路径 | 说明 |
|:---|:---|:---|
| **配置文件** | `~/.antigravity_tools/` | 账号数据、设备指纹、`guardian.json` 等 |
| **Guardian** | `~/.antigravity_tools/guardian/`（或 `runtime/guardian/`） | 守护进程独立部署路径 |
| **AGY 2.0 插件** | `~/.gemini/config/plugins/anti-tools/` | 原生 AGY 2.0 MCP 服务、`/antisw`、`/antibot` 与保活 Hook |
| **凭据同步** | `state.vscdb`、`~/.gemini/antigravity/` 与系统 Keyring | 账号切换时的多端登录态注入与凭据共享 |
| **CDP 端口** | `argv.json` / `.lnk` / `.app` / `.desktop` | 自动注入 `--remote-debugging-port=9000`（IDE）与 `19000`（AGY 2.0） |

---

## 🚀 Telegram Bot 配置指南

1. **创建 Bot 并获取 Token**
   - 在 Telegram 中搜索 **@BotFather**。
   - 发送 `/newbot`，按提示设置名称和 Username（必须包含 `bot`）。
   - 复制生成的 HTTP API **Token**。
2. **获取你的用户 ID**
   - 搜索并启动 **@userinfobot** 或 **@getmyid_bot**。
   - 发送 `/start` 并复制返回的纯数字 **ID**（例如 `123456789`）。
3. **在 IDE 中配置参数**
   - 打开设置 (`Ctrl + ,` / `Cmd + ,`)，搜索 `Anti Tools Telegram`。
   - **Telegram: Enabled**：勾选启用。
   - **Telegram: Bot Token**：填入步骤 1 的 Token。
   - **Telegram: Allowed User Ids**：填入步骤 2 的用户 ID。（**必填**安全白名单，多个用逗号分隔）。
   - **Telegram: Enable Guardian**：（强烈推荐）勾选开启守护进程，支持后台自启及远程拉起/控制 IDE。
4. **重启生效**
   - **重启编辑器**（或重载窗口）。
   - 向你的 Bot 发送 `/start` 或 `/status`，若弹出操作面板即代表配置成功。

---

## 🤖 Telegram Bot 命令

### 基础与三端路由
| 命令 | 说明 |
|:---|:---|
| `/start` | 显示当前账号/模型/双池配额、三端实时状态与精简 3×2 主菜单 |
| `/status` | Guardian、IDE、AGY 2.0 与 AGY CLI 实时状态、账号配额、窗口与当前目标 |
| `/use [agy\|ide\|cli\|auto]` | 打开交互式「🔀 切换终端」面板或固定/重置目标（别名 `/app` `/terminals` `/切换终端`） |
| `/more` | 打开二级「🧰 更多工具」面板（导出、文件、代理、多渠道、终端启停及 `⌨️ AGY CLI` 专属设置） |
| `@agy` / `@ide` / `@cli <消息>` | 单条消息临时指定执行端（不覆写持久化绑定） |
| `/help` | 完整帮助（TG `/` 菜单展示 12 项三端高频指令，全部 30+ 指令均支持手动输入） |

### Agent 与纯 CLI 交互
| 命令 | 说明 |
|:---|:---|
| `/send <消息>` | 向 Agent 发送消息（支持 `--model` 参数，或直接发文字/图片/语音/文档） |
| `/new` | 开启新对话（IDE / AGY 2.0 / CLI） |
| `/continue` | 继续上一轮回复（CLI 自动走 `--resume`） |
| `/stop` | 中止当前生成（CLI 保留已输出片段） |
| `/latest` | 获取最新回复 |
| `/models` | 可用模型列表及配额 |
| `/select <关键词\|序号>` | 切换模型（支持模糊匹配与序号） |
| `/export` | 导出当前会话为 Markdown 文档 |
| `/mode [auto\|accept-edits\|plan]` | 查看或切换 AGY CLI 执行权限模式 |
| `/effort [low\|medium\|high\|xhigh\|max]` | 查看或切换 AGY CLI 推理深度 |
| `/sessions [list\|序号\|UUID]` | 查看并恢复本地 AGY CLI 历史会话 |
| `/cdp` / `/slash <命令>` / `//<命令>` | 图形端 CDP 点击或透传斜杠命令 |

### 账号、Git、记忆与代理
| 命令 | 说明 |
|:---|:---|
| `/quotas` | 所有账号配额汇总 + 切换按钮 + 本机/云端刷新 |
| `/switch <id>` | 远程切换账号 |
| `/git [status\|log\|diff\|worktrees]` | 只读 Git 查询（支持双主题 HTML Diff 附件） |
| `/memory [stats\|recent\|search]` | 只读本地 SQLite 记忆库查询 |
| `/proxy [status\|on\|off\|set\|auto]` | 统一环境变量代理查看与热控制 |
| `/screenshot` | 截取 CDP/系统屏幕（无头 CLI 自动降级双主题 HTML 快照） |
| `/instances` / `/instance_use` | 查看或切换多实例 |

### 远程控制（Guardian）
| 命令 | 说明 |
|:---|:---|
| `/boot [ide\|agy]` | 智能启动离线图形端（单端离线直启，多端离线弹窗选择） |
| `/shutdown` | 远程关闭 IDE / AGY 2.0 |
| `/recent` / `/open <目录>` | 多端选择打开最近项目（AGY 2.0 / IDE / 设为 CLI 工作区） |
| `/new_project` | 交互式新建项目（支持多端选择打开） |
| `/channels` | 查看多渠道 Bot 实时状态（Telegram / 微信 / QQ / 企微 / 飞书） |
| `/cmd <命令>` | 执行 Shell 命令（默认关闭，需解锁） |
| `/file_get <路径>` | 交互式浏览/搜索/取回工作区文件 |
| `/unlock` / `/lock` / `/setpwd <密码>` | 🔐 统一安全密码管理 |

---

## ⌨️ 快捷键

| 快捷键 | 功能 |
|:---|:---|
| `Ctrl+Alt+Shift+U` | 切换自动接受（开/关） |

---

## 📄 致谢

- **核心灵感**：[lbjlaq](https://github.com/lbjlaq) 的 [Antigravity-Manager](https://github.com/lbjlaq/Antigravity-Manager)
- **家庭共享看板协议与自托管服务端**：[xy-tuoren](https://github.com/xy-tuoren) 的 [agy-family](https://github.com/xy-tuoren/agy-family)（MIT 协议；净化版纯服务端已随本仓库 [`family-server/`](./family-server/README.md) 内置留档）
- **CDP 灵感**：[Munkhin](https://github.com/Munkhin) 的 [auto-accept-agent](https://github.com/Munkhin/auto-accept-agent)
- **UI 参考**：[jlcodes99](https://github.com/jlcodes99) 的 [vscode-antigravity-cockpit](https://github.com/jlcodes99/vscode-antigravity-cockpit)

---

## 📜 许可证

MIT License。仅供学习和效率提升使用，请遵守平台使用条款。

**作者**：[Felix2CN](https://github.com/Felix2G) | **更新日志**：[CHANGELOG.md](CHANGELOG.md)

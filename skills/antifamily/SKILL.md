---
name: antifamily
description: 查询家庭/团队共享看板、同步本机用量、签发免密网页链接并导出手机可预览的双主题 HTML 报表（支持桌面与 Antigravity Mobile Remote Control）
---

# Anti-Tools 家庭共享看板 (/antifamily)

优先直接调用已注册的 MCP 工具（桌面与手机 App Remote Control 均可用）：
- **查看家庭共享看板与云端/未归因配额缺口**：调用 `family_get_board`（参数 `period`: `today|7d|cycle|30d`，可选 `exportHtml: true` 导出暗亮双主题单文件 HTML 报表供手机 App 原生沙盒预览）。
- **立即同步本机用量至共享看板**：调用 `family_sync_now`（支持 `binding: "all"` 同步全部绑定）。
- **获取一次性免密网页看板链接（90 秒有效）**：调用 `family_get_login_url`，手机点击即可在浏览器打开完整自适应看板。

> ⚠️ 手机 Remote Control 提示：请勿在 Remote Control 远控会话中直接热切 Google 账号，切号会立即断开当前 WebRTC 隧道；如需远程切号请使用 Anti-Tools 机器人渠道。
> ☁️ 纯云端 Remote Agents 使用：运行 `node "${PLUGIN_ROOT}/scripts/bootstrap-mcp.js" --run install-agy2.js --export-cloud-skill` 导出 `anti-family-cloud/` 目录，在桌面 App **Plugins > Skills > + Add Skill** 上传一次即可在手机/Web 云端会话使用。

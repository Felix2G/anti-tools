---
name: antibot
description: 配置与管理 Anti-Tools 远程控制机器人（Telegram / 个人微信扫码 / 飞书 / 企微 / QQ）与守护进程
---

# Anti-Tools 远程机器人配置与管理 (/antibot)

优先建议直接打开 **Anti Tools 控制面板**（调用 `open_control_panel` 并切至 `bots` 标签页）图形化配置全部渠道与微信扫码。

如需终端交互或安装系统级开机自启 / AGY 2.0 CDP 参数，执行：
- 安装开机自启与 CDP 快捷方式：`node "${PLUGIN_ROOT}/scripts/bootstrap-mcp.js" --run install-agy2.js`
- 交互式多渠道配置菜单：`node "${PLUGIN_ROOT}/scripts/bootstrap-mcp.js" --run install-agy2.js --config`
- 个人微信扫码绑定：`node "${PLUGIN_ROOT}/scripts/bootstrap-mcp.js" --run install-agy2.js --wechat-login`
- 查看状态 / 重启守护：`node "${PLUGIN_ROOT}/scripts/bootstrap-mcp.js" --run install-agy2.js --status` / `--restart`

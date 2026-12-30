---
name: antisw
description: Anti-Tools 极速切换 Google 账号、新增浏览器授权账号并查看实时双池配额（5H + 周度）
---

# Anti-Tools 极速切号与账号绑定 (/antisw)

当用户请求查看账号配额、切换账号或新增绑定 Google 账号时，优先可直接打开 **Anti Tools 控制面板**（调用 `open_control_panel`），或在终端执行：

```bash
node "${PLUGIN_ROOT}/scripts/bootstrap-mcp.js" --run cli/switch.js $ARGUMENTS
```

- 不带参数：首次使用时自动导入当前 AGY 2.0 已登录账号，并列出全部账号及实时 5H / 周度配额；
- 传入序号或邮箱关键字：秒切账号并同步 `~/.gemini` 与系统凭据库；
- 传入 `--add`：打开浏览器完成 Google OAuth 登录并绑定新账号；
- 传入 `--usage [today|7d|30d|all]`：在终端直接查看本地用量、缓存命中率、均速与参考费用报表。

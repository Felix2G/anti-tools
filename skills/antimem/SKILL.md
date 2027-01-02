---
name: antimem
description: 由 AGY AI Agent 直接整理当前项目的 Anti Tools 本地 SQLite AI 记忆库（免第三方 API Key，支持语义去重、冲突合并、会话归档与备份预览）
---

# Anti-Tools 本地 AI 记忆库整理 (/antimem)

使用已注册的 `anti-tools-memory` MCP 工具整理当前项目记忆库，**严禁跨项目操作或跳过预览直接大规模删除**：

1. **分页读取现状**：调用 `memory_list_for_curation`（参数 `offset`, `limit`），获取当前项目全部记忆碎片、未压缩会话以及 `duplicateHints` 重复提示。
2. **语义归纳**：合并语义重复条目、消解冲突/过时决策、为未压缩会话生成精炼摘要。
3. **先预览后确认**：调用 `memory_apply_curation` 并传入 `dryRun: true` 向用户展示整理预览。
4. **安全落盘**：用户确认后传入 `dryRun: false` 自动备份 `guardian_memory.bak.db` 并原子写入。

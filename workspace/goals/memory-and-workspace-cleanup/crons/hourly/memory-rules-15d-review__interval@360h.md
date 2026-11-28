---
id: memory-rules-15d-review
title: 记忆与规则 15 天增量复查
enabled: true
owner: goal:memory-and-workspace-cleanup
mode: task
schedule:
  kind: interval
  timezone: Asia/Shanghai
  at: 2026-12-12T11:08:15
  every: 360h
delivery:
  - chat_id: 2053133b-05cd-4839-bf86-803ee073c2a1
metadata:
  tags: [cron:automatic-interval-anchor]
  originating_chat_context_json: '{"chat_id":"2053133b-05cd-4839-bf86-803ee073c2a1","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false,"device_id":"db80151c-f531-403c-a372-f579e9bd2f5f"}'
  presentation_locale: zh-CN
---
15 天增量复查：只检查自上次复查以来记忆、规则与定时任务的新增与改动，加上一次快速索引路径有效性检查。

做法：
1. 读水位文件 ~/workspace/memory-cleanup-2026-11-27/last-review.md，取“上次全面复查”日期。
2. 用 git/文件时间戳或内容比对，找出该日期之后新增或改动过的：~/MEMORY.md、各全局规则文件（~/AGENTS.md、~/SOUL.md、~/IDENTITY.md、~/USER.md、~/PROACTIVE_PREFERENCES.md、~/TOOLS.md）、~/workspace/custom-skills/、以及 cron 任务（cron.list）。
3. 快速检查 MEMORY.md 索引里的每条路径是否真实存在（逐个 ls/读）。
4. 重点看三类问题：跨项目串台（一个项目的资料/规则漏进另一个项目）、旧规则复活（已删除/已作废的规则又出现）、关键资料找不到（索引指向不存在的文件）。
5. 发现问题：不要静默修复。按 phase ① 的方式列出证据 + 建议，等 Moon 确认后再修，修完复验。把问题报给 Moon。
6. 没问题：给 Moon 发一条简短确认（查了什么、没发现问题、下次执行时间）。
7. 复查完成后把水位文件里的日期更新为本次复查日期。
8. 复查过程的观察记到当日 ~/memory/YYYY-MM-DD.md，不要直接改 MEMORY.md。
9. 本次复查的基线是 2026-11-27 的全面整理（MEMORY.md 48 行、AGENTS.md 已归并进 SSH 手册、3 条停用任务已删、4.9G 临时文件在回收站到 2026-12-27）。

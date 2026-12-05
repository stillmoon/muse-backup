---
id: baidu-cooldown-retest-20261206
title: 百度网盘限速冷却后提醒重测
enabled: true
owner: goal:goal
mode: task
schedule:
  kind: runonce
  timezone: Asia/Shanghai
  at: 2026-12-06T10:50:28
delivery:
  - chat_id: 5b7070a1-5d97-449a-962d-9cb112c8b9b0
metadata:
  tags: [cron:timing-window:3600s]
  originating_chat_context_json: '{"chat_id":"5b7070a1-5d97-449a-962d-9cb112c8b9b0","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false}'
  presentation_locale: en-US
---
提醒 Moon：百度网盘账号限速已冷却一夜，可以用 v1.0.11（Downloads/BaiduDownloader-v1.0.11.exe）把线程数改成 1，重下昨天失败的两个大文件。不要自动启动下载测试，避免再次触发限速；等 Moon 确认后再经 SSH 看 debug.log 确认速度与完整性。若 Moon 已自行重测或已解决，不要重复提醒。

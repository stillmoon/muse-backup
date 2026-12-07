---
id: larp-451-first-run-checkin
title: larp-amd 4.5.1 默认参数实测回访
enabled: true
owner: goal:darner
mode: task
schedule:
  kind: runonce
  timezone: Asia/Shanghai
  at: 2026-12-08T09:51:32
delivery:
  - chat_id: 3c108053-c3b6-49c9-a78a-3aaf8b55f200
metadata:
  tags: [cron:timing-window:3600s]
  originating_chat_context_json: '{"chat_id":"3c108053-c3b6-49c9-a78a-3aaf8b55f200","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false}'
  presentation_locale: zh-CN
---
回访 Moon 的 larp-amd 4.5.1 默认参数实测结果（副聊天「GTA6启动器」chat_id 3c108053-c3b6-49c9-a78a-3aaf8b55f200）。

背景：2026-12-07 20:10 已按 Moon 授权把 larp-amd 从 4.3-test1 升级到 4.5.1（C:\GTA6\larp-amd-4.5.1，旧版保留在 C:\GTA6\larp-amd）。Moon 已把启动器设置改回 Series S、Borderless、帧率上限 30、超分 Performance、FSR 2x、纹理降一档。21:12 他反馈新版内存占用明显降低，但尚未大面积测试，要求去掉助手加的参数、用默认启动配置试；助手已把 options.ini 的 frame_rate、stream_budget、fsr_fg_version 全改回 default（启动器里他手动改的几项未动），重启游戏生效。核心待验证：旧版多次出现的单次 9.1GB 内存分配失败崩溃，在 4.5.1 + 默认参数下是否复现。Moon 拒绝再降画质，不要提议降配置；评价不单纯看运行时长，要结合崩溃场景与日志指标。

执行时先看该副聊天 2026-12-07 21:13 之后的新消息：
- 若 Moon 已汇报实测结果（崩或没崩、内存占用、体感）、已在聊别的话题、或说不用管了：保持安静，不发消息，只把结果记入跟踪项 goal_152aff14b026（如尚未记录）。
- 若他还没反馈：发一条简短中文回访，问昨晚默认参数那轮测得怎么样、内存占用是否确实降了、那个 9.1GB 内存崩溃还出不出现；崩了就让他说一声、你再连上查日志。不要自主连接他的电脑，不要重复设置清单，不要提议降画质。

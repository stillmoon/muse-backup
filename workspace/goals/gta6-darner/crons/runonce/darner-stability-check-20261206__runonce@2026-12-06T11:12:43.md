---
id: darner-stability-check-20261206
title: Darner 新版稳定性回访
enabled: true
owner: goal:gta6-darner
mode: task
schedule:
  kind: runonce
  timezone: Asia/Shanghai
  at: 2026-12-06T11:12:43
timeout_secs: 1800
delivery:
  - chat_id: 3c108053-c3b6-49c9-a78a-3aaf8b55f200
metadata:
  tags: [cron:timing-window:7200s]
  originating_chat_context_json: '{"chat_id":"3c108053-c3b6-49c9-a78a-3aaf8b55f200","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false}'
  presentation_locale: en-US
---
回访 Moon 昨晚的 GTA6 / Darner 新版实测结果。背景：2026-12-05 晚已把他本地电脑（RX 6750 GRE 12GB、16GB 内存）的 Darner 从 v2026.12.02.02 更新到官方 v2026.12.04.01（SHA-256 已核对，旧 exe 有备份），设置保留 DLSS 关、帧生成关、低预设、纹理 half、锁 60 帧；旧版多次 GPU device removed 0x887A0006 + AMD 驱动 4101 重置，低设置下约 2 分 19 秒崩。Moon 当晚在测新版，助手建议 FSR 3 帧生成先别开、先验证稳定性。

先查本副聊天和记忆里 Moon 是否已经汇报了实测结果：若已汇报且结论明确，只更新跟踪项「GTA6 Darner 新版稳定性验证」和记忆，不要再发消息打扰。若还没汇报，尝试经 OCI 跳板 SSH 到他的本地电脑查最新 Darner 日志（EasyTier 地址动态，先在 OCI 用 easytier-cli peer 核实，不要假设还是 10.126.126.4；连接方式见 ~/MEMORY.md），确认实际运行版本、运行时长、是否再出现 device removed / 4101、帧生成和 DLSS 是否保持关闭。只读检查，不要改设置、不要换 exe、不要动驱动，未经 Moon 同意不做任何变更。

然后在本副聊天用中文简短汇报：新版跑了多久、还崩不崩；若日志显示已稳定跑过旧版的崩溃时长，问他体感如何、要不要下一步试 FSR 3 帧生成；若仍崩，给出日志证据和下一步建议（区分 AMD 驱动挂死与 16GB 内存瓶颈），等他拍板再动手。若连不上本地电脑，就只发一句简短回访问他昨晚测得怎么样，不要编造日志结论。

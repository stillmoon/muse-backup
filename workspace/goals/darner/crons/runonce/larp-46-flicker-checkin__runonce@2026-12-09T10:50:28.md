---
id: larp-46-flicker-checkin
title: larp-amd 4.6.1 横杠/晕感/酒吧卡段回访
enabled: true
owner: goal:darner
mode: task
schedule:
  kind: runonce
  timezone: Asia/Shanghai
  at: 2026-12-09T10:50:28
delivery:
  - chat_id: 3c108053-c3b6-49c9-a78a-3aaf8b55f200
metadata:
  tags: [cron:timing-window:3600s]
  originating_chat_context_json: '{"chat_id":"3c108053-c3b6-49c9-a78a-3aaf8b55f200","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false}'
  presentation_locale: zh-CN
---
回访 larp-amd 4.6.1 的三件事。背景：2026-12-08 晚 Moon 先装 4.6，试 Series X 档很卡、切回 S 档出现频闪横杠且反馈比 4.5.1 更晕；复查 system.log 设置被重置（frame_rate=60、borderless=off、texture_detail=full、Anti-Lag 2 关）。当晚 22:51 汇报 4.6.1 正式版修复 RX 6000 FSR 帧生成黑闪与 page-fault 崩溃竞态、保留 4.6 着色器缓存；Moon 23:07 授权更新，23:11 已装到 C:\GTA6\larp-amd-4.6.1，存档/缓存/游戏目录/options.ini 已从 4.6 搬过来，桌面快捷方式指向 4.6.1，旧版目录保留。另 Moon 在酒吧消磨时间剧情段卡住：人物不能动、无交互选项，能开暂停菜单、不能看手机，判断剧情脚本卡在等待状态，已让他读最近存档/检查点重进该段。跑顺配置应为 Series S + Borderless + 帧率上限 30 + Upscaler Balanced + Texture detail 默认（2 levels down）+ FSR 2x + Anti-Lag 2 开。

先看副聊天「GTA6启动器」（chat_id 3c108053-c3b6-49c9-a78a-3aaf8b55f200）2026-12-08 23:11 之后 Moon 有没有反馈：三件事都已反馈且解决（横杠消失、不晕或可接受、酒吧段已过），就安静结束、只更新跟踪记录，不要重复问；已反馈但仍有问题，就接着帮他排查（先核对启动器实际生效设置，不要先归因于退出方式；酒吧段若读档重进仍卡同一处，问清具体剧情段再查已知卡点；不要自主连接他的电脑，等他明确说连再连）。完全没反馈，才在该副聊天简短问一句：昨晚 4.6.1 进游戏后频闪横杠和晕感还在吗，酒吧那段读档重进过了没。用中文、直接干练。

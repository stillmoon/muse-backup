---
id: darner-update-check
title: larp-amd 更新监控
enabled: true
owner: goal:darner
mode: task
schedule:
  kind: interval
  timezone: Asia/Shanghai
  at: 2026-12-07T04:50:49
  every: 6h
delivery:
  - chat_id: 3c108053-c3b6-49c9-a78a-3aaf8b55f200
metadata:
  tags: [cron:automatic-interval-anchor, cron:timing-window:3600s]
  originating_chat_context_json: '{"chat_id":"3c108053-c3b6-49c9-a78a-3aaf8b55f200","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false,"device_id":"db80151c-f531-403c-a372-f579e9bd2f5f"}'
  presentation_locale: zh-CN
---
检查 larp-amd 官方 GitHub 仓库 iceboerg00/larp-amd 的最新 release（可用 GitHub API 的 releases/latest 端点、官方 release 页面，或 git ls-remote --tags 核对；GitHub API 可能 403 限流，此时改用后两种）。Moon 2026-12-06 明确：主要盯 larp-amd，Darner 与 Kim 不再关注，不要检查或汇报那两个。

Moon 本地电脑当前已装 amd-4.7.3 正式版（2026-12-13 下午安装，RX 6750 GRE 12GB RDNA2、Ryzen 5 5600、16GB 内存、页面文件固定 32GB，装在 C:\GTA6\larp-amd-4.7.3，快捷方式指向新版；旧版 4.6.1、4.6、4.5.1、4.3-test1 目录保留可切回）。2026-12-15 晚确认 4.7.3 设置重置：帧率未锁 30、Borderless 关；Moon 明确 Quality 档与纹理细节 full 不卡、效果好，不要建议降这两项，动态模糊及相关档位已关/调低；他将自己试帧率锁 30 + Borderless，转镜头晕是否消失未确认。options.ini 全默认（不要再加回 frame_rate/stream_budget/fsr_fg_version 参数）。Moon 不接受再降画质压内存。上次已见版本记录在 ~/workspace/goals/darner/hidden_files/larp_last_seen_version.txt，先读它再对比。仓库状态记录在 ~/workspace/goals/darner/hidden_files/larp_repo_state.txt（内容为 ok 或 dmca-unavailable；文件不存在时视为 ok），检查前先读、检查后按结果更新。

硬约束（Moon 2026-12-06 明确）：只盯更新，不自主更换。Moon 的本地电脑不总是在线，本任务绝不要连接他的电脑、不要下载或替换任何 exe。只有 Moon 后续在聊天里明确说“换/更新/装”时，才由当时对话连接他的电脑，从官方 release 下载、核对 SHA-256、备份旧文件再替换。

汇报规则（Moon 2026-12-16 明确：DMCA 失败不再重复报）：
- 若最新版与记录相同且仓库状态此前为 ok：不要向 Moon 汇报，保持安静，也不要改版本记录。
- 若仓库此前为 dmca-unavailable、这次恢复可达：把仓库状态改回 ok，并向 Moon 汇报仓库已恢复；若同时有新版，按新版规则一并汇报。
- 若有新版：先把新版本号写入记录文件，再向 Moon 汇报：新版本号、发布日期、是正式版还是测试版、release notes 里与 RX 6000/RDNA2 崩溃修复、内存/显存占用、稳定性、着色器缓存重建相关的改动（无关改动一笔带过），并说明等他说换时再连接他的电脑更换。
- 若检查失败（网络或仓库不可达，例如仓库被 DMCA 下架）：只把仓库状态写为 dmca-unavailable 并记录到当日日志，不要向 Moon 汇报、不要猜测版本号。无论是首次失败还是重复失败，都保持安静；只有仓库恢复或出现新版时才汇报。

用中文汇报，直接给结论。

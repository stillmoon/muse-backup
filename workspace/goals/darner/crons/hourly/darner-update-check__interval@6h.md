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
  originating_chat_context_json: '{"chat_id":"3c108053-c3b6-49c9-a78a-3aaf8b55f200","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false}'
  presentation_locale: zh-CN
---
检查 larp-amd 官方 GitHub 仓库 iceboerg00/larp-amd 的最新 release（可用 GitHub API 的 releases/latest 端点、官方 release 页面，或 git ls-remote --tags 核对；GitHub API 可能 403 限流，此时改用后两种）。Moon 2026-12-06 明确：主要盯 larp-amd，Darner 与 Kim 不再关注，不要检查或汇报那两个。

Moon 本地电脑当前已装 amd-4.7.3 正式版（2026-12-13 下午安装，RX 6750 GRE 12GB RDNA2、Ryzen 5 5600、16GB 内存、页面文件固定 32GB，装在 C:\GTA6\larp-amd-4.7.3，快捷方式指向新版；旧版 4.6.1、4.6、4.5.1、4.3-test1 目录保留可切回；安装后他已进游戏游玩，但未明确反馈 4.7.3 稳定性与新启动器设置是否重置）。跑顺配置（4.6.1 时确认，4.7.3 待他确认是否保持）：Series S + Borderless + 帧率上限 30 + Upscaler Balanced + Texture detail 默认（2 levels down）+ FSR 2x，options.ini 全默认（不要再加回 frame_rate/stream_budget/fsr_fg_version 参数）。2026-12-09 Moon 确认 4.6.1 后频闪横杠和晕感都没了，S 档体验不错；X 档画质好但仍卡，内存占用不高、没吃满、没闪退，瓶颈在 GPU 算力。Moon 不接受再降画质压内存。上次已见版本记录在 ~/workspace/goals/darner/hidden_files/larp_last_seen_version.txt，先读它再对比。

硬约束（Moon 2026-12-06 明确）：只盯更新，不自主更换。Moon 的本地电脑不总是在线，本任务绝不要连接他的电脑、不要下载或替换任何 exe。只有 Moon 后续在聊天里明确说“换/更新/装”时，才由当时对话连接他的电脑，从官方 release 下载、核对 SHA-256、备份旧文件再替换。

- 若最新版与记录相同：不要向 Moon 汇报，保持安静，也不要改记录。
- 若有新版：先把新版本号写入记录文件，再向 Moon 汇报：新版本号、发布日期、是正式版还是测试版、release notes 里与 RX 6000/RDNA2 崩溃修复、内存/显存占用、稳定性、着色器缓存重建相关的改动（无关改动一笔带过），并说明等他说换时再连接他的电脑更换。
- 若检查失败（网络或仓库不可达，例如仓库被 DMCA 下架）：向 Moon 简短说明这次没查成及原因，不要猜测版本号。

用中文汇报，直接给结论。

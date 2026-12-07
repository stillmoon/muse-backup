# larp-amd 4.5.1 替换清单（等 Moon 说机器上线再连）

- 包：~/workspace/larp/larp-amd-fix-4.5.1.zip，126979730 字节，SHA-256 4e53c149008976c042e50523ddd2226dab8c53d5c9bbee5860608b21efe314fe（2026-12-07 已复验一致）；bin/larp.exe 哈希 09f1ae5ad4a386220bff1f63d5ab7361912b561a05165b561e23d414a45e3294。
- 旧版：C:\GTA6\larp-amd（4.3-test1），设置定格 stream_budget=3000 / pipeline_wait=full / 纹理降一档 / 超分性能，Moon 拒绝再降画质。
- 替换步骤（Moon 明确说机器上线/换之后才连本地电脑 WIN-KPU5ON7LITJ，EasyTier 地址先在 OCI 用 easytier-cli peer 核实）：
  1. 确认 larp/游戏进程未运行；旧目录整体备份改名保留，不删。
  2. zip 传到 PC 后复验 SHA-256，再解压到新文件夹（不要覆盖旧目录）。
  3. 按新版 README：搬旧 data\（存档+F10 设置都在里面）、cache\、game-dir.txt 到新文件夹。AMD 更新后首启仍会重译全部着色器（RX 6000 较久，约 16 分钟量级），提前告诉 Moon 别关窗口、别点窗口进选择模式。
  4. options.ini 用新版自带文件，只改两项：frame_rate = 30、stream_budget = 3000。不要整份覆盖旧 options.ini——4.5.1 新增 gpu_debug=on（默认开，RX 6000 自学习修复依赖它）、no_live_quads、heap_nonuniform、fg_hudless、pipeline_hold 等项，须保留新版默认；pipeline_wait 新版默认就是 full，与定格一致不用改。
  5. 桌面快捷方式「larp-amd GTA6」改指向新文件夹（或 series-s.cmd）；启动选 Series S。
  6. 首启后核日志 logs\system.log 确认版本/Series S/frame_rate=30，play.log 看有无 9.1GB 分配失败复现；崩溃判断用日志指标+场景，不用时长。
- 未经 Moon 说上线，不连接、不轮询他的电脑。

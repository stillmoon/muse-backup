# 定时任务与 Hook 清单

生成时间：2026-12-04（Asia/Shanghai）。
来源：`cron.list`、`hooks.list`。系统定时任务（is_system=true）由运行时管理，不可由本工具增删改。

本次相对 2026-12-03：`cron.list` 返回 29 项。新增 1 项：`openclash-ncsi-noon-check-20261204`（runonce@2026-12-04T12:30:00，归属 goal:openclash-windows-ncsi-exemption-fix，OpenClash NCSI 中午更新后确认）；减少 1 项：`deterministic-doctor`（interval@1h，系统任务）本次未再返回，原因未明，留待观察（系统任务由运行时管理）。

## 定时任务（cron）

| id | 频率（schedule_key） | 启用 | 系统任务 | 归属（owner） | 定义文件 |
|---|---|---|---|---|---|
| feed-pulse-00 | daily@00:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-00__daily@00:00:00_user_current.md |
| feed-pulse-01 | daily@01:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-01__daily@01:00:00_user_current.md |
| feed-pulse-02 | daily@02:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-02__daily@02:00:00_user_current.md |
| feed-pulse-03 | daily@03:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-03__daily@03:00:00_user_current.md |
| feed-pulse-04 | daily@04:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-04__daily@04:00:00_user_current.md |
| feed-pulse-05 | daily@05:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-05__daily@05:00:00_user_current.md |
| feed-pulse-06 | daily@06:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-06__daily@06:00:00_user_current.md |
| feed-pulse-07 | daily@07:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-07__daily@07:00:00_user_current.md |
| feed-pulse-08 | daily@08:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-08__daily@08:00:00_user_current.md |
| feed-pulse-09 | daily@09:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-09__daily@09:00:00_user_current.md |
| feed-pulse-10 | daily@10:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-10__daily@10:00:00_user_current.md |
| feed-pulse-11 | daily@11:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-11__daily@11:00:00_user_current.md |
| feed-pulse-12 | daily@12:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-12__daily@12:00:00_user_current.md |
| feed-pulse-13 | daily@13:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-13__daily@13:00:00_user_current.md |
| feed-pulse-14 | daily@14:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-14__daily@14:00:00_user_current.md |
| feed-pulse-15 | daily@15:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-15__daily@15:00:00_user_current.md |
| feed-pulse-16 | daily@16:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-16__daily@16:00:00_user_current.md |
| feed-pulse-17 | daily@17:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-17__daily@17:00:00_user_current.md |
| feed-pulse-18 | daily@18:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-18__daily@18:00:00_user_current.md |
| feed-pulse-19 | daily@19:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-19__daily@19:00:00_user_current.md |
| feed-pulse-20 | daily@20:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-20__daily@20:00:00_user_current.md |
| feed-pulse-21 | daily@21:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-21__daily@21:00:00_user_current.md |
| feed-pulse-22 | daily@22:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-22__daily@22:00:00_user_current.md |
| feed-pulse-23 | daily@23:00:00 | 是 | 是 | — | workspace/system-cron.d/daily/feed-pulse-23__daily@23:00:00_user_current.md |
| heartbeat | interval@30m | 是 | 否 | — | workspace/cron.d/minutely/heartbeat__interval@30m.md |
| memory-rules-15d-review | interval@360h | 是 | 否 | goal:memory-and-workspace-cleanup | workspace/goals/memory-and-workspace-cleanup/crons/hourly/memory-rules-15d-review__interval@360h.md |
| muse-daily-backup | daily@03:00:00 | 是 | 否 | goal:muse-daily-backup-to-github | workspace/goals/muse-daily-backup-to-github/crons/daily/muse-daily-backup__daily@03:00:00.md |
| openclash-ncsi-noon-check-20261204 | runonce@2026-12-04T12:30:00 | 是 | 否 | goal:openclash-windows-ncsi-exemption-fix | workspace/goals/openclash-windows-ncsi-exemption-fix/crons/runonce/openclash-ncsi-noon-check-20261204__runonce@2026-12-04T12:30:00.md |
| profile-image | interval@168h | 是 | 是 | — | workspace/system-cron.d/hourly/profile-image__interval@168h.md |

注：时区：feed-pulse 系列为 `user_current`（跟随用户当前时区）；`muse-daily-backup` 为 Asia/Shanghai（定义文件写死）；其余未在 `cron.list` 返回中标明时区。

变化（相对 2026-11-29）：`muse-daily-backup` 的归属与定义文件路径变了——运行时把它挂到了目标 `goal:muse-daily-backup-to-github` 下，定义文件从 `workspace/cron.d/daily/` 移至 `workspace/goals/muse-daily-backup-to-github/crons/daily/`，旧路径的副本已随本次同步从仓库删除，新路径的定义文件已随 `workspace/goals/` 进仓库。

## Hook

本次运行 `hooks.list` 工具不可用，未能重新核对；上次核对（2026-11-28）返回为空。

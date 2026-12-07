# 定时任务与 Hook 清单

生成时间：2026-12-08（Asia/Shanghai）。
来源：`cron.list`、`hooks.list`。系统定时任务（is_system=true）由运行时管理，不可由本工具增删改。

本次相对 2026-12-07：`cron.list` 返回 31 项，增加 2 项一次性任务 `larp-451-first-run-checkin`（runonce@2026-12-08T09:51:32，归属 goal:darner）与 `weekly-report-w50-trial`（runonce@2026-12-11T15:55:28，归属 goal:goal-2）；`deterministic-doctor` 本次仍未返回（系统任务由运行时管理）。

## 定时任务（cron）

| id | 频率（schedule_key） | 启用 | 系统任务 | 归属（owner） | 定义文件 |
|---|---|---|---|---|---|
| darner-update-check | interval@6h | 是 | 否 | goal:darner | workspace/goals/darner/crons/hourly/darner-update-check__interval@6h.md |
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
| larp-451-first-run-checkin | runonce@2026-12-08T09:51:32 | 是 | 否 | goal:darner | workspace/goals/darner/crons/runonce/larp-451-first-run-checkin__runonce@2026-12-08T09:51:32.md |
| memory-rules-15d-review | interval@360h | 是 | 否 | goal:memory-and-workspace-cleanup | workspace/goals/memory-and-workspace-cleanup/crons/hourly/memory-rules-15d-review__interval@360h.md |
| muse-daily-backup | daily@03:00:00 | 是 | 否 | goal:muse-daily-backup-to-github | workspace/goals/muse-daily-backup-to-github/crons/daily/muse-daily-backup__daily@03:00:00.md |
| profile-image | interval@168h | 是 | 是 | — | workspace/system-cron.d/hourly/profile-image__interval@168h.md |
| weekly-report-w50-trial | runonce@2026-12-11T15:55:28 | 是 | 否 | goal:goal-2 | workspace/goals/goal-2/crons/runonce/weekly-report-w50-trial__runonce@2026-12-11T15:55:28.md |

注：时区：feed-pulse 系列为 `user_current`（跟随用户当前时区）；`muse-daily-backup` 为 Asia/Shanghai（定义文件写死）；其余未在 `cron.list` 返回中标明时区。

## Hook

本次运行 `hooks.list` 工具不可用，未能重新核对；上次核对（2026-11-28）返回为空。

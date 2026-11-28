---
id: muse-daily-backup
title: 每日自动备份
enabled: true
mode: task
schedule:
  kind: daily
  timezone: Asia/Shanghai
  time: 03:00:00
timeout_secs: 3600
delivery:
  - chat_id: 69629a3e-863a-4d15-802b-e7d556574f02
metadata:
  tags: [cron:exact-time]
  predicted_connector_permissions:
  - connector: github
    method: get_file_contents
  - connector: github
    method: list_commits
  originating_chat_context_json: '{"chat_id":"69629a3e-863a-4d15-802b-e7d556574f02","origin_provider":"main","chat_kind":"direct","event_kind":"message","require_mention":false,"device_id":"2bacef819bb39eac"}'
  presentation_locale: zh-CN
---
每日自动备份：把 Muse 配置和记忆提交到 GitHub 私有仓库 stillmoon/muse-backup（本地 git + Deploy Key）。按以下流程执行，跑完把结果发给 Moon；失败也要发消息告诉 Moon，不要静默跳过。

## 认证与网络（每次 git 操作都必须这样，不许裸跑）

- 进程是 root，passwd 家目录是 /root，但 HOME=/home/hatch。OpenSSH 按 passwd 解析 ~，不会读 /home/hatch/.ssh/config，也不会递出 /home/hatch/.ssh/id_ed25519。所以每次 ssh/git 一律显式传参，不要依赖 ~/.ssh/config。
- 每次 git 操作前先 export：
  `GIT_SSH_COMMAND="ssh -i /home/hatch/.ssh/id_ed25519 -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/home/hatch/.ssh/known_hosts -o ProxyCommand='socat - PROXY:hatch-egress-proxy:%h:%p,proxyport=3128'"`
  （出口代理用 $https_proxy / $HTTPS_PROXY 里的实际值；2026-11-27 实测为 hatch-egress-proxy:3128；直连 ssh -T git@github.com 会被重置，必须走 443 隧道。）
- 远程仓库：git@github.com:stillmoon/muse-backup.git；分支 main；本地 checkout 固定在 ~/muse-backup-checkout/（不要放在 ~/workspace/ 里）。

## 备份内容（白名单 + 明确排除）

同步进 checkout（rsync，保持与 home 一致的相对路径；先 mkdir -p 建好嵌套父目录再 rsync）：
- 根目录：AGENTS.md、SOUL.md、IDENTITY.md、USER.md、MEMORY.md、PROACTIVE_PREFERENCES.md、TOOLS.md
- ~/memory/ 整个目录；~/dreams/alignment/（derived/ 和 repair/；raw/ 若存在也备份，若不存在在 run-log 写“当时不存在”）
- ~/side-chats/：只备份各旁聊的 MEMORY.md、DISCRETION.md、memory/（不含完整对话记录）；该目录若不存在，在 run-log 写“当时不存在”，不要编造
- ~/workspace/ 里只备份：goals/（含各目标 hidden_files/）、fire-candidates/、google-ai-offer/、your_files/、user/、custom-skills/、custom-connectors/、system/system_prompt.md、memory/、cron.d/（只备份备份任务自己的定义文件，即 muse-daily-backup 的定义）
- ~/config/ 里只备份：skills.yaml、home.yaml、recent-skills.json、workspace-state.json
- ~/.ssh/（密钥对和配置，已明确同意备份；注意：私钥已在仓库里，GitHub Push Protection 与 SSH 密钥审计均已由 Moon 放行/批准，不要重复处理）

明确排除（一条都不能进仓库）：除 ~/.ssh/ 以外的任何密钥/token/密码/凭证文件（.env、.aws/、.gnupg/ 等）；~/workspace/ts-spaces/、**/node_modules/、**/audits/、~/workspace/onboarding_tour/；所有二进制文件（图片、PDF、.node、.map、zip 等）；.git/、缓存和锁文件（如 workspace-state.lock、filesystem_watch_hashes*、.write-lock）；/tmp；主聊和旁聊的完整对话记录；本地备份仓库 checkout 本身。rsync 用 --exclude-from 过滤（排除文件示例见 ~/muse-backup-checkout/backup-manifests/backup-job.md 与 /tmp/muse-backup-excludes.txt，如后者还在）。

## 清单（每次备份一起生成，放进 checkout 的 backup-manifests/）

- scheduled-work.md：cron.list 与 hooks.list 的结果（id、频率、时区、归属、是否启用；系统任务标明运行时管理）
- spaces.md：artifact.list 的结果（名字、slug、space_id、放置、可编辑），并注明 Space 是运行时托管的、清单只能用于核对和重建
- feed-prompt.md：feed.prompt_get 读出的 Feed 提示词原文（连同 prompt_id）
- connected-accounts.md：已连接账号清单，只写服务名，不写凭证
- goals.md：user_goal.list 的结果（id、slug、标题、状态）；目标记录是运行时注册的，文件备份只留清单
- space-specs.md：每个 Space 的重建规格，只写仓库和记忆里已有的规格，不要编造
- backup-job.md：备份任务自己的定义（已生成，一般不用改；若流程变了随之更新）
- run-log.md（追加写）：每次运行的日期、提交 SHA（无变化时写“无变化”）、文件数、跳过的大文件/二进制列表、缺失路径的记录、失败原因

## 提交与推送

- 在 checkout 里跑 git add -A，再 git status --short 核对：只应出现预期改动；出现凭证文件、二进制、大文件时停下来，不要提交，发消息问 Moon。
- 有变化就提交一次，提交信息格式：`Backup YYYY-MM-DD: Muse config, memory, goals, manifests`（日期用 Asia/Shanghai 当天日期）。
- git push；push 后用 git log -1 和 git ls-remote 核对本地与远程 SHA 一致。
- 没变化时不提交，在 run-log 写“当天无变化，未提交”。
- run-log 的处理：因 run-log 要记录本次提交的 SHA，SHA 只有提交后才知道，所以先提交并推送主内容，再把 run-log 条目（含该 SHA）追加进 backup-manifests/run-log.md，另提交一次（提交信息如 `Backup YYYY-MM-DD: run-log`）并推送。
- 推送失败：先 git status / git log 查本地状态，确认上一次 push 是否已成功，不要重复 push；远程有新提交先 git pull --rebase 再推，冲突了停下来问 Moon。失败要发消息告诉 Moon，不要静默跳过。

## 禁止

- 不用 snapshot-push / push-files；不用 gh auth login；不在聊天里要 token；不把任何凭证写进命令、文件或提交信息里。

## 每季度

每季度做一次恢复演练：按备份恢复一次，核对 Space、目标、定时任务是否都要重建，把演练结果记进运行记录。

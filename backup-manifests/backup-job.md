# 备份任务定义

生成时间：2026-11-28（Asia/Shanghai），备份首次运行。

> 恢复后照这份先重建备份任务，再恢复别的。

- id：`muse-daily-backup`
- 频率：每天一次
- 时间：每天 03:00，时区 Asia/Shanghai（写死，不跟随当前时区漂移）
- 本地 checkout 路径：`~/muse-backup-checkout/`（不要放在 `~/workspace/` 里）
- 远程仓库：`git@github.com:stillmoon/muse-backup.git`
- 分支：`main`（默认分支，首次推送建立）
- 认证：Deploy Key，复用 `~/.ssh/id_ed25519`（仓库私有，Deploy Key 已加，Allow write access）。每次 ssh/git 一律显式传参，不依赖 `~/.ssh/config`（家目录坑：进程是 root，passwd 家目录是 `/root`，OpenSSH 按 passwd 解析 `~`，不会读 `/home/hatch/.ssh/config`，也不会递出 `/home/hatch/.ssh/id_ed25519`）：
  - `GIT_SSH_COMMAND="ssh -i /home/hatch/.ssh/id_ed25519 -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/home/hatch/.ssh/known_hosts -o ProxyCommand='socat - PROXY:hatch-egress-proxy:%h:%p,proxyport=3128'"`
  - 直连 `ssh -T git@github.com` 会被出口代理重置，走 443 隧道 `ssh -T -p 443 git@ssh.github.com`。`$https_proxy` / `$HTTPS_PROXY` 的实际值优先（2026-11-27 实测为 `hatch-egress-proxy:3128`）。

## 执行流程摘要（每次运行）

1. 按白名单把内容同步进 checkout（rsync，保持与 home 一致的相对路径；排除凭证、二进制、锁文件、缓存、对话记录、checkout 本身）。
2. 生成 `backup-manifests/` 下的 8 份清单（scheduled-work、spaces、feed-prompt、connected-accounts、goals、space-specs、backup-job、run-log）。
3. 在 checkout 里 `git add -A`，`git status --short` 核对（只应出现预期改动；出现凭证、二进制、大文件时停下来问 Moon）。
4. 有变化就提交一次，提交信息格式：`Backup YYYY-MM-DD: Muse config, memory, goals, manifests`（日期用 Asia/Shanghai 当天日期）；无变化不提交，在 run-log 写“当天无变化，未提交”。
5. `git push`；push 后用 `git log -1` 和 GitHub 读回核对 SHA 一致。
6. 推送失败：先 `git status` / `git log` 查本地状态，确认上一次 push 是否已成功，不要重复 push；远程有新提交先 `git pull --rebase` 再推，冲突停下来问 Moon。失败要发消息告诉 Moon，不要静默跳过。

## 禁止

- 不用 snapshot-push / push-files；不用 `gh auth login`；不在聊天里要 token；不把任何凭证写进命令、文件或提交信息里。

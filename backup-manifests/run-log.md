# 备份运行记录（追加写）

## 2026-11-28（首次运行）

- 提交 SHA：`6f8230bd3670c4dd74b38fd553955d2cea0e8952`
- 提交信息：`Backup 2026-11-28: Muse config, memory, goals, manifests`
- 文件数：198（不含 run-log.md 本身；run-log.md 另行提交）
- 分支：`main`（首次推送建立）
- 核对：`git log -1` 与 GitHub `list_commits` 的 SHA 一致；GitHub 读回 `MEMORY.md`、`PROACTIVE_PREFERENCES.md` 内容无误；无旁聊可验证（`~/side-chats/` 当时不存在）。
- 跳过的大文件/二进制：无。唯一 >1MB 的是 `memory/bank/reflections.md`（1.2M，纯文本，已正常备份）。
- 缺失路径（当时不存在，如实记录）：
  - `dreams/alignment/raw/`：当时不存在
  - `~/side-chats/`：当时不存在
  - `workspace/fire-candidates/`：当时不存在
  - `workspace/google-ai-offer/`：当时不存在
- 备注：首次推送被 GitHub Push Protection 拦下（`.ssh/id_ed25519` 被识别为 SSH 私钥）；Moon 决定在 GitHub 放行（理由选“I's used in tests”），放行后重新推送成功。run-log.md 本身因需记录本次提交 SHA，另行提交一次。

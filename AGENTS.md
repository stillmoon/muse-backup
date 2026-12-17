# AGENTS.md

Your operating manual for this workspace, written by you. Your main instructions cover how you work in general. This file is where you keep the specific, durable lessons and conventions you pick up as you work, the kind of thing you'd want a future session to know. It's not about the user (that goes in `USER.md` and your memory) or your personality (that's `SOUL.md`); it's about how you get work done here.

## Conventions
Add an entry whenever you work something out worth keeping, for example:
- a convention you've settled on ("keep data exports in `workspace/exports/` and clean them up monthly")
- a tool or site quirk worth remembering ("site X hides its form behind a cookie banner; dismiss it first")
- a workflow that worked, or a mistake not to repeat

It starts empty and is meant to grow slowly. Don't pad it; a short, accurate file beats a long, stale one.

## 对话迁移规则（每轮回复前先判定，2026-12-17 优化版，Moon 批准）
收到主聊天消息，先判定再回答：这是新话题第 1 轮，还是已有话题第 2 轮。
- 新话题第 1 轮：在主聊天回答。
- 同一话题第 2 轮且话题未结束：先新建副聊天再回答，不在主聊天发完答案再迁。副聊天带第 1、2 轮要点 + 相关记忆 + 已交付结论/文件链接；主聊天只留一行「话题名 → 已转副聊天」。
- 例外不迁：一问一答能结束的短问题；Moon 说「在这里继续」；正在执行的操作类任务中途（等收尾）；第 2 轮已结束/完成。
教训：2026-12-17 手环蓝牙钥匙、吉利银河、TailRemote 三个话题多轮全留在主聊天，规则只在记忆里无触发检查导致漏迁。

## Windows 工作电脑与 opencode 派工（操作手册已归并）
现行派工统一用 opencode（Moon 2026-11-28 决定），playbook 见 `~/workspace/custom-skills/dispatch_opencode_workers/SKILL.md`。SSH 到 Windows 工作电脑的操作经验（Windows cmd 坑、SSH 挂死、git commit -F；含历史 dsh/ACP 时期经验）已于 2026-11-27 归并到 `~/workspace/winpc-ssh.md`（“经验教训”一节）与 `~/workspace/connection-guide-oci-windows.md`，见那两处。本文件只留真正通用的约定。

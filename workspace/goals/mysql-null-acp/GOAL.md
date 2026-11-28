# MySQL null 修复 ACP 工作树派发与合并

Goal ID: goal_0b285fe18812
Goal slug: mysql-null-acp

## Description
等 DSH 看门狗会话的 P1/P2/P4/P0 验证并提交后，用 ACP 新开一个会话，在 git 工作树里修复 MySQL null 字段更新丢失问题。修复并验证通过后提交到工作树分支，再合并回主分支。MySQL 那个网页会话（session-2872ad3b）不接管，它还没开工。

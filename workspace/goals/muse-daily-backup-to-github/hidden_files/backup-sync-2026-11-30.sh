#!/bin/bash
# muse-daily-backup 同步脚本（2026-11-30 运行）
# 白名单同步：只同步任务定义允许的路径；其余一律不同步。
# 排除规则见 ~/workspace/muse-backup-excludes.txt（持久副本）。
# ~/.ssh/ 单独同步，不走排除文件（密钥对已明确同意备份）。
set -u
H=/home/hatch
CO=$H/muse-backup-checkout
EX=$H/workspace/muse-backup-excludes.txt

mkdir -p "$CO" "$CO/workspace" "$CO/workspace/system" "$CO/dreams/alignment" "$CO/config" "$CO/workspace/cron.d/daily"

echo "== root files =="
for f in AGENTS.md SOUL.md IDENTITY.md USER.md MEMORY.md PROACTIVE_PREFERENCES.md TOOLS.md; do
  rsync -a "$H/$f" "$CO/" || echo "FAIL root $f"
done

echo "== memory/ =="
rsync -a --delete --exclude-from="$EX" "$H/memory/" "$CO/memory/"

echo "== dreams/alignment/derived + repair (raw 缺失，跳过) =="
rsync -a --delete --exclude-from="$EX" "$H/dreams/alignment/derived/" "$CO/dreams/alignment/derived/"
rsync -a --delete --exclude-from="$EX" "$H/dreams/alignment/repair/" "$CO/dreams/alignment/repair/"

echo "== workspace whitelist dirs =="
for d in goals your_files user custom-skills custom-connectors memory; do
  mkdir -p "$CO/workspace/$d"
  rsync -a --delete --exclude-from="$EX" "$H/workspace/$d/" "$CO/workspace/$d/" || echo "FAIL workspace/$d"
done

echo "== workspace/system/system_prompt.md =="
rsync -a "$H/workspace/system/system_prompt.md" "$CO/workspace/system/" || echo "FAIL system_prompt.md"

echo "== workspace/cron.d/daily (只含备份任务自己的定义；源目录现为空，定义已移至 goal crons，--delete 会清掉旧副本) =="
rsync -a --delete --exclude-from="$EX" "$H/workspace/cron.d/daily/" "$CO/workspace/cron.d/daily/"

echo "== config (4 files only) =="
for f in skills.yaml home.yaml recent-skills.json workspace-state.json; do
  rsync -a "$H/config/$f" "$CO/config/" || echo "FAIL config/$f"
done

echo "== .ssh/ (no excludes file, approved) =="
rsync -a --delete "$H/.ssh/" "$CO/.ssh/"

echo "== done =="

#!/bin/bash
# 每日备份同步脚本（muse-daily-backup，2026-12-04）
# 白名单同步：只同步任务定义列出的路径；~/.ssh/ 单独同步（已同意备份密钥对），不走排除文件。
set -u
EXCL="$HOME/workspace/muse-backup-excludes.txt"
C="$HOME/muse-backup-checkout"
SRC="$HOME"

mkdir -p "$C/backup-manifests" "$C/memory" "$C/dreams/alignment" "$C/workspace/goals" \
  "$C/workspace/your_files" "$C/workspace/user" "$C/workspace/custom-skills" \
  "$C/workspace/custom-connectors" "$C/workspace/memory" "$C/workspace/cron.d" \
  "$C/workspace/system" "$C/config" "$C/.ssh"

# 根目录白名单文件
for f in AGENTS.md SOUL.md IDENTITY.md USER.md MEMORY.md PROACTIVE_PREFERENCES.md TOOLS.md; do
  [ -f "$SRC/$f" ] && rsync -a "$SRC/$f" "$C/$f"
done

# 目录（--delete 保持与 home 一致）
rsync -a --delete --exclude-from="$EXCL" "$SRC/memory/" "$C/memory/"
rsync -a --delete --exclude-from="$EXCL" "$SRC/dreams/alignment/" "$C/dreams/alignment/"
for d in goals your_files user custom-skills custom-connectors memory; do
  rsync -a --delete --exclude-from="$EXCL" "$SRC/workspace/$d/" "$C/workspace/$d/"
done
# workspace/cron.d：白名单只含备份任务自己的定义文件（归档副本）；其余任务定义不进仓库
mkdir -p "$C/workspace/cron.d/_archive"
[ -f "$SRC/workspace/cron.d/_archive/muse-daily-backup__daily@03:00:00.md" ] && rsync -a "$SRC/workspace/cron.d/_archive/muse-daily-backup__daily@03:00:00.md" "$C/workspace/cron.d/_archive/muse-daily-backup__daily@03:00:00.md"
find "$C/workspace/cron.d" -type f ! -name 'muse-daily-backup__daily@03:00:00.md' -delete 2>/dev/null
find "$C/workspace/cron.d" -type d -empty -delete 2>/dev/null
mkdir -p "$C/workspace/cron.d/daily"
# workspace/system 只备份 system_prompt.md
[ -f "$SRC/workspace/system/system_prompt.md" ] && rsync -a "$SRC/workspace/system/system_prompt.md" "$C/workspace/system/system_prompt.md"
# config 只备份 4 个文件
for f in skills.yaml home.yaml recent-skills.json workspace-state.json; do
  [ -f "$SRC/config/$f" ] && rsync -a "$SRC/config/$f" "$C/config/$f"
done
# ~/.ssh/ 单独同步，不走排除文件（私钥已明确同意备份）
rsync -a --delete "$SRC/.ssh/" "$C/.ssh/"

echo "SYNC_DONE"
# 跳过的大文件/二进制清单（按排除规则，在白名单源路径内查找）
echo "--- skipped binaries (excluded by rule, not in repo) ---"
find "$SRC/memory" "$SRC/dreams/alignment" "$SRC/workspace/goals" "$SRC/workspace/your_files" \
  "$SRC/workspace/user" "$SRC/workspace/custom-skills" "$SRC/workspace/custom-connectors" \
  "$SRC/workspace/memory" "$SRC/workspace/cron.d" "$SRC/workspace/system" \
  -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.gif' -o -iname '*.webp' \
  -o -iname '*.svg' -o -iname '*.ico' -o -iname '*.pdf' -o -iname '*.zip' -o -iname '*.tar' \
  -o -iname '*.gz' -o -iname '*.mp3' -o -iname '*.mp4' -o -iname '*.wav' -o -iname '*.mov' \
  -o -iname '*.avi' -o -iname '*.mkv' -o -iname '*.bin' -o -iname '*.exe' -o -iname '*.node' \
  -o -iname '*.map' -o -iname '*.apk' -o -iname '*.dmg' -o -iname '*.iso' -o -iname '*.sqlite*' \
  -o -iname '*.db' -o -iname '*.woff*' -o -iname '*.ttf' -o -iname '*.otf' \) 2>/dev/null \
  | sed "s|$SRC/||" | sort
echo "--- end skipped ---"

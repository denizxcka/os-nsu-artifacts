#!/usr/bin/env bash
set -e

REPO_ROOT="$HOME/os-nsu-2026"
BACKUP_LOCAL="$HOME/os-nsu-backup"
CURRENT_FOLDER="$(basename "$PWD")"
CUSTOM_MSG="$1"

mkdir -p "$BACKUP_LOCAL"
rsync -a --exclude='.git' "$REPO_ROOT"/ "$BACKUP_LOCAL"/

cd "$REPO_ROOT"
git add -A

if ! git diff --cached --quiet; then
    COMMIT_TEXT="${CUSTOM_MSG:-Backup [$CURRENT_FOLDER]: $(date '+%d-%m-%Y %H:%M:%S')}"
    git commit -m "$COMMIT_TEXT"
    git push -u origin main
    echo "[OK] Папка '$CURRENT_FOLDER' сохранена локально ($BACKUP_LOCAL) и на GitHub."
else
    echo "[INFO] Новых изменений для отправки нет."
fi

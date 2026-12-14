#!/usr/bin/env bash
set -e

RESULTS_DIR="${S6_RESULTS:-$PWD/s6-results}"
BACKUP_LOCAL="$HOME/seminar6-backup"
mkdir -p "$BACKUP_LOCAL"

cp -r "$RESULTS_DIR"/. "$BACKUP_LOCAL"/

git add s6-results/ save.sh
if ! git diff --cached --quiet; then
    git commit -m "Backup results: $(date '+%d-%m-%Y %H:%M:%S')"
    git push -u origin main
    echo "[OK] Файлы сохранены локально ($BACKUP_LOCAL) и отправлены на GitHub."
else
    echo "[INFO] Новых изменений для отправки нет."
fi

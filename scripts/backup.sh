#!/bin/bash
# Скрипт создания резервной копии базы данных PostgreSQL
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BACKUP_DIR="$PROJECT_ROOT/backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.sql"

echo "==> Создание резервной копии БД music_platform..."
(cd "$PROJECT_ROOT" && docker compose exec -T db pg_dump -U postgres -d music_platform --clean --if-exists > "$BACKUP_FILE")

if [ $? -eq 0 ]; then
    echo "==> Резервная копия успешно создана: $BACKUP_FILE"
else
    echo "==> Ошибка создания резервной копии!"
    exit 1
fi

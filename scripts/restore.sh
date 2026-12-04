#!/bin/bash
# Скрипт восстановления базы данных PostgreSQL из резервной копии
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BACKUP_DIR="$PROJECT_ROOT/backups"

FILE_PATH="$1"

if [ -z "$FILE_PATH" ]; then
    FILE_PATH=$(ls -t "$BACKUP_DIR"/*.sql 2>/dev/null | head -n 1)
    if [ -z "$FILE_PATH" ]; then
        if [ -f "$PROJECT_ROOT/music_platform_dump.sql" ]; then
            FILE_PATH="$PROJECT_ROOT/music_platform_dump.sql"
        else
            echo "==> Резервные копии не найдены!"
            exit 1
        fi
    fi
fi

if [ ! -f "$FILE_PATH" ]; then
    echo "==> Файл резервной копии не найден: $FILE_PATH"
    exit 1
fi

echo "==> Восстановление базы данных из: $FILE_PATH"
(
    cd "$PROJECT_ROOT" &&
    docker compose exec -T db psql -v ON_ERROR_STOP=1 -U postgres -d music_platform -c "DROP SCHEMA IF EXISTS public CASCADE; CREATE SCHEMA public;" &&
    cat "$FILE_PATH" | docker compose exec -T db psql -v ON_ERROR_STOP=1 -U postgres -d music_platform
)

if [ $? -eq 0 ]; then
    echo "==> База данных успешно восстановлена!"
else
    echo "==> Ошибка восстановления базы данных!"
    exit 1
fi

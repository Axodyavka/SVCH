# Скрипт создания резервной копии базы данных PostgreSQL
$ProjectRoot = Split-Path $PSScriptRoot -Parent
$BackupDir = Join-Path $ProjectRoot "backups"
if (-not (Test-Path $BackupDir)) {
    New-Item -ItemType Directory -Path $BackupDir | Out-Null
}

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$BackupFile = [System.IO.Path]::GetFullPath((Join-Path $BackupDir "backup_$Timestamp.sql"))
$ContainerTmp = "/tmp/backup_$Timestamp.sql"

Write-Host "==> Создание резервной копии БД music_platform..." -ForegroundColor Cyan

Push-Location $ProjectRoot
try {
    docker compose exec -T db pg_dump -U postgres -d music_platform --clean --if-exists -f $ContainerTmp
    $DumpExit = $LASTEXITCODE

    $CopyExit = 1
    if ($DumpExit -eq 0) {
        docker compose cp "db:$ContainerTmp" "$BackupFile"
        $CopyExit = $LASTEXITCODE
    }
    docker compose exec -T db rm -f $ContainerTmp 2>$null | Out-Null
} finally {
    Pop-Location
}

if ($DumpExit -eq 0 -and $CopyExit -eq 0 -and (Test-Path $BackupFile)) {
    Write-Host "==> Резервная копия успешно создана:" -ForegroundColor Green
    Write-Host "    $BackupFile"
} else {
    Write-Host "==> Ошибка создания резервной копии!" -ForegroundColor Red
    exit 1
}

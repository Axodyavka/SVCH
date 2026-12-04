# Скрипт восстановления базы данных PostgreSQL из резервной копии
param (
    [string]$FilePath
)

$ProjectRoot = Split-Path $PSScriptRoot -Parent
$BackupDir = Join-Path $ProjectRoot "backups"

if (-not $FilePath) {
    $LatestBackup = $null
    if (Test-Path $BackupDir) {
        $LatestBackup = Get-ChildItem -Path $BackupDir -Filter "*.sql" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    }
    if (-not $LatestBackup) {
        $RootDump = Join-Path $ProjectRoot "music_platform_dump.sql"
        if (Test-Path $RootDump) {
            $FilePath = $RootDump
        } else {
            Write-Host "==> Файлы резервных копий не найдены!" -ForegroundColor Red
            exit 1
        }
    } else {
        $FilePath = $LatestBackup.FullName
    }
}

if (-not (Test-Path $FilePath)) {
    Write-Host "==> Файл резервной копии не найден: $FilePath" -ForegroundColor Red
    exit 1
}

$ResolvedFile = (Resolve-Path $FilePath).Path
Write-Host "==> Восстановление базы данных из файла:" -ForegroundColor Cyan
Write-Host "    $ResolvedFile"

# Нормализация кодировки (UTF-16 / UTF-8 BOM -> UTF-8 без BOM) для защиты кириллицы в PowerShell 5.1
$RawBytes = [System.IO.File]::ReadAllBytes($ResolvedFile)
$TempUtf8 = [System.IO.Path]::GetTempFileName()
$ContainerTmp = "/tmp/restore_$([System.IO.Path]::GetRandomFileName()).sql"
$RestoreExit = 1

Push-Location $ProjectRoot
try {
    $Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    if ($RawBytes.Length -ge 2 -and $RawBytes[0] -eq 0xFF -and $RawBytes[1] -eq 0xFE) {
        $Text = [System.Text.Encoding]::Unicode.GetString($RawBytes, 2, $RawBytes.Length - 2)
        [System.IO.File]::WriteAllText($TempUtf8, $Text, $Utf8NoBom)
    } elseif ($RawBytes.Length -ge 2 -and $RawBytes[0] -eq 0xFE -and $RawBytes[1] -eq 0xFF) {
        $Text = [System.Text.Encoding]::BigEndianUnicode.GetString($RawBytes, 2, $RawBytes.Length - 2)
        [System.IO.File]::WriteAllText($TempUtf8, $Text, $Utf8NoBom)
    } elseif ($RawBytes.Length -ge 3 -and $RawBytes[0] -eq 0xEF -and $RawBytes[1] -eq 0xBB -and $RawBytes[2] -eq 0xBF) {
        $Text = [System.Text.Encoding]::UTF8.GetString($RawBytes, 3, $RawBytes.Length - 3)
        [System.IO.File]::WriteAllText($TempUtf8, $Text, $Utf8NoBom)
    } else {
        [System.IO.File]::WriteAllBytes($TempUtf8, $RawBytes)
    }

    docker compose exec -T db psql -v ON_ERROR_STOP=1 -U postgres -d music_platform -c "DROP SCHEMA IF EXISTS public CASCADE; CREATE SCHEMA public;"
    if ($LASTEXITCODE -eq 0) {
        docker compose cp "$TempUtf8" "db:$ContainerTmp"
        if ($LASTEXITCODE -eq 0) {
            docker compose exec -T db psql -v ON_ERROR_STOP=1 -U postgres -d music_platform -f $ContainerTmp
            $RestoreExit = $LASTEXITCODE
        }
    }
} finally {
    docker compose exec -T db rm -f $ContainerTmp 2>$null | Out-Null
    if (Test-Path $TempUtf8) { Remove-Item $TempUtf8 -Force }
    Pop-Location
}

if ($RestoreExit -eq 0) {
    Write-Host "==> База данных успешно восстановлена!" -ForegroundColor Green
} else {
    Write-Host "==> Ошибка восстановления базы данных!" -ForegroundColor Red
    exit 1
}

# Export WSL distribution to tar.gz
param(
    [string]$Distribution = "void",
    [string]$OutputPath = ""
)

$ErrorActionPreference = "Stop"

if (!$OutputPath) {
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $OutputPath = "D:\Backups\${Distribution}-${timestamp}.tar"
}

$backupDir = Split-Path -Parent $OutputPath
if (!(Test-Path $backupDir)) {
    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
}

Write-Host "Exporting $Distribution to $OutputPath..." -ForegroundColor Cyan

wsl --shutdown
wsl --export $Distribution $OutputPath

$size = (Get-Item $OutputPath).Length / 1GB
Write-Host "Export completed: {0:N2} GB" -ForegroundColor Green $size
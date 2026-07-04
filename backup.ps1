# Backup Void Linux distribution
param(
    [string]$OutputPath = "$env:USERPROFILE\Backups\void-rootfs-v1.0.tar"
)

$ErrorActionPreference = "Stop"

Write-Host "=== Backing up Void Linux ===" -ForegroundColor Cyan

# Shutdown WSL
Write-Host "Shutting down WSL..." -ForegroundColor Yellow
wsl --shutdown

# Create backup directory if it doesn't exist
$backupDir = Split-Path -Parent $OutputPath
if (!(Test-Path $backupDir)) {
    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
}

# Export Void Linux
Write-Host "Exporting Void Linux to $OutputPath..." -ForegroundColor Yellow
wsl --export void $OutputPath

# Get file size
$size = (Get-Item $OutputPath).Length / 1GB
Write-Host "Backup completed: {0:N2} GB" -ForegroundColor Green $size
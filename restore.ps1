# Restore Void Linux distribution
param(
    [string]$BackupFile = "",
    [string]$WSLPath = "$env:USERPROFILE\VoidDev\WSL\Void"
)

$ErrorActionPreference = "Stop"

Write-Host "=== VoidDev Kit Restore ===" -ForegroundColor Cyan
Write-Host ""

# Find backup file automatically
if (!$BackupFile) {
    $commonLocations = @(
        "$env:USERPROFILE\VoidDev\Backups\void-rootfs-v1.0.tar",
        "$env:USERPROFILE\Backups\void-rootfs-v1.0.tar",
        "D:\VoidDev\Backups\void-rootfs-v1.0.tar",
        "D:\Backups\void-rootfs-v1.0.tar"
    )
    
    foreach ($loc in $commonLocations) {
        if (Test-Path $loc) {
            $BackupFile = $loc
            Write-Host "Found backup at: $BackupFile" -ForegroundColor Green
            break
        }
    }
    
    if (!$BackupFile) {
        Write-Host "Backup file not found. Please specify with -BackupFile parameter" -ForegroundColor Red
        Write-Host "Common locations searched:" -ForegroundColor Yellow
        $commonLocations | ForEach-Object { Write-Host "  - $_" -ForegroundColor Gray }
        exit 1
    }
}

if (!(Test-Path $BackupFile)) {
    Write-Host "Backup file not found: $BackupFile" -ForegroundColor Red
    exit 1
}

# Check WSL
Write-Host "Checking WSL..." -ForegroundColor Yellow
try {
    $wslVersion = wsl --version 2>$null
    if (!$wslVersion) {
        Write-Host "WSL not installed. Run: wsl --install" -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host "WSL not installed. Run: wsl --install" -ForegroundColor Red
    exit 1
}

# Check Docker Desktop
Write-Host "Checking Docker Desktop..." -ForegroundColor Yellow
try {
    $dockerVersion = docker --version 2>$null
    if (!$dockerVersion) {
        Write-Host "Docker Desktop not installed. Install from: https://docker.com/products/docker-desktop" -ForegroundColor Yellow
    } else {
        Write-Host "Docker Desktop: OK" -ForegroundColor Green
    }
} catch {
    Write-Host "Docker Desktop not installed" -ForegroundColor Yellow
}

# Shutdown WSL
Write-Host "Shutting down WSL..." -ForegroundColor Yellow
wsl --shutdown

# Create WSL directory
$wslDir = Split-Path -Parent $WSLPath
if (!(Test-Path $wslDir)) {
    New-Item -ItemType Directory -Path $wslDir -Force | Out-Null
}

# Unregister existing void distribution (if exists)
if (wsl -l -v 2>$null | Select-String "void") {
    Write-Host "Removing existing Void distribution..." -ForegroundColor Yellow
    wsl --unregister void 2>$null
}

# Import Void Linux
Write-Host "Importing Void Linux from $BackupFile..." -ForegroundColor Cyan
wsl --import void $WSLPath $BackupFile --version 2

# Set default user
Write-Host "Configuring default user..." -ForegroundColor Yellow
@"
[wsl]
defaultUser=root
"@ | Set-Content -Path "$WSLPath\wsl.conf" -Force

Write-Host ""
Write-Host "=== Restore completed! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Run: .\doctor.ps1" -ForegroundColor White
Write-Host "  2. Start Open WebUI: wsl -d void -c `"docker compose up -d`"" -ForegroundColor White
Write-Host ""
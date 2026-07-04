# Void Development Environment Installer
param(
    [string]$WSLPath = "$env:USERPROFILE\WSL\Void",
    [string]$BackupFile = "$env:USERPROFILE\Backups\void-rootfs-v1.0.tar",
    [switch]$InstallDockerDesktop
)

$ErrorActionPreference = "Stop"

Write-Host "=== Void Development Environment Installer ===" -ForegroundColor Cyan

# Check if running as Administrator
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "Please run this script as Administrator" -ForegroundColor Red
    exit 1
}

# Enable WSL2
Write-Host "`n[1/5] Enabling WSL2..." -ForegroundColor Yellow
wsl --install --no-distribution
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart

# Install Docker Desktop
if ($InstallDockerDesktop) {
    Write-Host "`n[2/5] Installing Docker Desktop..." -ForegroundColor Yellow
    $dockerInstaller = "$env:TEMP\Docker Desktop Installer.exe"
    Invoke-WebRequest -Uri "https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe" -OutFile $dockerInstaller
    Start-Process -FilePath $dockerInstaller -ArgumentList "install", "--quiet" -Wait
}

# Import or setup Void Linux
Write-Host "`n[3/5] Setting up Void Linux..." -ForegroundColor Yellow
if ($BackupFile -and (Test-Path $BackupFile)) {
    wsl --unregister void 2>$null
    wsl --import void $WSLPath $BackupFile --version 2
} else {
    if (wsl -l -v | Select-String "void") {
        Write-Host "Void Linux already installed" -ForegroundColor Green
    } else {
        Write-Host "Please download Void Linux rootfs and run with -BackupFile parameter" -ForegroundColor Yellow
    }
}

# Set Void as default WSL (optional)
# wsl --set-default void

Write-Host "`n[4/5] Installing development tools..." -ForegroundColor Yellow
wsl -d void -e bash -c "
    xbps-install -Suy -y && `
    xbps-install -y base-devel git curl wget vim
"

Write-Host "`n[5/5] Running bootstrap script..." -ForegroundColor Yellow
if (Test-Path ".\bootstrap.sh") {
    wsl -d void -e bash -c "cd /mnt/c/WSL/Void && bash bootstrap.sh"
}

Write-Host "`n=== Installation completed! ===" -ForegroundColor Green
Write-Host "Restart your computer to complete WSL2 setup" -ForegroundColor Cyan
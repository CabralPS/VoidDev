# Migration Guide

## From Corporate Notebook to Personal Computer

### Scenario: You already have everything configured (recommended)

#### On the source machine (current notebook):

```powershell
# 1. Stop all running containers
docker compose down

# 2. Shutdown WSL
wsl --shutdown

# 3. Create backup
wsl --export void D:\Backups\void-dev.tar

# 4. Copy the file to external drive or cloud storage
# File size: ~8-12 GB depending on installed packages
```

#### On the destination machine (personal computer):

```powershell
# 1. Install WSL2
wsl --install

# 2. Install Docker Desktop
# Download from: https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe
# Run installer, enable WSL2 integration

# 3. Restore Void Linux
wsl --import void C:\WSL\Void D:\Backups\void-dev.tar --version 2

# 4. Set default user (create wsl.conf)
"[wsl]`ndefaultUser=root" | Out-File -FilePath "C:\WSL\Void\wsl.conf" -Encoding ascii

# 5. Start Open WebUI
wsl -d void -c "cd ~/projects && docker compose up -d"

# 6. Add API keys in Open WebUI interface
```

**Total time: ~15 minutes** (most time is file copy)

---

### Scenario: Fresh installation (no backup)

#### 1. Enable WSL2

Run PowerShell as Administrator:

```powershell
wsl --install
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
```

Restart your computer.

#### 2. Install Docker Desktop

1. Download from [Docker website](https://www.docker.com/products/docker-desktop/)
2. Run installer
3. Enable WSL2 integration in settings
4. Restart if prompted

#### 3. Setup Void Linux

**Option A: Use existing backup**

```powershell
wsl --import void C:\WSL\Void path\to\void-dev.tar --version 2
```

**Option B: Install fresh Void Linux**

```powershell
# Download Void Linux rootfs
# Import as WSL distribution
wsl --import void C:\WSL\Void void-rootfs.tar --version 2
```

#### 4. Run bootstrap

```bash
wsl -d void
bash bootstrap.sh
```

#### 5. Setup Open WebUI

```bash
cd ~/projects
docker compose up -d
```

Access: http://localhost:3000

#### 6. Configure APIs

In Open WebUI interface:

1. Go to Settings → API
2. Add your API keys:
   - Anthropic (Claude)
   - OpenAI
   - NVIDIA
   - Z.ai
   - OpenRouter

**Total time: ~45-60 minutes** (download speeds dependent)

---

## Troubleshooting

### WSL2 not working

```powershell
# Check virtualization is enabled
# BIOS: Intel VT-x or AMD SVM must be enabled

# Update WSL
wsl --update

# Set WSL2 as default
wsl --set-default-version 2
```

### Docker not working inside WSL

```bash
# Docker Desktop should be running
# Check integration: Docker Desktop → Settings → WSL Integration

# Restart Docker Desktop
# Restart WSL
wsl --shutdown
```

### Permission issues

```bash
# Fix home directory permissions
sudo chown -R root:root ~
```

### Open WebUI not starting

```bash
# Check if port 3000 is available
netstat -ano | findstr :3000

# Use different port
docker compose --env-file .env up -d
```

---

## Synchronization Between Machines

For keeping multiple machines in sync:

1. **Use version control** for code in `~/projects`
2. **Backup WSL** before major changes
3. **Document API keys** in a password manager
4. **Regular backups** with `backup.ps1`
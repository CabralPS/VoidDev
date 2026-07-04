# VoidDev Kit

Portable development environment kit for Void Linux on WSL2.

**Version:** 1.0 (Vision)  
**Release Date:** 2026-07-04  
**Backup Location:** `%USERPROFILE%\Backups\void-rootfs-v1.0.tar`

## Quick Start

### Fresh Installation

```powershell
# Run as Administrator
.\install.ps1 -InstallDockerDesktop

# Restore from backup
.\restore.ps1
```

### Existing Void Linux

```bash
# Run bootstrap
bash bootstrap.sh

# Start Open WebUI
docker compose up -d
```

## Versions

| Version | Codename | Date       | Status  |
|---------|----------|------------|---------|
| 1.0.0   | Vision   | 2026-07-04 | Stable  |

See [CHANGELOG.md](CHANGELOG.md) for details.

## Components

| Tool | Purpose |
|------|---------|
| Void Linux | Base distribution |
| WSL2 | Windows Subsystem for Linux |
| Docker Desktop | Container runtime |
| Claude Code | AI coding assistant |
| Codex | OpenAI CLI |
| Kilo | Development tool |
| Open WebUI | Local AI interface |
| Python + FastAPI | Backend development |
| PaddleOCR | OCR processing |
| YOLO | Object detection |

## API Configuration

1. Copy the example file:
   ```powershell
   cp .env.example .env
   ```

2. Edit `.env` and add your API keys:
   ```bash
   WEBUI_SECRET_KEY=your-secret-key
   OPENAI_API_KEY=sk-...
   ANTHROPIC_API_KEY=sk-ant-...
   NVIDIA_API_KEY=nvapi-...
   ZAI_API_KEY=...
   OPENROUTER_API_KEY=...
   ```

3. Start Open WebUI:
   ```bash
   docker compose --env-file .env up -d
   ```

See [docs/API_KEYS.md](docs/API_KEYS.md) for detailed instructions on obtaining API keys.

## Backup & Restore

```powershell
# Create backup (default: %USERPROFILE%\VoidDev\Backups)
.\backup.ps1

# Restore from backup (auto-finds backup in common locations)
.\restore.ps1

# Custom paths
.\backup.ps1 -OutputPath "E:\MyBackups\void.tar"
.\restore.ps1 -BackupFile "E:\MyBackups\void.tar" -WSLPath "D:\WSL\Void"
```

> **Note:** The backup file (`void-rootfs-v1.0.tar`, ~14 GB) is stored separately from the repository. Keep it in cloud storage (OneDrive, Google Drive) or external drive.

## Update

```bash
# Update system and packages
bash update.sh
```

## Directory Structure

```
VoidDev/                    # Git repository (~25 KB)
├── bootstrap.sh            # Install dev tools
├── docker-compose.yml      # Open WebUI
├── docker-compose-full.yml # With API keys
├── .env.example            # API keys template
├── install.ps1             # Windows installer
├── update.sh               # Update script
├── backup.ps1              # Backup WSL
├── restore.ps1             # Restore WSL (auto-finds backup)
├── export-wsl.ps1          # Export any distro
├── doctor.ps1 / doctor.bat # Environment diagnostic
├── README.md               # This file
└── docs/                   # Additional docs

%USERPROFILE%\VoidDev\      # Outside git (created on restore)
├── Backups\
│   └── void-rootfs-v1.0.tar    # Your 14 GB backup
└── WSL\Void\                   # WSL distribution
```

## Requirements

- Windows 11 (or Windows 10 21H2+)
- Virtualization enabled in BIOS (Intel VT-x / AMD SVM)
- 16GB RAM recommended
- 20GB free disk space minimum

## License

MIT License - See LICENSE file for details.

## Support

For issues, questions, or contributions, please visit the GitHub repository.
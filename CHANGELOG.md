# Changelog

All notable changes to VoidDev Kit are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-07-04

### Added

**Initial Release - "Vision"**

#### Core Environment
- Void Linux on WSL2
- WSL2 integration with Windows
- Docker Desktop integration

#### Development Tools
- Git (version control)
- Node.js + npm
- Python 3 + pip
- Java 17 + Maven
- Docker CLI

#### AI Tools
- Claude Code (Anthropic)
- Codex (OpenAI)
- Kilo
- Qwen Code
- Open WebUI (local AI interface)

#### Computer Vision
- YOLO (ultralytics)
- PaddleOCR

#### Projects
- VisionScanInsights (included in backup)

#### Scripts
- `bootstrap.sh` - Install all development tools
- `update.sh` - Update system and packages
- `install.ps1` - Windows automated installer
- `backup.ps1` - Create WSL backup
- `restore.ps1` - Restore from backup
- `export-wsl.ps1` - Export any WSL distribution
- `doctor.ps1` - Environment diagnostic tool

#### Docker Compose
- `docker-compose.yml` - Open WebUI basic setup
- `docker-compose-full.yml` - Open WebUI with API key support

#### Documentation
- `README.md` - Main documentation
- `SUMMARY.md` - Quick overview
- `VERSION` - Version information file
- `docs/MIGRATION.md` - Migration guide
- `docs/API_KEYS.md` - API configuration guide
- `docs/QUICK_REFERENCE.md` - Daily commands reference

#### Backup
- Complete environment backup (14.17 GB)
- Restorable on any Windows 11 machine
- Preserves all tools, configurations, and projects

### Technical Details
- Backup format: WSL2 tar export
- Restoration time: ~15 minutes
- Fresh install time: ~45-60 minutes
- Disk space required: 20GB minimum

---

## [Unreleased]

### Planned for v1.1
- PostgreSQL support
- Redis support
- Automated testing suite
- CI/CD integration examples

### Under Consideration for v2.0
- Multi-distribution support
- Cloud sync integration
- Automated version updates
- Plugin system
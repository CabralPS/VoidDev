# Quick Reference

## Daily Commands

### WSL Management

```powershell
# Start Void Linux
wsl -d void

# List distributions
wsl -l -v

# Shutdown all WSL
wsl --shutdown

# Shutdown specific distro
wsl --terminate void
```

### Docker

```bash
# Start Open WebUI
docker compose up -d

# Stop Open WebUI
docker compose down

# View logs
docker compose logs -f

# Restart
docker compose restart
```

### Backup

```powershell
# Quick backup
.\backup.ps1

# Full export with timestamp
.\export-wsl.ps1
```

### Update

```bash
# Update everything
bash update.sh

# Only system packages
xbps-install -Suy -y
```

---

## Environment Locations

| Component | Location |
|-----------|----------|
| Void rootfs | `C:\WSL\Void\` |
| Backup file | `D:\Backups\void-dev.tar` |
| Projects | `~/projects` (inside WSL) |
| Docker volumes | Docker Desktop manages |
| API keys | Open WebUI UI or `.env` |

---

## Common Issues

| Problem | Solution |
|---------|----------|
| WSL won't start | `wsl --update`, restart PC |
| Docker not found | Install Docker Desktop, enable WSL integration |
| Permission denied | Run PowerShell as Administrator |
| Port 3000 in use | Change port in docker-compose.yml |
| Slow performance | Move WSL to SSD, check antivirus |

---

## Performance Tips

1. **Move WSL to SSD** (if not already)
2. **Disable Windows Defender** for WSL folder (optional)
3. **Allocate more RAM** to WSL in `.wslconfig`
4. **Use Docker volumes** for persistent data
5. **Regular cleanup**: `xbps-remove -O` (orphaned packages)

Example `.wslconfig` for more RAM:

```ini
[wsl2]
memory=8GB
processors=4
swap=4GB
```

Place at: `C:\Users\axnva\.wslconfig`
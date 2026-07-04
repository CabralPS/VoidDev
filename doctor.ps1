# VoidDev Kit Doctor
# Diagnostic script for VoidDev environment
# Run: .\doctor.ps1

$Host.UI.RawUI.WindowTitle = "VoidDev Kit Doctor"

Write-Host "=== VoidDev Kit Doctor ===" -ForegroundColor Cyan
Write-Host "Version: 1.0 (Vision)" -ForegroundColor Gray
Write-Host ""

$OK = 0
$WARN = 0
$FAIL = 0

function Test-Comp {
    param($Name, $Result)
    if ($Result) {
        Write-Host ("{0,-25}" -f $Name) -NoNewline
        Write-Host "OK" -ForegroundColor Green
        $script:OK++
    } else {
        Write-Host ("{0,-25}" -f $Name) -NoNewline
        Write-Host "FAIL" -ForegroundColor Red
        $script:FAIL++
    }
}

function Test-CompWarn {
    param($Name, $Result)
    if ($Result) {
        Write-Host ("{0,-25}" -f $Name) -NoNewline
        Write-Host "OK" -ForegroundColor Green
        $script:OK++
    } else {
        Write-Host ("{0,-25}" -f $Name) -NoNewline
        Write-Host "OFFLINE" -ForegroundColor Yellow
        $script:WARN++
    }
}

# WSL
$r = wsl --version 2>$null
Test-Comp "WSL" ($r -ne $null)

# Docker Desktop
$r = docker --version 2>$null
Test-Comp "Docker Desktop" ($r -match "Docker version")

# Void Linux
wsl -d void -e bash -c "true" 2>$null
Test-Comp "Void Linux" ($LASTEXITCODE -eq 0)

# Git
wsl -d void -e bash -c "git --version" 2>$null | Out-Null
Test-Comp "Git" ($LASTEXITCODE -eq 0)

# Node.js
wsl -d void -e bash -c "node --version" 2>$null | Out-Null
Test-Comp "Node.js" ($LASTEXITCODE -eq 0)

# Python
wsl -d void -e bash -c "python --version" 2>$null | Out-Null
Test-Comp "Python" ($LASTEXITCODE -eq 0)

# Java
wsl -d void -e bash -c "java -version 2>&1" 2>$null | Out-Null
Test-Comp "Java" ($LASTEXITCODE -eq 0)

# Maven
wsl -d void -e bash -c "mvn --version 2>&1" 2>$null | Out-Null
Test-Comp "Maven" ($LASTEXITCODE -eq 0)

# Claude Code
wsl -d void -e bash -c "claude --version 2>&1" 2>$null | Out-Null
Test-Comp "Claude Code" ($LASTEXITCODE -eq 0)

# Codex
wsl -d void -e bash -c "npx @openai/codex --version 2>&1" 2>$null | Out-Null
Test-Comp "Codex" ($LASTEXITCODE -eq 0)

# Kilo
wsl -d void -e bash -c "kilo --version 2>&1" 2>$null | Out-Null
Test-Comp "Kilo" ($LASTEXITCODE -eq 0)

# Open WebUI
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000" -TimeoutSec 3 -UseBasicParsing 2>$null
    Test-CompWarn "Open WebUI" ($response.StatusCode -eq 200)
} catch {
    Test-CompWarn "Open WebUI" $false
}

# Docker Compose
$r = wsl -d void -e bash -c "docker compose ps 2>&1" 2>$null
Test-CompWarn "Docker Compose" ($r -match "running")

# VisionScanInsights
wsl -d void -e bash -c "test -d ~/projects/VisionScanInsights" 2>$null | Out-Null
Test-Comp "VisionScanInsights" ($LASTEXITCODE -eq 0)

# Summary
Write-Host ""
Write-Host "Summary: " -NoNewline
Write-Host "$OK OK" -ForegroundColor Green -NoNewline
Write-Host ", $WARN warnings" -ForegroundColor Yellow -NoNewline
Write-Host ", $FAIL failures" -ForegroundColor Red

if ($FAIL -gt 0) {
    Write-Host ""
    Write-Host "Recommendation: Run .\install.ps1 to repair" -ForegroundColor Yellow
}
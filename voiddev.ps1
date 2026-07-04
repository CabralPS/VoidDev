# VoidDev CLI - Interactive Menu
# Run: .\voiddev.ps1

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "       VoidDev Kit v1.0" -ForegroundColor White
Write-Host "         Vision" -ForegroundColor Gray
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""

$choices = @(
    "1 - Instalar",
    "2 - Restaurar",
    "3 - Backup",
    "4 - Atualizar",
    "5 - Doctor",
    "6 - Abrir Void",
    "7 - Abrir Open WebUI",
    "8 - Atualizar Backup",
    "9 - Sair"
)

$choices | ForEach-Object { Write-Host $_ -ForegroundColor White }
Write-Host ""

$choice = Read-Host "Escolha uma opção (1-9)"

switch ($choice) {
    "1" { & ".\install.ps1" }
    "2" { & ".\restore.ps1" }
    "3" { & ".\backup.ps1" }
    "4" { wsl -d void -e bash -c "bash ~/bootstrap.sh" }
    "5" { & ".\doctor.bat" }
    "6" { wsl -d void }
    "7" { 
        Write-Host "Abrindo Open WebUI em http://localhost:3000" -ForegroundColor Cyan
        Start-Process "http://localhost:3000"
    }
    "8" { & ".\backup.ps1" }
    "9" { Write-Host "Obrigado por usar VoidDev Kit!" -ForegroundColor Cyan }
    default { Write-Host "Opção inválida!" -ForegroundColor Red }
}
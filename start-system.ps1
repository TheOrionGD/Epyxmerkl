# Epyxmerkl Security System Launcher (PowerShell)
# Launches epyxmerkl-backend on Port 5000, epyxmerkl-app frontend, and epyxmerkl-agent Windows Endpoint Agent

param (
    [switch]$SkipAgent
)

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "         EPYXMERKL ENTERPRISE ACCESS PORTAL LAUNCHER          " -ForegroundColor White -BackgroundColor DarkBlue
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host ""

$backendPath = Join-Path $PSScriptRoot "epyxmerkl-backend"
$frontendPath = Join-Path $PSScriptRoot "epyxmerkl-app"
$agentPath = Join-Path $PSScriptRoot "epyxmerkl-agent"

Write-Host "[1/3] Starting Epyxmerkl Backend Server on Port 5000..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$backendPath'; `$env:PORT=5000; Write-Host 'Starting Epyxmerkl Backend on Port 5000...' -ForegroundColor Green; node index.js"

Start-Sleep -Seconds 2

Write-Host "[2/3] Starting Epyxmerkl Frontend Web App (Vite Dev Server)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$frontendPath'; Write-Host 'Starting Epyxmerkl Frontend Dev Server...' -ForegroundColor Green; npm run dev"

if (-not $SkipAgent -and (Test-Path $agentPath)) {
    Start-Sleep -Seconds 1
    Write-Host "[3/3] Building & Starting Epyxmerkl Windows Endpoint Agent (Tray App)..." -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$agentPath'; Write-Host 'Building & Running Epyxmerkl Agent Tray App...' -ForegroundColor Green; dotnet run --project EpyxmerklAgentTray/EpyxmerklAgentTray.csproj"
}

Write-Host ""
Write-Host "==========================================================" -ForegroundColor Green
Write-Host "  ALL SYSTEM SERVICES LAUNCHED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "  Backend API:      http://localhost:5000" -ForegroundColor White
Write-Host "  Frontend Web:     http://localhost:5173" -ForegroundColor White
Write-Host "  Endpoint Agent:   EpyxmerklAgent Tray App (.NET 8)" -ForegroundColor White
Write-Host "==========================================================" -ForegroundColor Green
Write-Host ""


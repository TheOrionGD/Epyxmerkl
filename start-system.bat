@echo off
TITLE Epyxmerkl Enterprise Security Launcher
COLOR 0A
echo ==========================================================
echo          EPYXMERKL ENTERPRISE ACCESS PORTAL LAUNCHER          
echo ==========================================================
echo.
echo [1/3] Launching Epyxmerkl Backend on Port 5000...
start "Epyxmerkl Backend Server (Port 5000)" cmd /k "cd /d %~dp0epyxmerkl-backend && set PORT=5000 && node index.js"

timeout /t 2 /nobreak >nul

echo [2/3] Launching Epyxmerkl Frontend Dev Server...
start "Epyxmerkl Frontend Web App" cmd /k "cd /d %~dp0epyxmerkl-app && npm run dev"

timeout /t 1 /nobreak >nul

echo [3/3] Launching Epyxmerkl Windows Endpoint Agent (.NET 8 Tray)...
start "Epyxmerkl Endpoint Agent Tray" cmd /k "cd /d %~dp0epyxmerkl-agent && dotnet run --project EpyxmerklAgentTray/EpyxmerklAgentTray.csproj"

echo.
echo ==========================================================
echo  ALL SYSTEM SERVICES LAUNCHED SUCCESSFULLY!
echo  Backend API:      http://localhost:5000
echo  Frontend Web:     http://localhost:5173
echo  Endpoint Agent:   EpyxmerklAgent Tray App (.NET 8)
echo ==========================================================
echo.
pause


@echo off
setlocal
cd /d "%~dp0"

:: Si no es admin, volver a abrir este mismo archivo como administrador (solo una vez).
net session >nul 2>&1
if errorlevel 1 (
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

echo [Quinta Scarlet] Cerrando instancias anteriores...
taskkill /F /IM node.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo [Quinta Scarlet] Abriendo red local para meseros y cocina...
powershell -NoProfile -Command "Get-NetConnectionProfile | Set-NetConnectionProfile -NetworkCategory Private" 2>nul
netsh advfirewall firewall delete rule name="Quinta Scarlet API 4000" >nul 2>&1
netsh advfirewall firewall add rule name="Quinta Scarlet API 4000" dir=in action=allow protocol=TCP localport=4000 profile=domain,private,public enable=yes
if exist "%ProgramFiles%\nodejs\node.exe" (
  netsh advfirewall firewall delete rule name="Quinta Scarlet Node 4000" >nul 2>&1
  netsh advfirewall firewall add rule name="Quinta Scarlet Node 4000" dir=in action=allow program="%ProgramFiles%\nodejs\node.exe" profile=domain,private,public enable=yes
)

start "Quinta Scarlet API" cmd /k "cd /d %~dp0 && npm run dev:server"
timeout /t 3 /nobreak >nul
start "Quinta Scarlet Laptop" cmd /k "cd /d %~dp0 && npm run dev:laptop"
timeout /t 4 /nobreak >nul
start "" "http://localhost:5173/Quinta-Scarlet/"
endlocal

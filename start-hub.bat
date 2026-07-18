@echo off
setlocal
start "Quinta Scarlet API" cmd /k "cd /d %~dp0 && npm run dev:server"
start "Quinta Scarlet Laptop" cmd /k "cd /d %~dp0 && npm run dev:laptop"
endlocal

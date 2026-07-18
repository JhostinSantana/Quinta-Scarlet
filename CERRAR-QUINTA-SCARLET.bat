@echo off
echo Cerrando procesos Quinta Scarlet/Node anteriores...
taskkill /F /IM node.exe >nul 2>&1
timeout /t 2 /nobreak >nul
echo Listo. Ahora ejecuta INSTALAR.bat o Iniciar Quinta Scarlet.bat
pause

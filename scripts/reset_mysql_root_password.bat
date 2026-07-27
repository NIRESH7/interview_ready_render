@echo off
REM Reset MySQL root password to: Interview@123
REM Requires Administrator: right-click PowerShell/CMD -> Run as administrator
setlocal
set MYSQL_BIN=C:\Program Files\MySQL\MySQL Server 8.0\bin
set INIT_FILE=%TEMP%\mysql-init-reset.txt

echo Creating init file...
echo ALTER USER 'root'@'localhost' IDENTIFIED BY 'Interview@123'; > "%INIT_FILE%"
echo FLUSH PRIVILEGES; >> "%INIT_FILE%"

echo Stopping MySQL80...
net stop MySQL80
if errorlevel 1 (
  echo Failed to stop MySQL80. Run this file as Administrator.
  pause
  exit /b 1
)

echo Starting MySQL with temporary password reset...
start "mysqld-reset" /B "%MYSQL_BIN%\mysqld.exe" --defaults-file="C:\ProgramData\MySQL\MySQL Server 8.0\my.ini" --init-file="%INIT_FILE%" --console

timeout /t 12 /nobreak >nul

echo Stopping temporary mysqld...
taskkill /IM mysqld.exe /F >nul 2>&1
timeout /t 3 /nobreak >nul

echo Starting MySQL80 normally...
net start MySQL80

echo.
echo Done. New root password: Interview@123
echo Put this in backend\.env:
echo   MYSQL_PASSWORD=Interview@123
echo.
del "%INIT_FILE%" >nul 2>&1
pause

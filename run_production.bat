@echo off
REM Production start — https://apiscoregenerator.trmr.in → proxy → :3028
setlocal
cd /d "%~dp0"

if not exist "venv\Scripts\python.exe" (
  echo Creating venv...
  py -3 -m venv venv
)

echo Installing dependencies...
call "venv\Scripts\pip.exe" install -r requirements.txt
if errorlevel 1 exit /b 1

echo Checking MySQL...
call "venv\Scripts\python.exe" scripts\check_db.py
if errorlevel 1 (
  echo DB check failed. Set production MYSQL_* in .env
  exit /b 1
)

echo Starting API on 0.0.0.0:3028 (no reload)
call "venv\Scripts\python.exe" -m uvicorn app.main:app --host 0.0.0.0 --port 3028

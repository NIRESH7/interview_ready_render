@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo  Interview Evaluator API - local start
echo ========================================

if not exist "venv\Scripts\python.exe" (
  echo Creating venv...
  py -3 -m venv venv
  if errorlevel 1 (
    echo Failed to create venv. Is Python installed?
    exit /b 1
  )
)

echo Installing dependencies...
call "venv\Scripts\pip.exe" install -r requirements.txt
if errorlevel 1 (
  echo pip install failed.
  exit /b 1
)

echo Checking MySQL connection...
call "venv\Scripts\python.exe" scripts\check_db.py
if errorlevel 1 (
  echo.
  echo DB connection failed. Edit .env MYSQL_PASSWORD / MYSQL_USER and retry.
  exit /b 1
)

echo.
echo Starting backend on http://127.0.0.1:8000
echo Docs: http://127.0.0.1:8000/docs
echo Press Ctrl+C to stop.
echo.
call "venv\Scripts\python.exe" -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

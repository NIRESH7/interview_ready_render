# Interview Evaluator API - local start (PowerShell)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "========================================"
Write-Host " Interview Evaluator API - local start"
Write-Host "========================================"

if (-not (Test-Path ".\venv\Scripts\python.exe")) {
  Write-Host "Creating venv..."
  py -3 -m venv venv
}

Write-Host "Installing dependencies..."
& .\venv\Scripts\pip.exe install -r requirements.txt

Write-Host "Checking MySQL connection..."
& .\venv\Scripts\python.exe .\scripts\check_db.py
if ($LASTEXITCODE -ne 0) {
  Write-Host ""
  Write-Host "DB connection failed. Edit .env MYSQL_PASSWORD / MYSQL_USER and retry."
  exit 1
}

Write-Host ""
Write-Host "Starting backend on http://127.0.0.1:8000"
Write-Host "Docs: http://127.0.0.1:8000/docs"
Write-Host "Press Ctrl+C to stop."
Write-Host ""
& .\venv\Scripts\python.exe -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

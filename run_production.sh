#!/usr/bin/env bash
# Production start — https://apiscoregenerator.trmr.in → proxy → :3028
set -euo pipefail
cd "$(dirname "$0")"

if [[ ! -d venv ]]; then
  python3 -m venv venv
fi
# shellcheck disable=SC1091
source venv/bin/activate
pip install -r requirements.txt -q

echo "Checking MySQL..."
python scripts/check_db.py

echo "Starting API on 0.0.0.0:3028 (no reload)"
exec python -m uvicorn app.main:app --host 0.0.0.0 --port 3028

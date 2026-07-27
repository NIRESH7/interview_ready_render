# MySQL deploy — local + production (apiscoregenerator.trmr.in)

## Production (live server)

Public URL: **https://apiscoregenerator.trmr.in**  
App process port: **3028** (reverse proxy → `127.0.0.1:3028`)  
Database: **apiscoregenerator**

### 1) Upload backend and create venv
```bash
cd interview_evaluator/backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 2) Production `.env`
```bash
cp .env.production.example .env
nano .env
```

Set:
```env
MYSQL_HOST=127.0.0.1
MYSQL_PORT=3306
MYSQL_USER=apiscoregenerator
MYSQL_PASSWORD=<panel_password>
MYSQL_DATABASE=apiscoregenerator
OPENAI_API_KEY=...
GEMINI_API_KEY=...
```

If the host panel shows a remote MySQL hostname, set `MYSQL_HOST` to that value.

### 3) Create tables + seed questions/prompt
```bash
mysql -u apiscoregenerator -p apiscoregenerator < scripts/prod_01_create_tables.sql
mysql -u apiscoregenerator -p apiscoregenerator < scripts/prod_03_insert_questions_and_prompt.sql
```

Expect ~360 questions and one `scoring_prompt` row.

### 4) Verify DB
```bash
python scripts/check_db.py
```

### 5) Start API on port 3028
```bash
chmod +x run_production.sh
./run_production.sh
```

Or:
```bash
uvicorn app.main:app --host 0.0.0.0 --port 3028
```

Do **not** use `--reload` in production. Prefer systemd/supervisord/panel process manager.

### 6) Smoke test
```bash
curl https://apiscoregenerator.trmr.in/api/v1/onboarding/options
# or docs:
# https://apiscoregenerator.trmr.in/docs
```

### 7) Flutter / frontend
Default API base is already `https://apiscoregenerator.trmr.in`.

Local override:
```bash
flutter run -d chrome --web-port=8890 --dart-define=API_BASE_URL=http://127.0.0.1:8000
```

---

## Local development (Option A — SQL)

### 1) Create DB + tables
```bash
mysql -u root -p < scripts/01_create_database.sql
```

### 2) Insert questions + system prompt
```bash
mysql -u root -p < scripts/03_insert_questions_and_prompt.sql
```

Re-running is safe (upserts).

Regenerate seed SQL after Excel/prompt changes:
```bash
# local DB name interview_db
py -3 scripts/generate_insert_sql.py

# production DB name apiscoregenerator
py -3 scripts/generate_insert_sql.py --database apiscoregenerator --out scripts/prod_03_insert_questions_and_prompt.sql
```

### 3) Local `.env`
```bash
cp .env.example .env
```

### 4) Run local API (port 8000)
```bash
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
# or: run_backend.bat
```

---

## Option B — Python Excel seeder (optional)

```bash
pip install -r requirements-seed.txt
python scripts/02_seed_questions.py \
  --excel "/full/path/Question Bank - Behavior Round 1.xlsx" \
  --prompt "/full/path/scoring_prompt_text.txt"
```

---

## CORS

Allowed origins include localhost, Netlify, and `*.trmr.in` / `apiscoregenerator.trmr.in`.

MongoDB is no longer used.

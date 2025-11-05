
# VerraCloud — 1‑Hour QA Technical Exercise (Manual + Structural Testing)

**Duration:** 60 minutes (AI tools allowed)

### Scenario
You are testing a Go-based backend exposing a simple Orders API backed by SQLite.

**Files Provided:**
- `orders.db` — data for users & orders (some intentionally invalid)
- `api_samples.json` — simulated API responses
- `app.log` — backend logs

### Tasks

#### 1. Validate Data (15–20 min)
- Find invalid `status` values (`created`, `paid`, `cancelled` are valid)
- Identify negative or null `amount` values
- Detect orphan `user_id`s (no matching user)
- Find duplicate/missing emails in `users`

#### 2. Review API (15–20 min)
- Compare `api_samples.json` with DB data
- Identify mismatches (e.g., wrong amounts, missing fields, extra fields)

#### 3. Inspect Logs (10–12 min)
- Find errors/warnings and correlate with DB/API issues

#### 4. Document Findings (10–12 min)
Deliverables:
1. `QA_Report.md` — include test plan, 5+ issues, 2–3 bug reports, regression checklist.
2. `queries.sql` — SQL queries executed.
3. `commands.txt` — shell/CLI commands used.

### Example SQL
```sql
SELECT * FROM orders WHERE status NOT IN ('created','paid','cancelled');
SELECT * FROM orders WHERE amount < 0;
SELECT o.* FROM orders o LEFT JOIN users u ON o.user_id = u.id WHERE o.user_id IS NULL OR u.id IS NULL;
SELECT email, COUNT(*) FROM users GROUP BY email HAVING COUNT(*) > 1 OR email IS NULL;
```

### Evaluation Rubric

| Area | Points |
|------|---------|
| Data Validation | 25 |
| API Review | 25 |
| Log Correlation | 15 |
| Documentation | 25 |
| Time Management | 10 |

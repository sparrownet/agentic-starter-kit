# Mandatory Rule: Database Environment Isolation, Backup-First & Safe Rollouts

## 1. 3-Tier Environment Mapping
Projects with persistent databases MUST maintain strict isolation across three environments:
- **Production (`DATABASE_URL`):** Live database serving production traffic only.
- **Local Development (`DATABASE_URL_DEV`):** Isolated development database or schema (e.g., `?schema=dev`) used during local development.
- **Automated Tests (`DATABASE_URL_TEST`):** Isolated test database or schema (e.g., `?schema=test`) used exclusively by automated test runners.

---

## 2. Automated Testing & Local Development Isolation
1. **Zero Test Pollution:** Automated tests MUST run strictly against `DATABASE_URL_TEST` (or in-memory mocks). Test runners MUST fail fast if `DATABASE_URL_TEST` is unset rather than falling back to development or production databases.
2. **No Local Dev Contamination:** Local dev servers, background workers, and job queues MUST connect strictly to `DATABASE_URL_DEV` (never hardcode `DATABASE_URL` in queue/worker modules).
3. **Schema-Aware Raw SQL Safety:** Any raw SQL migration or sync script MUST parse the target schema dynamically from the connection URL (validated against `/^[a-zA-Z_][a-zA-Z0-9_]*$/`) and execute `SET LOCAL search_path TO "<schema>"` inside transactions so `dev`/`test` runs can never accidentally target `public` (Production).

---

## 3. Mandatory Backup-First Protocol
Before running any structural schema change, backfill, or destructive data migration on Production:
1. **Harden `.gitignore` First:** Ensure `backups/`, `*.sql`, `*.dump`, `*.bak`, `*.csv`, and `*backup*.json` are gitignored so exported user data can never leak into Git.
2. **Verified Read-Only Snapshot:** Run a read-only backup inside a `REPEATABLE READ READ ONLY` transaction, write files with restrictive permissions (`0700` dir / `0600` files), generate a SHA-256 checksum manifest with exact row counts, and verify integrity via dry-run before touching any schema.

---

## 4. Zero-Breakage Production Migration Protocol (Strict Authorization)
1. **Never Auto-Migrate Production:** Never run schema migrations or pushes against Production automatically during development or testing.
2. **Rehearse First & Prove Zero Drift:** Rehearse the exact migration script against a fresh copy of `DATABASE_URL_DEV` and `DATABASE_URL_TEST`, and verify zero schema drift between the migration DDL and the ORM schema definition before requesting Production approval.
3. **Expand → Deploy → Contract Pattern (Zero-Downtime Cutover):**
   - **Expand (`--phase=expand`):** Add new tables/columns, backfill inside a single transaction asserting `orphanCount === 0 && postCount === preCount` (auto-rollback on mismatch), and use a temporary safe `DEFAULT` if adding a `NOT NULL` constraint while the previous application version is still serving traffic.
   - **Deploy:** Merge & deploy the new application version and verify health checks pass across all live services.
   - **Contract (`--phase=contract`):** Remove temporary defaults / obsolete columns / legacy env vars only after the new application is confirmed live.
4. **Explicit User Approval & CLI Safety Guard:** Production migration scripts MUST require an explicit CLI safety flag (e.g., `--target=prod --i-understand-this-modifies-production`) and MUST only be executed after presenting the exact schema changes and receiving explicit user authorization.

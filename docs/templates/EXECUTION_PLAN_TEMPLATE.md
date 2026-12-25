# Execution Plan — Initiative XX: [Initiative Name]

This document details the step-by-step technical implementation sequence, parallel subagent boundaries, security verification gates, and rollback playbook for Initiative XX.

---

## 1. Technical Scope & Parallel Subagent Boundaries
- **Goal Summary:** High-level description of what is being built.
- **Architectural Approach:** Key architectural patterns, zero-dependency design decisions, and contract locks.
- **Parallel File Ownership (when running Backend + Frontend concurrently):**
  - `backend_engineer`: `apps/api/`, `packages/db/` (no `git commit` while running in parallel)
  - `frontend_engineer`: `apps/web/` (no `git commit` while running in parallel)
  - `coordinator`: atomic Conventional Commits, full test/build runs, tracking sync, and PR lifecycle

---

## 2. Real-Time Task Checklist

### Phase 0: Pre-Flight Reviews & Approval Gate
- [ ] Register `INITIATIVE-XX-NAME` (`In Definition`) in `docs/INITIATIVES.md`
- [ ] Create feature branch `feature/initiative-xx-name` (`main` untouched)
- [ ] Draft `PRD.md` and `EXECUTION_PLAN.md`
- [ ] *(High-Risk Initiatives)* Run read-only **Security Auditor** threat model + **Adversarial Architect** codebase review + **Chief Tech Lead** contract lock
- [ ] **USER APPROVAL GATE:** User approves PRD & Execution Plan (flip status to `In Progress`)

### Phase 1: Backup-First & Data Foundation *(if DB changes apply)*
- [ ] Verify `.gitignore` excludes `backups/`, `*.sql`, `*.dump`, `*.csv`, `*backup*.json`
- [ ] Run verified read-only Production backup (SHA-256 manifest + row counts)
- [ ] Implement schema & 2-phase migration (`--phase=expand` / `--phase=contract`), rehearse on `DATABASE_URL_DEV` & `DATABASE_URL_TEST`, and verify zero schema drift

### Phase 2: Backend / Core Implementation (`backend_engineer`)
- [ ] Implement API endpoints, services, validation schemas, and security controls per locked `PRD.md` contracts
- [ ] Add co-located unit, integration, and security tests (strictly against `DATABASE_URL_TEST`)

### Phase 3: Frontend / UI Implementation (`frontend_engineer`)
- [ ] Implement UI components, state management, and API client helpers per locked `PRD.md` contracts
- [ ] Add co-located UI and state unit tests

### Phase 4: QA, Pre-PR Security Diff Audit & Pull Request
- [ ] Run full test suite (`npm test`) and production build (`npm run build`) — 100% pass
- [ ] Run read-only **Security Auditor** diff scan across all modified files and remediate any findings
- [ ] Create atomic Conventional Commits on `feature/initiative-xx-name`
- [ ] Push branch and open Pull Request targeting `main` (`gh pr create`) — **do NOT merge without explicit user approval**

### Phase 5: Production Rollout & Merge *(Strict User Approval Gate)*
- [ ] *(If DB migration applies)* Run fresh pre-cutover backup → run `--target=prod --phase=expand` with explicit user approval
- [ ] Mark Initiative `Done` in `docs/INITIATIVES.md`, `PRD.md`, and `EXECUTION_PLAN.md` on the feature branch, push, and merge PR upon explicit user approval
- [ ] *(If DB migration applies)* Wait for live services to pass health checks → run `--target=prod --phase=contract` → remove obsolete legacy env vars → run live smoke check

---

## 3. Rollback Playbook *(Required for Auth, Data, or Infrastructure Initiatives)*
1. **Expand Migration Failure:** Single Postgres transaction rolls back automatically on count/orphan mismatch (Production untouched).
2. **Post-Deploy / Pre-Contract Failure:** Because temporary defaults and legacy compatibility flags remain active during deploy, roll back via 1-click deployment rollback / `git revert` on `main` with zero DB downgrade and zero data loss.
3. **Post-Contract Recovery:** Re-apply temporary default if rolling back code, restore prior deploy, or restore from the verified SHA-256 backup snapshot (only with explicit user approval).

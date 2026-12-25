# PRD — Initiative XX: [Initiative Name]

**Status:** `In Definition`  
**Branch:** `feature/initiative-xx-[name]`  
**New External Dependencies:** `None` *(or list approved packages with trade-off rationale)*

---

## 1. Executive Summary & Objective
- **Problem Statement:** What pain point or requirement does this initiative solve? (Verify root causes empirically against source code / live configs first.)
- **Proposed Solution:** High-level summary of the architectural and user-facing solution.
- **Goals & Measurable Success Criteria (KPIs):** Concrete outcomes and acceptance criteria.
- **Non-Goals (Explicitly Out of Scope):** What is intentionally excluded from this initiative to prevent scope creep and set clear expectations?

---

## 2. Technical Architecture & Data Model
- **Components Affected:** List frontend, backend, worker, or database models modified.
- **Database Schema & Migration Plan (if applicable):**
  - Backup-First snapshot requirement (`REPEATABLE READ READ ONLY`, SHA-256 manifest, gitignored `backups/`).
  - Zero-downtime `Expand → Deploy → Contract` strategy and schema-drift verification on `dev`/`test`.

---

## 3. Locked Backend ↔ Frontend API Contracts
*(Lock exact endpoints, payloads, status codes, and error `code` strings before launching parallel Backend and Frontend subagents.)*

| Endpoint | Auth / Role | Request Body / Params | Success Response | Error Codes |
| :--- | :--- | :--- | :--- | :--- |
| `POST /api/v1/example` | Bearer Session | `{ field: string }` | `200 { data }` | `400 VALIDATION_ERROR`, `401 UNAUTHORIZED`, `429 RATE_LIMITED` |

---

## 4. Security Ship Blockers & Mandatory Security Tests
*(Populated from the read-only Pre-PRD Security Audit for auth, multi-tenancy, webhook, or external-input initiatives.)*

- [ ] **Authentication & Session Safety:** Strict token verification, revocation, and zero prod auth bypasses.
- [ ] **Multi-Tenant / Authorization Isolation:** Every route scopes queries to the authenticated owner (`404` on foreign resource IDs, strict path/input allowlists).
- [ ] **External Input / SSRF / Prompt-Injection / XSS Hardening:** Validate URLs, MIME/magic bytes, payload size caps, rate limits, and output sanitization.
- [ ] **Mandatory Security Tests:** List exact automated security regression tests required before merge.

---

## 5. Environment Matrix (Localhost / Test / Staging / Production)

| Environment | Allowed Origins (CORS) | Auth / External Credentials | Database |
| :--- | :--- | :--- | :--- |
| **Localhost Dev** | `http://localhost:3001` | Dev-only credentials | `DATABASE_URL_DEV` |
| **Automated Tests** | `http://localhost:3001` | Offline mocks / test secrets | `DATABASE_URL_TEST` |
| **Staging (Optional)** | `https://staging.example.com` | Dev/Staging credentials | Staging DB |
| **Production** | `https://app.example.com` | **Prod-only** credentials (never `localhost`) | `DATABASE_URL` |

---

## 6. Definition of Done
- [ ] All unit, integration, and security regression tests pass (`npm test` against `DATABASE_URL_TEST`).
- [ ] Production/static build passes cleanly (`npm run build`).
- [ ] Pre-PR Security Diff Audit returns `SIGN-OFF: PASS`.
- [ ] User approves Production rollout (if applicable) and Pull Request merge into `main`.

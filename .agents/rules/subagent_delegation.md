# Rule: Subagent Delegation & Orchestration

## Policy Directive
For all new initiatives, feature additions, or major implementation phases, work should be delegated to specialized subagents using your runtime's native subagent tool (e.g., `invoke_subagent` in Antigravity, subagent tasks in Claude Code):

### Implementation Specialists (Write Access)
1. **Backend & Data Engineer:** Server routes, database schemas, migrations, auth/security services, queues/workers, and backend tests.
2. **Frontend & UI Engineer:** UI components, state management, client-side caches, accessibility, static build verification, and UI tests.
3. **QA & Test Engineer:** Full regression suites, end-to-end verification, security test matrices, and build checks.

### Advisory & Verification Specialists (Strictly READ-ONLY)
4. **Security Auditor (Two-Stage Gate — Mandatory for Auth, Multi-Tenancy, Webhooks, Payments, or External Inputs):**
   - **Stage A (Pre-PRD Threat Model):** Audit existing codebase and proposed architecture *before* finalizing `PRD.md` to uncover auth/session flaws, IDOR, SSRF, CORS, and secret-handling risks early.
   - **Stage B (Pre-PR Diff Audit):** Audit the actual implemented code *before* opening the Pull Request to catch residual vulnerabilities (path traversal, XSS, secret leakage, prompt injection, rate-limit gaps).
5. **Adversarial Architect Reviewer:** Cross-check `PRD.md` and `EXECUTION_PLAN.md` against the *actual codebase* before coding to uncover deployment cutover races, framework/CSP incompatibilities, schema drift, and breaking API payload changes.
6. **Chief Tech Lead (Readiness Gate):** Verify exact Backend ↔ Frontend API contracts, test-suite impact, tooling compatibility, and rollback playbooks before launching parallel implementation subagents.
7. **Product Manager / Domain Specialist (e.g., AI/ML, Performance, UX):** Consult on user-facing workflows, perceived speed, latency-vs-accuracy trade-offs, and success KPIs before committing to implementation scope.

---

## Parallel Subagent Workspace Discipline
When running multiple implementation subagents concurrently (e.g., Backend + Frontend in parallel):
1. **Lock API Contracts First:** Document exact endpoints, HTTP methods, request/response shapes, and error codes in `PRD.md` before launching parallel workers.
2. **Strictly Disjoint File Trees:** Assign each parallel worker non-overlapping directories (e.g., `apps/api/` vs `apps/web/`). Parallel workers MUST NOT edit shared root files or docs simultaneously.
3. **Coordinator-Owned Git Commits:** Parallel workers MUST NOT run `git commit`. Once all parallel workers finish, the coordinator runs the full test suite + build and creates clean atomic Conventional Commits per layer.

## Rationale
- Prevents costly rework by catching security, deployment, and contract flaws before coding starts.
- Enables safe, zero-conflict parallel development across backend and frontend layers.
- Preserves token efficiency and keeps main conversation context clean.

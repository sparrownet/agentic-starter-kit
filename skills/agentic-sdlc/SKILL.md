---
name: agentic-sdlc
description: >-
  Agentic Software Development Lifecycle (SDLC) engine for Google Antigravity.
  Use when starting new initiatives, managing PRDs, tracking task dashboards,
  orchestrating Git feature branches, running isolated test suites, security diff audits, and opening PRs.
---

# Agentic SDLC Engine

This skill guides the agent through the structured, disciplined Software Development Lifecycle.

---

## 🧭 Workflow Protocol

### 1. Rule Discovery & Empirical Intake
- Always inspect `.agents/rules/` at the start of any new task (`git_branch_pr_workflow.md`, `initiative_tracking.md`, `subagent_delegation.md`, `db_environment_isolation.md`).
- Verify `AGENTS.md` rules are strictly adhered to.
- Inspect real source code, schemas, and live configs before diagnosing root causes or proposing designs.

### 2. Initiative Registration, Pre-Flight Audits & Batch Approval (Phase 0)
- Check `docs/INITIATIVES.md` for the next available Initiative ID (`INITIATIVE-XX-NAME`).
- Register the initiative with `📝 In Definition`.
- Create `docs/INITIATIVE-XX-NAME/PRD.md` (including Non-Goals, Locked API Contracts, Environment Matrix, and Security Ship Blockers) and `docs/INITIATIVE-XX-NAME/EXECUTION_PLAN.md` (including Rollback Playbook when applicable).
- For high-risk initiatives (auth, multi-tenancy, schema migrations, webhooks, AI/external inputs), run read-only **Security Auditor** (threat model), **Adversarial Architect** (codebase check), and **Chief Tech Lead** (contract lock) reviews before coding.
- Batch all open product/architecture questions in one turn so implementation can run autonomously after user approval.

### 3. Git Branch Management & Backup-First Safety
- Create a dedicated Git branch: `git checkout -b feature/initiative-xx-name`.
- Keep the branch active across the entire implementation lifecycle.
- If Production database changes are involved, take a verified read-only backup (`REPEATABLE READ READ ONLY` + SHA-256 manifest in gitignored `backups/`) first, and rehearse `Expand → Contract` strictly on `DATABASE_URL_DEV` and `DATABASE_URL_TEST`.

### 4. Parallel Implementation, Verification & Pre-PR Security Diff Audit
- Delegate Backend and Frontend work to specialized subagents in parallel on **strictly disjoint directories** against locked `PRD.md` contracts (coordinator owns `git commit`).
- Make small, focused Conventional Commits (`feat(...)`, `fix(...)`, `test(...)`) with co-located automated tests.
- Run the full test suite (`npm test` strictly against `DATABASE_URL_TEST`) and production/static build (`npm run build`).
- Run a read-only **Security Auditor** diff scan across all changed files and remediate any findings before opening the Pull Request.

### 5. Pull Request, Clean Status Sync & Merge Authorization
- Push branch and create PR via `gh pr create`.
- Present a clear summary, verification output, and PR link to the user.
- **NEVER merge into `main` or migrate Production DB without explicit user confirmation.**
- Once merge is approved, mark the initiative `Done` across `docs/INITIATIVES.md`, `PRD.md`, and `EXECUTION_PLAN.md` **on the feature branch right before merging** so `main` stays 100% synced with `origin/main` with zero trailing post-merge commits.

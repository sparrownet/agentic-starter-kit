# Global Agent Instructions & SDLC Guardrails

## 1. Mandatory Communication & Transparency Rule
1. **Always Explain Intent First:** Before calling any tool that modifies files, runs terminal commands, or triggers permission prompts, ALWAYS explain in clear natural language what you intend to do, why you are doing it, and what files will be modified.

---

## 2. Mandatory Dependency & Library Rules
1. **Do NOT Install External Libraries Autonomously:** Never run `npm install`, `pip install`, `yarn add`, `cargo add`, or system package manager installation commands for new packages without asking the user for explicit permission first.
2. **Permission Request Format:** If a library is needed, present a clear description explaining:
   - Why the library is required.
   - What alternatives exist.
   - What the trade-offs are.
3. **Native First Policy:** Always prefer creating custom native zero-dependency solutions in-house whenever technically feasible and the trade-off is reasonable.

---

## 3. Mandatory Session Initialization & Initiative Workflow Rule
1. **Rule Discovery First:** At the beginning of EVERY new session or user task, ALWAYS inspect `.agents/rules/` first (`git_branch_pr_workflow.md`, `initiative_tracking.md`, `subagent_delegation.md`, `db_environment_isolation.md`).
2. **Initiative & Branching Protocol Enforcement:** Before implementing any feature or task:
   - Create/register the initiative in `docs/INITIATIVES.md`.
   - Create BOTH `docs/INITIATIVE-XX-NAME/PRD.md` (Product Requirements, Non-Goals, Locked API Contracts & Security Controls) AND `docs/INITIATIVE-XX-NAME/EXECUTION_PLAN.md` (Step-by-step Technical Plan, Rollback Playbook & Real-time Task Checklist) directly in the initiative folder before writing code.
   - Any implementation plan generated during planning phases MUST be saved directly to `docs/INITIATIVE-XX-NAME/EXECUTION_PLAN.md`.
   - For high-risk initiatives (authentication, multi-tenancy, schema migrations, external webhooks, or AI/external integrations), run read-only **Security Auditor** and **Adversarial Architect** reviews before starting implementation.
   - Create and switch to a dedicated Git branch (e.g., `feature/initiative-xx-name`).
   - Use specialized subagents where applicable (following Parallel Subagent Workspace Discipline).
   - Make small atomic conventional commits with co-located unit tests.
   - Run full test suites, static builds, and a **Pre-PR Security Diff Audit** before opening Pull Requests.
   - Request explicit user approval before merging into `main`. Once approved, update `docs/INITIATIVES.md`, `PRD.md`, and `EXECUTION_PLAN.md` to `Done` on the feature branch before merging so `main` stays 100% synced.

---

## 4. Mandatory Secret & Sensitive Data Guardrail
1. **Zero Secret Leakage:** NEVER read, output, log, or commit secrets, private tokens, API keys, credentials, or `.env` files into markdown documentation (`PRD.md`, `EXECUTION_PLAN.md`), conversation text, terminal commands, or Git commit messages.
2. **Sanitized Output Policy:** If debugging or displaying configuration files, always mask, redact, or replace private values with placeholders (e.g., `sk-proj-***` or `YOUR_API_KEY_HERE`).
3. **Restricted Credential Actions:** Never run exfiltration commands, curl commands sending host environment variables to external endpoints, or scripts that dump memory/environment secrets.

---

## 5. Autonomous Execution & Empirical Verification Rule
1. **Batch Decisions Up Front:** During Phase 0 (definition & planning), gather all clarifying product, architecture, and security decisions in a single structured batch. Once the user approves the PRD and Execution Plan, execute implementation, automated testing, builds, and read-only diff audits autonomously without unnecessary interruptions—pausing ONLY at hard approval gates (new external dependencies, Production DB migrations, or PR merges into `main`).
2. **Empirical Verification First:** Always inspect actual source code, live configuration, or read-only API metadata before diagnosing root causes or proposing fixes. Never assume a bug, model name, or runtime constraint without verifying against ground truth first.

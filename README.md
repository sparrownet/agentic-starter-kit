<div align="center">

<img width="2043" height="770" alt="Agentic SDLC Pipeline Hub" src="https://github.com/user-attachments/assets/b31b3f6b-9b5d-4215-8ea2-c447c2207b4e" />

**Enterprise-grade SDLC operating system, guardrail framework, and initiative orchestration for AI pair-programming with Google Antigravity & Anthropic Claude Code.**

[![Google Antigravity Ready](https://img.shields.io/badge/Google%20Antigravity-Ready-4285F4?style=for-the-badge&logo=google&logoColor=white)](https://antigravity.google)
[![Claude Code Compatible](https://img.shields.io/badge/Claude%20Code-Compatible-D97706?style=for-the-badge&logo=anthropic&logoColor=white)](https://docs.anthropic.com/en/docs/agents-and-tools/claude-code)
[![Agentic SDLC Protocol](https://img.shields.io/badge/Agentic%20SDLC-Protocol%20v2.0-6366F1?style=for-the-badge&logo=codewars&logoColor=white)](#-the-agentic-sdlc-lifecycle)
[![Zero Dependency Drift](https://img.shields.io/badge/Zero--Drift-Strict%20Guardrails-EC4899?style=for-the-badge)](#-core-guardrails-enforced)
[![Security Hardened](https://img.shields.io/badge/Security-Two--Stage%20Audits-059669?style=for-the-badge&logo=shieldsdotio&logoColor=white)](#-security--governance)
[![Git Workflow](https://img.shields.io/badge/Git%20Workflow-Initiative%20Branches-8B5CF6?style=for-the-badge&logo=git&logoColor=white)](#-core-guardrails-enforced)
[![License: MIT](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)](LICENSE)

<br />

[Features](#-key-features) •
[SDLC Lifecycle](#-the-agentic-sdlc-lifecycle) •
[Repository Structure](#-repository-structure) •
[Quickstart](#-quickstart--installation) •
[Enforced Guardrails](#-core-guardrails-enforced) •
[Security & Governance](#-security--governance) •
[Subagents](#-subagent-orchestration-matrix)

</div>

---

## 💡 Why Agentic SDLC Starter Kit?

Standard AI coding assistants often produce uncontrolled scope creep, monolithic untracked commits, unauthorized dependency installations, insecure shortcuts, and broken production cutovers.

The **Agentic SDLC Starter Kit** provides a battle-tested operational framework that turns AI coding agents into disciplined engineering team members. It establishes transparent communication protocols, mandatory initiative tracking, two-stage security & adversarial architecture audits, isolated 3-tier databases, parallel subagent contracts, and zero-downtime rollout playbooks.

---

## ✨ Key Features

- 🛡️ **Mandatory Transparency First:** The agent must explain its intent, rationale, and target files before executing terminal commands or modifying code.
- 🔒 **Two-Stage Security Audits & Zero Secret Leakage:** Read-only Security Auditor runs both Pre-PRD (threat model) and Pre-PR (diff scan), paired with strict anti-leakage rules and hardened backup `.gitignore` defaults.
- 🗄️ **3-Tier DB Isolation & Zero-Downtime Rollouts:** Strict separation across Prod (`DATABASE_URL`), Dev (`DATABASE_URL_DEV`), and Test (`DATABASE_URL_TEST`), mandatory checksummed Backup-First snapshots, and `Expand → Deploy → Contract` migrations with explicit user approval.
- 📦 **Zero-Drift Dependency Policy:** No `npm install`, `pip install`, or system packages are installed autonomously. All external additions require explicit trade-off justification and user approval.
- 📋 **Dual-Blueprint Planning (PRD + Execution Plan):** Every initiative is tracked in `docs/INITIATIVES.md` with Non-Goals, Locked Backend ↔ Frontend API Contracts, Environment Matrices, and Rollback Playbooks.
- 🌿 **Disciplined Git Initiative Branching:** Work stays on dedicated `feature/initiative-xx-...` branches with atomic Conventional Commits, co-located tests, and pre-merge `Done` status sync.
- 🤖 **Parallel Subagent Orchestration:** Specialized roles (Backend, Frontend, Security Auditor, Adversarial Architect, Chief Tech Lead, Product/Domain Specialists, QA) with disjoint file ownership and locked API contracts.
- ⚡ **Autonomous Execution Mode:** Decisions are batched up front in Phase 0 so approved work runs end-to-end without unnecessary interruptions—pausing only at hard approval gates.

---

## 🔄 The Agentic SDLC Lifecycle

```mermaid
flowchart TD
    A[💡 User Request / Feature Goal] --> B[🔍 Rule Discovery & Empirical Intake<br/><i>.agents/rules/ + Live Code Check</i>]
    B --> C[📝 Register Initiative & Draft Docs<br/><i>PRD.md + EXECUTION_PLAN.md</i>]
    C --> D[🛡️ Pre-Flight Reviews & Contract Lock<br/><i>Security Auditor + Architect + Tech Lead</i>]
    D --> E[🌿 Branch & Backup-First Gate<br/><i>feature/initiative-xx + Read-Only Backup</i>]
    E --> F[🤖 Parallel Subagent Execution<br/><i>Disjoint Trees: Backend + Frontend</i>]
    F --> G[🧪 Tests, Build & Pre-PR Security Audit<br/><i>DATABASE_URL_TEST + Diff Scan</i>]
    G --> H[🚀 Atomic Commits & Open PR<br/><i>gh pr create</i>]
    H --> I{👤 User Rollout & Merge Approval}
    I -->|✅ Approved| J[🔀 Mark Done, Merge & Contract<br/><i>Zero-Downtime Cutover</i>]
    I -->|🔄 Feedback| F
```

---

## 📦 Repository Structure

```
.
├── .github/
│   └── CODEOWNERS                        # Protects agent instructions from PR tampering
├── AGENTS.md                             # Primary operating rules, autonomy & verification rules
├── CLAUDE.md                             # Claude Code entrypoint (zero-drift pointer to AGENTS.md)
├── .agents/
│   └── rules/
│       ├── db_environment_isolation.md   # 3-tier DB isolation, Backup-First & Expand/Contract rules
│       ├── git_branch_pr_workflow.md     # Mandatory Git branching & PR protocol
│       ├── initiative_tracking.md        # Single Source of Truth dashboard sync
│       └── subagent_delegation.md        # Specialist subagents, 2-stage audits & parallel rules
├── docs/
│   ├── INITIATIVES.md                    # Central initiative registry & status dashboard
│   └── templates/
│       ├── PRD_TEMPLATE.md               # PRD blueprint (Contracts, Non-Goals, Env Matrix, Security)
│       └── EXECUTION_PLAN_TEMPLATE.md    # Technical Execution Plan & Rollback Playbook blueprint
├── skills/
│   └── agentic-sdlc/
│       └── SKILL.md                      # Antigravity skill definition for SDLC automation
└── scripts/
    └── init-project.sh                   # Non-destructive 1-command installer with backups
```

---

## 🚀 Quickstart & Installation

### Option 1: Apply to an Existing Project (Recommended)

Run the installer script pointing to your target workspace:

```bash
# If cloned locally:
/path/to/agentic-starter-kit/scripts/init-project.sh .

# Or inspect & run directly:
TMP_DIR="$(mktemp -d)"
git clone https://github.com/sparrownet/agentic-starter-kit.git "$TMP_DIR"
"$TMP_DIR/scripts/init-project.sh" .
rm -rf "$TMP_DIR"
```

> **Note:** The installer is **non-destructive**. If existing configuration files exist in your target directory, it automatically creates timestamped `.bak` backups before updating.

### Option 2: Create a New Repository from Template

Use the GitHub CLI to generate a brand new repository using this template:

```bash
gh repo create my-awesome-project --template sparrownet/agentic-starter-kit --private --clone
```

### Option 3: Antigravity Custom Skill Registration

This repository includes a native Antigravity skill in `skills/agentic-sdlc/SKILL.md`. To use it across all projects, symlink or copy it to your Antigravity skills directory:

```bash
mkdir -p ~/.gemini/antigravity-cli/skills
cp -r skills/agentic-sdlc ~/.gemini/antigravity-cli/skills/
```

---

## 🛡️ Core Guardrails Enforced

| Rule | File | Enforcement & Guarantee |
| :--- | :--- | :--- |
| **Transparency & Autonomy** | [`AGENTS.md`](./AGENTS.md) | Explain intent before tools; verify empirically first; batch Phase 0 decisions so approved work runs end-to-end. |
| **Secret & Data Safety** | [`AGENTS.md`](./AGENTS.md) | Zero secret leakage. Credentials, `.env` values, and backup dumps must NEVER be committed, logged, or recorded in docs. |
| **No Rogue Installs** | [`AGENTS.md`](./AGENTS.md) | Native-first policy. External dependencies (`npm`, `pip`, etc.) require trade-off justification & user sign-off. |
| **DB Isolation & Safe Rollouts** | [`.agents/rules/db_environment_isolation.md`](./.agents/rules/db_environment_isolation.md) | Strict Prod/Dev/Test DB isolation, Backup-First snapshots, `Expand → Deploy → Contract` cutover, explicit Prod approval. |
| **Initiative Tracking** | [`.agents/rules/initiative_tracking.md`](./.agents/rules/initiative_tracking.md) | Live sync with `docs/INITIATIVES.md` + dual `PRD.md` & `EXECUTION_PLAN.md` creation before code is written. |
| **Branch & PR Protocol** | [`.agents/rules/git_branch_pr_workflow.md`](./.agents/rules/git_branch_pr_workflow.md) | Long-lived `feature/initiative-xx-...` branches, atomic Conventional Commits, co-located tests, explicit merge approval. |
| **Subagent Orchestration** | [`.agents/rules/subagent_delegation.md`](./.agents/rules/subagent_delegation.md) | Two-stage Security Audits, Adversarial Architect & Tech Lead gates, disjoint-tree parallel execution. |

---

## 🔒 Security & Governance

This starter kit incorporates defense-in-depth measures for AI agent interactions:

1. **Two-Stage Security Audits:** Read-only `security_auditor` runs both Pre-PRD (architecture & threat model) and Pre-PR (actual code diff) before shipping high-risk changes.
2. **Anti-Leakage & Backup Hygiene:** Directives in [`AGENTS.md`](./AGENTS.md) and `.gitignore` prevent credential exfiltration and ensure database backups (`backups/`, `*.sql`, `*.dump`, `*.csv`, `*backup*.json`) never enter Git.
3. **Rule Integrity Protection:** The included [`.github/CODEOWNERS`](./.github/CODEOWNERS) protects `.agents/`, `AGENTS.md`, `CLAUDE.md`, `skills/`, `scripts/`, and `.github/` from unreviewed PR tampering (replace `@sparrownet` with your own handle/team and enable Branch Protection / Rulesets requiring Code Owner reviews on `main`).
4. **Safe, Non-Destructive Installer:** `scripts/init-project.sh` uses strict error handling (`set -euo pipefail`), refuses to overwrite symlinks, and creates collision-safe timestamped backups of modified files.
5. **Supply-Chain Guard:** Autonomous package installations are blocked by default, protecting development environments against dependency confusion and typo-squatted malicious packages.

---

## 📊 Initiative Status Dashboard Reference

Initiatives tracked in `docs/INITIATIVES.md` transition through the following standard lifecycle states:

| Badge | Status | Description |
| :---: | :--- | :--- |
| 📝 | **`In Definition`** | Requirements gathering, PRD drafting, and pre-flight security/architecture review. |
| 🛠️ | **`Ready for R&D`** | PRD & Execution Plan approved, API contracts locked, ready for implementation. |
| 🚧 | **`In Progress`** | Actively being developed on dedicated initiative branch with atomic commits. |
| 🔍 | **`In Review`** | PR opened, tests & Pre-PR Security Diff Audit passing 100%, awaiting user approval. |
| ✅ | **`Done`** | Status synced, merged into `main`, verified live. |
| ⏸️ | **`On Hold`** | Temporarily paused pending external dependencies or scope adjustment. |

---

## 🤖 Subagent Orchestration Matrix

When executing complex initiatives, work is divided across specialized subagents to keep context clean, catch flaws early, and maximize safe parallelism:

| Subagent Role | Mode | Key Responsibilities |
| :--- | :---: | :--- |
| **Security Auditor** | Read-Only | Stage A Pre-PRD threat model & Stage B Pre-PR diff audit (auth, IDOR, SSRF, XSS, secrets, prompt injection). |
| **Adversarial Architect Reviewer** | Read-Only | Cross-check PRD/Plan against live codebase for cutover races, CSP/framework traps, and breaking schema changes. |
| **Chief Tech Lead** | Read-Only | Lock exact Backend ↔ Frontend API contracts, test impact, and rollback playbooks before coding. |
| **Product / Domain Specialist** | Read-Only | Evaluate UX ergonomics, latency-vs-accuracy trade-offs, non-goals, and measurable KPIs. |
| **Backend & Data Engineer** | Write | Server routes, DB schemas, 2-phase migrations, auth/security services, workers, and backend tests. |
| **Frontend & UI Engineer** | Write | UI components, state management, cache hygiene, static builds, and UI tests. |
| **QA & Test Specialist** | Write | Full regression suites, security test matrices, E2E verification, and build checks. |

---

## 📄 License

This project is licensed under the [MIT License](LICENSE). Feel free to adapt and use it across your teams and projects!

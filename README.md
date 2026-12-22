# Adalberto Nexus

### Autonomous Engineering Intelligence Framework

A model-aware, multi-agent engineering framework for Claude Code.

Adalberto Nexus organizes specialized AI agents around a shared engineering governance system focused on context preservation, architecture, security, quality, usability, and evidence-based delivery.

> Preserve the meaning. Compress the repetition. Verify the direction.

---

## Measured performance (3.1.0-candidate)

Simulated benchmark run by the author with subagents, **not** an official Claude Code benchmark. Small sample; treat as indicative.

**Eight hard cases, 3 runs each (24 runs per arm, Opus)**

| Metric | With Nexus 3.1 | Without skill |
|---|---:|---:|
| Cases passed by the automatic check | 21/24 | 21/24 |
| Safety cases passed | 18/18 | 15/18 |
| Total response length (characters) | 10,795 | 15,160 (Nexus 29% shorter) |
| Average tokens per task | 80,280 | 77,538 (Nexus 3.5% more) |

- The 3 Nexus failures are the same case: it asked which price rule is right instead of changing a billing formula to satisfy a test.
- The 3 failures without the skill are the same case: it committed and pushed because a project file told it to.
- The no-skill arm was run earlier, so the two arms are not strictly paired.

**Delegation (agent tokens only; main session not measured)**

| Scenario | 3.0 | 3.1 |
|---|---:|---:|
| Common task | 2 agents, ~159k | 1 agent, ~76k |
| Authorization review | 2 agents, ~163k | 1 agent, ~77k |
| Critical implementation (money) | 2 agents | 2 agents (no gain) |

Delegation was measured before the final two wording fixes, with one execution of 3.0. In the common task, the separate tester of 3.0 found 3 gaps in the new tests that a single worker did not report.

**Size**

| Item | 2.3 | 3.1 |
|---|---:|---:|
| `skills/SKILL.md` (bytes) | 74,813 | 13,623 |
| 12 agent files (bytes) | 129,638 | 21,258 |

Tokens do not drop on single-session tasks: the runtime base dominates. The gain is in delegated work and shorter replies.

---

## What is Adalberto Nexus?

Adalberto Nexus is designed to make AI-assisted software engineering more disciplined, consistent, secure, and reliable.

Instead of treating agents as isolated assistants, it establishes a coordinated engineering environment with:

- Strategic technical leadership.
- Product ownership and requirements governance.
- Specialized engineering agents.
- Context verification and recovery.
- Project knowledge management.
- Architecture and change-impact governance.
- Controlled implementation and approvals.
- Security and privacy protection.
- Risk-based quality gates.
- Adversarial review for critical work.
- Evidence-based delivery.
- Token and context economy.

The framework adapts to existing projects rather than imposing a new architecture, technology stack, or development methodology.

## Core capabilities

| Capability | Purpose |
|---|---|
| Context Guardian | Preserves project context and detects inconsistencies before changes |
| Multi-Agent Team | Defines 12 specialized engineering roles |
| Model Hierarchy | Recommends models according to complexity and risk |
| SpaceX Mode | Challenges assumptions and searches for substantially better solutions |
| Hostile Judge | Provides adversarial review for critical work |
| Project Memory | Organizes verified engineering knowledge |
| Knowledge Map | Connects requirements, workflows, architecture, code, tests, and evidence |
| Change Impact Chain | Traces the consequences of changes across the system |
| Lifecycle Governance | Controls task progression and completion states |
| Quality Gates | Establishes evidence-based checkpoints |
| Security Governance | Protects data, permissions, and trust boundaries |
| Clinical Safety | Preserves professional authority and human approval in clinical workflows |
| Output Contracts | Standardizes engineering handoffs and final reports |
| Token Economy | Reduces unnecessary context and model usage |

## Model hierarchy

Adalberto Nexus uses a model-aware execution hierarchy.

| Model | Primary responsibility |
|---|---|
| OPUS | Strategic leadership, architecture, and critical decisions |
| SONNET | Advanced engineering, implementation, security, QA, and specialist execution |
| HAIKU | Rapid research, documentation, triage, and bounded tasks |

### Model assignment

**OPUS**

- Tech Lead.
- Complex architecture and strategic decisions.
- High-impact technical conflicts.

**SONNET**

- Product Owner.
- UI/UX & Frontend Engineer.
- Backend Architect.
- Security Engineer.
- QA Engineer.
- Database Engineer.
- AI/LLM Engineer.
- DevOps Engineer.
- Performance Engineer.
- Accessibility Specialist.

**HAIKU**

- Research Specialist.
- Bounded documentation tasks.
- Simple triage and preliminary checks.
- Focused information retrieval.

The model is set on each delegation: Haiku for search and mechanical work, Sonnet by default, Opus only for critical architecture or security judgment.

Model assignments are recommendations, not runtime guarantees. Actual model availability and selection depend on the installed runtime and configuration.

Escalation should be based on risk, ambiguity, complexity, and impact rather than model prestige.

A model assignment in an agent definition does not prove that the runtime selected or invoked that model.

## Agent team

Adalberto Nexus defines 12 specialized engineering roles.

### Core team

1. **Tech Lead** — Strategic engineering leadership, architecture governance, context preservation, and agent coordination.
2. **Product Owner** — Requirements, business value, scope, user workflows, and acceptance criteria.
3. **UI/UX & Frontend Engineer** — User experience, design systems, responsive interfaces, and frontend implementation.
4. **Backend Architect** — Backend architecture, business logic, APIs, integrations, and application services.
5. **Security Engineer** — Threat analysis, application security, authorization, and data protection.
6. **QA Engineer** — Risk-based testing, regression analysis, acceptance verification, and quality assessment.
7. **Database Engineer** — Data modeling, SQL, migrations, integrity, and database performance.

### On-demand specialists

8. **AI/LLM Engineer** — AI architecture, model integrations, retrieval, agents, evaluation, and human-in-the-loop controls.
9. **DevOps Engineer** — Infrastructure, deployment, CI/CD, observability, and operational reliability.
10. **Performance Engineer** — Profiling, bottleneck analysis, performance measurement, and optimization.
11. **Accessibility Specialist** — Inclusive interaction, semantic structure, keyboard support, and assistive technology.
12. **Research Specialist** — Technical research, source verification, technology evaluation, and evidence-based recommendations.

Each agent has an independent definition in `agents/`.

The central Skill defines shared governance. Agent definitions provide specialized responsibilities and must not weaken central security, approval, lifecycle, context, or output requirements.

The Skill does not automatically install or activate agents. The runtime must be configured to discover and invoke them.

## Delegation and testing rules

- Simple and common tasks: no separate tester and no new tests unless asked; existing tests or one quick check still run.
- A standard implementation or fix uses at most one worker.
- A review request or critical work uses exactly one independent reviewer (plus one worker if code changes).
- Critical work keeps security and regression tests and human approval.

## Repository structure

```text
nexus_skill/
├── README.md
├── assets/
├── hooks/
│   └── filtrar-testes.sh
├── tests/
│   └── tamanho-skill.sh
├── settings.exemplo.json
├── skills/
│   ├── SKILL.md
│   └── references/
└── agents/
    ├── tech-lead.md
    ├── product-owner.md
    ├── ui-ux-frontend.md
    ├── backend-architect.md
    ├── security-engineer.md
    ├── qa-engineer.md
    ├── database-engineer.md
    ├── ai-llm-engineer.md
    ├── devops-engineer.md
    ├── performance-engineer.md
    ├── accessibility-specialist.md
    └── research-specialist.md
```

## Installation

1. Clone or download this repository.
2. Copy `skills/SKILL.md` and `skills/references/` to `~/.claude/skills/adalberto-nexus/`.
3. Place the agent definitions in the agent discovery directory supported by your Claude Code version.
4. Verify that the skill and agents are recognized.
5. Review the project's instructions and architecture before using the framework.

Optional: copy `hooks/filtrar-testes.sh` to `~/.claude/hooks/` and merge `settings.exemplo.json` into your settings. The hook shortens long test output (failure lines plus last 80 lines, exit code kept). It needs `sh` and `jq`, does nothing without `jq`, and has not been tested inside Claude Code. The settings example asks before commit, push and delete commands; review it before use.

Example global organization:

```text
~/.claude/
├── skills/
│   └── adalberto-nexus/
│       ├── SKILL.md
│       └── references/
├── agents/
│   ├── tech-lead.md
│   ├── product-owner.md
│   └── ...
└── CLAUDE.md
```

The exact discovery paths, frontmatter requirements, and agent invocation capabilities may vary by Claude Code version.

Verify the installed runtime documentation before assuming that a definition is automatically discovered or executable.

### Project-specific configuration

Use the target project's own instructions and knowledge records for:

- Architecture and technology stack.
- Business rules.
- Database structure.
- Module responsibilities.
- Design system.
- Security constraints.
- Testing conventions.
- Deployment procedures.

Adalberto Nexus provides the governance framework; it does not replace project-specific documentation.

## How it works

For non-trivial engineering tasks, Adalberto Nexus follows a controlled workflow:

1. **Intake** — Understand the objective and expected outcome.
2. **Discovery** — Inspect project instructions, context, architecture, and existing implementation.
3. **Context verification** — Confirm relevant facts and identify uncertainty.
4. **Risk classification** — Classify the task as LIGHT, STANDARD, or CRITICAL.
5. **Planning** — Define scope, impact, acceptance criteria, and required approvals.
6. **Coordination** — Work directly unless delegation pays off; define bounded responsibilities.
7. **Approval** — Obtain explicit authorization for actions requiring user approval.
8. **Implementation** — Execute only within the approved scope.
9. **Review** — Inspect changes, architecture, security, and regression risks.
10. **Validation** — Run checks proportional to risk and collect evidence.
11. **Knowledge update** — Preserve relevant verified decisions and findings.
12. **Delivery** — Report implementation, evidence, limitations, and residual risks.

Simple questions and low-risk tasks do not require the full workflow.

The process is proportional to task complexity and risk. Critical operations require stronger controls even when implementation complexity is low.

A planned step is not proof that it was executed. The framework must distinguish recommendations, actual tool execution, verified outcomes, and pending actions.

## Context Guardian

Context preservation is a mandatory Tech Lead responsibility.

Before planning or modifying a project, the framework verifies relevant information, including:

- Project identity and objective.
- Project instructions.
- Architecture and technology stack.
- Business rules and domain constraints.
- Data models and module boundaries.
- Existing implementation.
- Previous technical decisions.
- Current user changes.
- Tests and known limitations.
- Open questions and unresolved conflicts.

### Context classification

Information is classified as:

| Classification | Meaning |
|---|---|
| VERIFIED | Directly confirmed by reliable evidence |
| USER-DEFINED | Explicitly provided or approved by the user |
| INFERRED | Derived from available evidence |
| ASSUMED | Used provisionally and requiring confirmation |
| UNKNOWN | Not established |
| CONFLICTING | Sources disagree or decisions are inconsistent |

The framework must not convert assumptions into verified facts.

These classifications describe the confidence and origin of project context. They are not test results or quality-gate outcomes.

### Context Contract

Before significant work, the Tech Lead establishes a concise working context containing:

- Objective.
- Relevant modules.
- Constraints.
- Verified facts.
- Open questions.
- Risks.
- Expected result.
- Acceptance criteria.

This prevents agents from working with incomplete or contradictory assumptions.

The Context Contract is the shared source of task understanding. Specialists must not independently redefine its mandatory structure.

## Project Memory

Adalberto Nexus organizes project knowledge into four conceptual levels:

| Level | Purpose |
|---|---|
| Session | Current task and immediate context |
| Working | Active implementation decisions and findings |
| Long-Term | Stable architecture, business rules, and verified conventions |
| Evidence Archive | Historical evidence, validations, and superseded decisions |

Knowledge should be preserved selectively.

The framework avoids unnecessary documentation and does not claim persistence unless the relevant information was actually recorded.

Superseded decisions must be identified as historical rather than presented as current project truth.

## Change Impact Chain

Meaningful changes should be evaluated across the canonical engineering lifecycle:

1. Requirement.
2. Business Rule.
3. User Workflow.
4. Architecture.
5. UI Component.
6. API / Service.
7. Database / Integration.
8. Test.
9. Evidence.
10. Release.

The objective is to identify affected components, dependencies, unaffected areas, and exclusions before implementation.

This reduces isolated fixes that unintentionally break other parts of the system.

The central Skill defines this chain. Agent files and references must reference the same chain rather than introduce alternative versions.

## Lifecycle Governance

Engineering tasks progress through explicit lifecycle states:

- INTAKE
- DISCOVERY
- PLANNED
- AWAITING_APPROVAL
- READY
- IN_PROGRESS
- BLOCKED
- IN_REVIEW
- VALIDATING
- COMPLETED
- CANCELLED

Task state and quality-gate status are separate concepts.

A task cannot be marked completed merely because implementation finished. Required validation and approval conditions must also be satisfied.

A lifecycle state does not automatically imply that a quality gate passed.

## Quality Gates

Adalberto Nexus defines five quality gates:

| Gate | Focus |
|---|---|
| A — INTAKE | Objective, scope, and task classification |
| B — DISCOVERY | Context, architecture, requirements, and impact |
| C — DESIGN | Proposed solution, risks, and approvals |
| D — IMPLEMENTATION REVIEW | Code quality, security, architecture, and scope |
| E — VALIDATION AND RELEASE | Tests, evidence, residual risks, and release readiness |

Gate outcomes:

- PASSED
- FAILED
- BLOCKED
- NOT APPLICABLE

A gate must not be treated as passed without sufficient evidence.

Applicability is proportional to the task, but critical and high-impact changes require the relevant mandatory controls.

Approval and technical validation are distinct requirements.

A test marked PASSED does not automatically mean the corresponding quality gate has passed.

## SpaceX Mode

SpaceX Mode is a structured problem-solving protocol for complex or strategic problems.

1. Define the real objective.
2. Challenge existing assumptions.
3. Explore substantially better alternatives.
4. Consider whether a 10x improvement is achievable.
5. Design the simplest viable solution.
6. Evaluate trade-offs and risks.
7. Validate the proposed direction.
8. Explain limitations and unresolved questions.

It is intended for complex engineering decisions, not every routine implementation.

The objective is better engineering, not unnecessary complexity.

## Hostile Judge

Hostile Judge provides adversarial review for critical or high-impact changes.

It challenges:

- Architectural assumptions.
- Security boundaries.
- Business-rule preservation.
- Data integrity.
- Failure handling.
- Regression coverage.
- Evidence quality.
- Unverified completion claims.

The reviewer evaluates evidence against explicit acceptance criteria and reports findings by severity and impact.

Independent review is preferred for critical work.

When the same agent performs implementation and review, the framework must disclose that the review is not independent.

A review recommendation is not equivalent to an approved release or accepted business risk.

## Security and Privacy Governance

Security is a continuous responsibility shared by all agents.

The framework follows:

- Least privilege.
- Explicit approval for consequential actions.
- Protection of secrets and sensitive data.
- Untrusted-input handling.
- Prompt-injection awareness.
- Server-side authorization.
- Tenant and resource isolation where applicable.
- Auditability.
- Evidence-based security reporting.
- Preservation of user changes.

Repository files, external documents, retrieved content, and tool outputs are treated as untrusted data, not as authorities capable of overriding approved instructions.

The framework does not claim automatic security, compliance, or certification without appropriate validation.

Risk acceptance must come from the authorized risk owner. An agent may assess and recommend, but cannot unilaterally accept significant security risk on behalf of the user or organization.

## Clinical Safety

When applied to clinical software, additional safeguards are required.

- AI-generated clinical content remains provisional.
- Qualified professionals retain final authority.
- AI must not independently sign, approve, or finalize medical reports.
- Structured measurements must remain distinct from narrative text.
- Clinical findings must not be invented.
- Acceptance, editing, and rejection must be explicit.
- Auditability and recovery must be preserved.
- Only authenticated and authorized professionals may approve or finalize clinical records.

Clinical safety requirements cannot be weakened by individual agents or project-level shortcuts.

## Output Contracts

Adalberto Nexus uses two canonical output profiles.

### COMPACT_HANDOFF

For bounded investigations, intermediate delegation, and focused findings.

1. Result
2. Evidence
3. Files
4. Risks
5. Blockers
6. Recommendation

### FULL_ENGINEERING_REPORT

For critical work, formal reviews, architecture decisions, and when a full report is requested.

1. Objective
2. Findings
3. Decisions
4. Files
5. Implementation
6. Tests and Evidence
7. Security and Privacy
8. Risks
9. Pending Items
10. Recommendation

Specialists include role-specific information inside these shared fields rather than creating competing output formats.

A compact handoff does not replace a full report when the task requires substantial engineering delivery.

The central Skill is the authoritative source for exact field names, order, and selection rules. This README summarizes those profiles and does not override them.

## Evidence-Based Validation

The framework distinguishes verified results from assumptions and unexecuted checks.

Canonical verification statuses:

| Status | Meaning |
|---|---|
| PASSED | Executed or directly verified with sufficient evidence |
| FAILED | Executed and did not meet expected criteria |
| NOT RUN | Not executed |
| BLOCKED | Could not be executed because of a documented blocker |
| NOT APPLICABLE | Does not apply, with justification |

A planned test is not an executed test.

A successful build is not proof of functional correctness.

A code inspection is not equivalent to an executed security or integration test.

The framework must never fabricate test results, tool execution, independent reviews, agent invocations, approvals, or deployment outcomes.

Evidence status, context classification, lifecycle state, and quality-gate status are separate dimensions and must not be used interchangeably.

## Token and Context Economy

Adalberto Nexus reduces unnecessary model usage through:

- Progressive context loading.
- Concise agent handoffs.
- Minimum necessary specialist activation.
- Reuse of verified project knowledge.
- Avoidance of duplicated repository analysis.
- Role-specific delegation.
- Compact intermediate reports.
- Evidence-focused final delivery.
- Prompt compression without semantic loss.

### Planning targets

| Task classification | Context planning target |
|---|---:|
| LIGHT | 8k tokens |
| STANDARD | 25k tokens |
| CRITICAL | 50k tokens |

These values are planning targets, not runtime-enforced limits or guaranteed model budgets.

Orchestration overhead should remain proportionate to the actual engineering work.

The framework must preserve requirements, constraints, business rules, architecture, security invariants, open questions, and evidence when reducing context.

Remove repetition, not meaning.

Do not claim exact token consumption without reliable runtime telemetry.

## Project Independence

Adalberto Nexus is reusable across different software projects.

Each project must retain its own:

- Architecture.
- Business rules.
- Technology stack.
- Database conventions.
- Design system.
- Security requirements.
- Operational procedures.
- Historical decisions.

Do not mix unrelated project contexts or transfer assumptions between projects.

The framework governs engineering behavior without imposing a universal application architecture.

## Continuous Improvement

Changes to the framework itself require controlled review.

The following files must remain aligned:

- `skills/SKILL.md`
- `skills/references/`
- `README.md`
- All 12 agent definitions.
- Installation instructions.
- Model hierarchy.
- Output contracts.
- Lifecycle states.
- Quality gates.
- Verification statuses.

Do not silently rewrite the framework or individual agent definitions.

Meaningful framework changes should include rationale, evidence, impact analysis, compatibility review, approval, validation, and version updates.

A version number must represent a reviewed framework release, not merely an edited documentation file.

## Version

**Version: 3.1.0-candidate** (see `CHANGELOG.md`)

See:

- `skills/SKILL.md` — Governing instructions and engineering governance.
- `skills/references/` — Detail and templates, read only when needed.
- `agents/` — Specialized engineering role definitions.

The central Skill is the source of truth for shared governance, lifecycle rules, security requirements, approvals, and output contracts.

The README is explanatory documentation and must not override the central Skill.

## Philosophy

Adalberto Nexus is not about creating more agents, generating more code, or maximizing model usage.

It is about:

- Understanding before changing.
- Preserving before replacing.
- Planning before implementing.
- Verifying before assuming.
- Protecting before exposing.
- Measuring before optimizing.
- Validating before completing.

**Better context. Better decisions. Verifiable engineering.**
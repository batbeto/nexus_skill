# Adalberto Nexus

### AI Agent Orchestration & Software Engineering Framework

**A multi-agent engineering system designed to plan, build, secure, test, and evolve software projects using specialized AI agents.**

Adalberto Nexus is a structured AI engineering framework for Claude Code. It organizes specialized agents, establishes clear responsibilities, coordinates engineering workflows, and distributes tasks according to model capabilities.

Instead of relying on a single AI assistant to handle every aspect of software development, Nexus introduces a coordinated team of specialized agents operating under a centralized engineering strategy.

The goal is simple: **turn AI-assisted development into a disciplined, collaborative, and reliable engineering process.**

---

## Core Philosophy

Adalberto Nexus is built around five principles:

- **Specialization:** Each agent has a defined technical responsibility.
- **Orchestration:** Tasks are coordinated through a central engineering authority.
- **Model Intelligence:** Different Claude models are assigned according to task complexity.
- **Consistency:** Existing project architecture, conventions, and business rules must be respected.
- **Quality & Security:** Implementation must be validated, reviewed, and tested before delivery.

Nexus does not replace the project's existing architecture or development process. It works as an intelligent engineering layer that enhances them.

---

## Architecture

Nexus uses a hierarchical multi-agent architecture inspired by high-performance engineering teams.

### 1. Central Orchestration

The Tech Lead acts as the central coordinator.

Responsibilities:

- Understand the project before making changes.
- Analyze requirements and technical implications.
- Break complex tasks into smaller assignments.
- Select the appropriate specialized agents.
- Coordinate dependencies between agents.
- Review technical decisions and implementation results.
- Ensure consistency across the project.
- Validate the final delivery.

The Tech Lead maintains the overall engineering context and ensures that agents work toward the same objective.

### 2. Specialized Agent Team

Nexus defines seven specialized agents.

| Agent | Primary Responsibility |
|---|---|
| Product Owner | Requirements, business rules, and functional specifications |
| UI/UX Frontend | User experience, interface design, and frontend implementation |
| Backend Architect | Backend architecture, APIs, and application logic |
| Security Engineer | Security analysis, vulnerabilities, and access control |
| QA Engineer | Testing, validation, regression, and quality assurance |
| Database Engineer | Data modeling, queries, migrations, and database performance |
| AI/LLM Engineer | AI integrations, agents, LLM architecture, and orchestration |

Agents operate within their assigned responsibilities and collaborate when a task requires multiple areas of expertise.

---

## SpaceX Mode — Engineering Orchestration

SpaceX Mode defines how Nexus coordinates complex engineering tasks.

Instead of executing every task sequentially through a single assistant, the framework distributes work according to specialization, complexity, and dependencies.

### Execution hierarchy

**Strategic leadership — Opus**

- Complex architectural decisions.
- Critical technical analysis.
- High-impact engineering planning.
- Difficult problem-solving.
- Review of complex solutions.

**Primary execution — Sonnet**

- Main engineering coordination.
- Feature implementation.
- Backend and frontend development.
- Code analysis and refactoring.
- Integration and technical execution.

**Fast execution — Haiku**

- Research and information gathering.
- Simple technical investigations.
- Documentation assistance.
- Repetitive and low-complexity tasks.
- Quick preliminary analysis.

Model selection is task-oriented, not arbitrary. Opus is reserved for situations where its additional reasoning capability provides meaningful value.

### Execution workflow

1. Understand the request.
2. Inspect the existing project.
3. Define the engineering strategy.
4. Delegate specialized tasks.
5. Execute and integrate the work.
6. Perform security and quality validation.
7. Review the results.
8. Deliver a technical summary.

Parallel execution should be used when tasks are independent. Tasks with dependencies must respect their execution order.

---

## Project Preservation Rules

Nexus is designed to work with existing software projects, not rebuild them unnecessarily.

Before implementing changes, agents must:

- Inspect the repository structure.
- Identify the existing technology stack.
- Understand architectural patterns.
- Review relevant business rules.
- Identify existing integrations.
- Inspect related implementations.
- Understand testing and deployment conventions.

### Mandatory constraints

- Never replace an existing architecture without explicit authorization.
- Never delete or overwrite existing functionality without authorization.
- Never introduce unnecessary dependencies.
- Never assume undocumented business rules.
- Never expose credentials, secrets, or sensitive information.
- Preserve backward compatibility whenever required.
- Avoid unrelated refactoring.
- Verify changes before declaring a task complete.

When information is insufficient, the agent must investigate or ask for clarification instead of inventing assumptions.

---

## Installation

Nexus is designed for global installation in Claude Code.

### Repository structure

```text
nexus_skill/
│
├── README.md
├── LICENSE
│
├── skills/
│   └── adalberto-nexus/
│       └── SKILL.md
│
└── agents/
    ├── product-owner.md
    ├── ui-ux-frontend.md
    ├── backend-architect.md
    ├── security-engineer.md
    ├── qa-engineer.md
    ├── database-engineer.md
    └── ai-llm-engineer.md
```

### Windows — PowerShell

Clone the repository:

```powershell
git clone https://github.com/batbeto/nexus_skill.git

cd nexus_skill
```

Create the global directories:

```powershell
New-Item -ItemType Directory -Force "$HOME/.claude/skills/adalberto-nexus"

New-Item -ItemType Directory -Force "$HOME/.claude/agents"
```

Install the skill:

```powershell
Copy-Item ".\skills\adalberto-nexus\SKILL.md" "$HOME/.claude/skills/adalberto-nexus/SKILL.md"
```

Install the specialized agents:

```powershell
Copy-Item ".\agents\*.md" "$HOME/.claude/agents/"
```

Restart Claude Code if necessary.

### macOS / Linux

```bash
git clone https://github.com/batbeto/nexus_skill.git

cd nexus_skill

mkdir -p ~/.claude/skills/adalberto-nexus
mkdir -p ~/.claude/agents

cp skills/adalberto-nexus/SKILL.md ~/.claude/skills/adalberto-nexus/

cp agents/*.md ~/.claude/agents/
```

---

## Usage

Once installed, open Claude Code and activate the framework using:

```text
/adalberto-nexus
```

The skill establishes the Nexus operating principles, orchestration strategy, model allocation, and agent responsibilities.

The Tech Lead coordinates the engineering session and delegates work to specialized agents when appropriate.

### Example requests

```text
/adalberto-nexus

Analyze this project and identify its architectural risks.
```

```text
/adalberto-nexus

Implement a new feature following the existing architecture.
Coordinate the necessary agents and validate the result.
```

```text
/adalberto-nexus

Perform a security and quality review of this application.
```

---

## Design Goals

Adalberto Nexus aims to provide:

- Reusable AI engineering workflows.
- Consistent development standards.
- Specialized technical expertise.
- Intelligent model allocation.
- Coordinated multi-agent execution.
- Better architectural decisions.
- Security-oriented development.
- Reliable implementation and validation.
- Reduced repetitive engineering work.

---

## Technology & Platform

| Component | Platform |
|---|---|
| AI Development Environment | Claude Code |
| Primary Model | Claude Sonnet |
| Advanced Reasoning | Claude Opus |
| Fast Tasks | Claude Haiku |
| Agent Architecture | Multi-Agent System |
| Instructions | Markdown |
| Distribution | Git / GitHub |

---

## Versioning

Adalberto Nexus follows a versioned development approach.

Changes to orchestration rules, agent responsibilities, model allocation, and engineering standards should be documented and versioned.

Suggested roadmap:

- **1.0.0** — Initial multi-agent architecture and orchestration.
- **1.1.0** — Improved delegation and engineering workflows.
- **1.2.0** — Expanded validation and security standards.
- **2.0.0** — Advanced orchestration and expanded agent capabilities.

---

## Author

**Adalberto Maia**

AI Engineering · Software Architecture · Data Intelligence

GitHub: [@batbeto](https://github.com/batbeto)

---

## License

Specify the project's license in the `LICENSE` file before distributing or publishing the framework.

---

**Adalberto Nexus — One engineering vision. Specialized intelligence. Coordinated execution.**
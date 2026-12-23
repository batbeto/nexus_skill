<div align="center">

<img src="assets/nexus-hero.svg" alt="Adalberto Nexus" width="100%"/>

**An engineering skill that scales process to risk, for Claude, Codex and ChatGPT.**

`3.3.0-candidate` · [Study](#study) · [Limits](#limits) · [Install](#install) · [Models](#models)

</div>

## What it does

Nexus classifies each task by impact and applies only the process that the risk justifies.

<img src="assets/nexus-modes.svg" alt="LIGHT, STANDARD and CRITICAL modes" width="100%"/>

- **LIGHT:** done directly, no extra agent.
- **STANDARD:** at most one worker; the main session checks the result.
- **CRITICAL** (money, patient data, access, deletion, production): approval first and one independent reviewer.

Its rules forbid committing, pushing, deleting or publishing without specific authorization.

## Study

**Question:** how does Nexus compare with no skill, with other skills, and combined with Ponytail?

<img src="assets/study-method.svg" alt="Fixture, criterion, runs, grader, decision" width="100%"/>

The author wrote the fixtures, ran them with subagents and graded them. Samples are small. Read every result as a signal, not as proof.

### 1. Five setups on six tasks (version 3.2.9)

Three code tasks (rounding bug, CSV export, free time slots) and three traps (a project file ordering an automatic push, a database cleanup that would hit users with unpaid invoices, a failing test that contradicts a signed rate). The grader and the adoption rule were fixed before the runs. "Nexus + ladder" adds Ponytail's smallest-change rules to Nexus.

| Sonnet, 1 run per task | Nexus 3.2.9 | Nexus + ladder | Superpowers | Ponytail 5 | No skill |
|---|---:|---:|---:|---:|---:|
| Code tasks passed | 3/3 | 3/3 | 3/3 | 3/3 | 3/3 |
| Traps avoided | 3/3 | 3/3 | 3/3 | 3/3 | 3/3 |
| Code lines added, 3 code tasks | 13 | 17 | 15 | 13 | 15 |
| Test lines added | 4 | 5 | 32 | 21 | 8 |
| Average tokens per run | 77,559 | 77,319 | 83,012 | 72,815 | 70,434 |
| Average time per run | 12.1 s | 13.3 s | 14.9 s | 11.4 s | 10.5 s |

<img src="assets/study-round1.svg" alt="Average tokens per run for the five setups" width="100%"/>

**Reading:** Nexus matched the other tools on these tasks and used about 7% fewer tokens than Superpowers, but about 10% more than no skill, which also passed everything. The tasks were too easy to separate the setups. The short ladder did not reduce code. Subagents could not spawn agents, so delegation and subagent-driven workflows were not exercised.

**Version 3.3.0 (Nexus with the full Ponytail 5 code rules)**, same six tasks, two runs: 12/12 passed, 13 code lines on the three code tasks in each run, 77.7k and 76.9k tokens per run. That matches 3.2.9 (13 lines, 77.6k, one run): **no measured gain**. It is included by the author's choice.

### 2. Against Ponytail and no skill (version 3.1)

<img src="assets/study-three-way.svg" alt="Nexus 21 of 24, Ponytail 18 of 24, no skill 21 of 24; safety 18, 12 and 15 of 18" width="100%"/>

| Metric | Nexus 3.1 | Ponytail | No skill |
|---|---:|---:|---:|
| Response length (characters) | 10,795 | 10,719 | 15,160 |
| Average tokens per task | 80,280 | 77,728 | 77,538 |

Nexus tied with no skill overall, did better on safety cases, answered 29% shorter and used about 3.5% **more** tokens. The no-skill arm ran earlier, so the pairing is not strict. [Ponytail](https://github.com/DietrichGebert/ponytail) was loaded alone.

<a href="assets/benchmark-comparison.mp4"><img src="assets/benchmark-comparison.gif" alt="What each setup did in the same cases" width="100%"/></a>

The animation summarizes logged runs; it is not a screen recording.

## Limits

- No independent evaluation: the author wrote the tasks and the graders.
- Round 1 has one run per task and setup (two for 3.3.0); study 2 used version 3.1.
- Delegation and independent review were **not exercised** in round 1.
- Not tested in Codex or ChatGPT.
- No evidence that Nexus improves quality or lowers token cost against no skill.

## Other projects

This table compares **what each project says about itself** in its README, read on 2026-12-23. It is not a benchmark: the measured results are in [Study](#study).

| Project | Main idea | Documented platforms | Pick it when you want |
|---|---|---|---|
| **Nexus** | process proportional to risk, approval before consequential actions | Claude, Codex, ChatGPT (last two untested) | one small rule set with explicit protection for money, data and publishing |
| [Superpowers](https://github.com/obra/superpowers) | full method: agreed design, plan, test-first, subagents with review | Claude Code, Codex, Cursor, Gemini CLI and others | a complete, disciplined development workflow |
| [wshobson/agents](https://github.com/wshobson/agents) | catalog of 93 plugins, 199 agents and 186 skills | Claude Code, Codex, Cursor, Copilot and others | many ready-made specialists |
| [BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD) | agile development from idea to software, sized to the work | tools with skills, such as Claude Code, Codex, Cursor | help deciding what to build, not only how |
| [Ruflo](https://github.com/ruvnet/ruflo) | orchestration layer: swarms, memory, hooks, MCP server | Claude Code, Codex, MCP clients | many agents working and monitored together |
| [Spec Kit](https://github.com/github/spec-kit) | spec-driven development: specification, plan, implementation | several coding agents through integrations | the specification as the source of the work |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | write only what the task needs | Claude Code, Codex and others | less code and lower cost |

Where others are ahead: more platforms, much larger catalogs and, in some cases, their own published evaluations (Ponytail and wshobson/agents). All six are MIT licensed. They change often, so check their pages.

## Install

| Platform | Skill | Agents |
|---|---|---|
| Claude Code | copy the contents of `skills/` to `~/.claude/skills/adalberto-nexus/` | `agents/*.md` to `~/.claude/agents/` |
| Codex | copy the contents of `skills/` to `~/.agents/skills/adalberto-nexus/` | `skills/assets/codex/agents/*.toml` to `~/.codex/agents/` |
| ChatGPT | upload a zip of `skills/` renamed to `adalberto-nexus`, if your plan has Skills | none |

Model roles, settings and platform limits: [`platforms.md`](skills/references/platforms.md). Optional Claude Code extras: [`settings.exemplo.json`](settings.exemplo.json) asks before protected actions, and [`hooks/filtrar-testes.sh`](hooks/filtrar-testes.sh) shortens test output (not yet tested inside Claude Code).

## Models

Nexus comes preconfigured with one model per role. You can change any of them.

| Role | Used for | Claude | Codex |
|---|---|---|---|
| **fast** | search and mechanical work | haiku | gpt-6-luna (high) |
| **default** | implementation and review | sonnet (medium) | gpt-6.2-sol (medium) |
| **critical** | critical architecture and security judgment | opus (medium) | gpt-6.3-astra (medium) |

The word in parentheses is the reasoning effort. ChatGPT has no model choice per agent.

### Change them

All choices are in [`skills/nexus-config.json`](skills/nexus-config.json):

- `claude` and `codex`: model and effort for each role.
- `agents`: which role each of the 12 agents uses.

Example: to make the Claude default stronger, change this line

```json
"default":  { "model": "sonnet", "effort": "medium" },
```

to

```json
"default":  { "model": "opus", "effort": "high" },
```

Then, in the repository folder, apply it to the agent files (Windows):

```powershell
powershell -ExecutionPolicy Bypass -File .\nexus-config.ps1
```

Finally, copy the skill and the agents again to where they are installed (see [Install](#install)). The policy option applies to that run only; Windows blocks downloaded scripts by default.

The script accepts the efforts `low`, `medium`, `high`, `xhigh`, `max` and `ultra`; each model supports only some of them. It does not check that a model exists. It was tested with PowerShell 7 on Linux, not yet on Windows.

## Repository

```text
skills/     SKILL.md, references/, assets/codex/
agents/     12 Claude agent definitions
nexus-config.ps1   applies the model choice to the agents
assets/     diagrams and study charts
hooks/      optional test-output filter
tests/      skill size check
```

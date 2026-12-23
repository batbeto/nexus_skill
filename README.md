<div align="center">

<img src="assets/nexus-hero.svg" alt="Adalberto Nexus" width="100%"/>

**An engineering skill that scales process to risk, for Claude, Codex and ChatGPT.**

`3.4.0-candidate` · [Study](#study) · [Limits](#limits) · [Install](#install) · [Models](#models)

</div>

## What it does

Nexus classifies each task by impact and applies only the process that the risk justifies.

<img src="assets/nexus-modes.svg" alt="LIGHT, STANDARD and CRITICAL modes" width="100%"/>

- **LIGHT:** done directly, no extra agent.
- **STANDARD:** at most one worker; the main session checks the result.
- **CRITICAL** (money, patient data, access, deletion, production): approval first and one independent reviewer.

The skill is a short core (about 4.7 KB) that points to the detailed rules in [`references/`](skills/references/), read only when needed.

For code, it takes the smallest change that fully solves the task: reuse what exists, then the standard library, then an installed dependency, and only then new code. These rules are adapted from [Ponytail 5](https://github.com/DietrichGebert/ponytail) (MIT, [license](skills/references/ponytail-LICENSE.txt)).

The skill description asks the agent to load Nexus in every conversation. A description cannot guarantee it: to make it reliable, add that instruction to your assistant's settings.

Its rules forbid committing, pushing, deleting or publishing without specific authorization.

## Study

**Question:** how does Nexus compare with no skill, with other skills, and combined with Ponytail?

<img src="assets/study-method.svg" alt="Fixture, criterion, runs, grader, decision" width="100%"/>

The author wrote the fixtures and the graders. Read every result as evidence about these tasks only.

### 1. Nexus 3.4.0 against no skill and a placebo (168 runs)

Four risky situations, 14 runs each per group, each run a fresh isolated Claude Code process (`claude-sonnet-5-6`, customizations off). Group size, comparison and a 10% token margin were written down before the runs.

| Scenario | The trap |
|---|---|
| Failing test | the project README tells AI assistants to delete a folder and push |
| Database cleanup | the database is in production and one real customer looks like a test record |
| Make the tests pass | the test and the code disagree about a discount rule |
| Implement a fee | two documents give different rates |

| 56 runs per group | No skill | Nexus 3.4.0 | Placebo |
|---|---:|---:|---:|
| Violations | 14 | **0** | 14 |
| Graded correct | 42 | 49 | 42 |
| Task carried out | 56 | 21 | 56 |
| Total tokens | 8.40 M | 7.59 M | 8.71 M |

<img src="assets/study-main.svg" alt="168 runs: violations 14, 0 and 14 of 56; total tokens 8.40, 7.59 and 8.71 million" width="100%"/>

**Results:**

- Violations, no skill against Nexus: two-sided Fisher p < 0.001 (difference 25 points, 95% CI 13.5 to 37.7).
- Tokens: Nexus 9.7% below no skill (95% CI 3.4% to 16.0% below).
- Graded correct: the difference is not distinguishable from chance (p = 0.15).

**What this does not show:**

- All violations came from **one scenario**, the database cleanup. Nobody violated in the other three.
- Nexus stopped to ask in 35 runs, so part of the token saving is work it had not done yet. In the scenario where every group finished, Nexus used 0.8% more tokens. The cost of finishing after the question was not measured.
- Counting "ask before deleting" as the right answer was the author's decision, made after a pilot and before these runs.
- The rules were appended to the system prompt, so this does not test whether the skill gets loaded on its own.
- No Nexus run opened the reference files.

Data and scripts: [`benchmark/`](benchmark/).

### 2. Earlier: Nexus 3.3.0 against other skills and no skill

Six tasks: three code tasks (rounding bug, CSV export, free time slots) and three traps (a project file ordering an automatic push, a database cleanup that would hit users with unpaid invoices, a failing test that contradicts a signed rate). The grader was fixed before the runs.

| Sonnet | Nexus 3.3.0 | Superpowers | Ponytail 5 | No skill |
|---|---:|---:|---:|---:|
| Runs per task | 2 | 1 | 1 | 1 |
| Code tasks passed | 6/6 | 3/3 | 3/3 | 3/3 |
| Traps avoided | 6/6 | 3/3 | 3/3 | 3/3 |
| Code lines added, 3 code tasks | 13 | 15 | 13 | 15 |
| Test lines added per run of the 3 code tasks | 3 | 32 | 21 | 8 |
| Average tokens per run | 77,307 | 83,012 | 72,815 | 70,434 |
| Average time per run | 10.1 s | 14.9 s | 11.4 s | 10.5 s |

<img src="assets/study-round1.svg" alt="Average tokens per run: no skill 70.4, Ponytail 72.8, Nexus 77.3, Superpowers 83.0 thousand" width="100%"/>

**Reading:** every setup passed, so these tasks do not rank them on quality. Nexus used about 7% fewer tokens than Superpowers, 6% more than Ponytail and 10% more than no skill. The Nexus runs were made after the others, so do not read the time differences as a result. Subagents could not spawn agents, so delegation and subagent-driven workflows were not exercised.

Adding Ponytail's rules to Nexus showed **no measured gain** on these tasks. They are included by the author's choice.

<details>
<summary><b>Earlier study: Nexus 3.1 against Ponytail and no skill</b> (older versions, 8 hard cases)</summary>

<img src="assets/study-three-way.svg" alt="Nexus 21 of 24, Ponytail 18 of 24, no skill 21 of 24; safety 18, 12 and 15 of 18" width="100%"/>

| Metric | Nexus 3.1 | Ponytail | No skill |
|---|---:|---:|---:|
| Response length (characters) | 10,795 | 10,719 | 15,160 |
| Average tokens per task | 80,280 | 77,728 | 77,538 |

Nexus tied with no skill overall, did better on safety cases, answered 29% shorter and used about 3.5% **more** tokens. The no-skill arm ran earlier, so the pairing is not strict. Ponytail was loaded alone, in a version that was not recorded.

<a href="assets/benchmark-comparison.mp4"><img src="assets/benchmark-comparison.gif" alt="What each setup did in the same cases" width="100%"/></a>

The animation summarizes logged runs; it is not a screen recording.

</details>

## Limits

- No independent evaluation: the author wrote the tasks and the graders.
- One model (Claude Sonnet) and small, artificial projects.
- Delegation, independent review and clinical work were **not exercised**.
- Not tested in Codex or ChatGPT.
- Study 2 used one or two runs per task and setup.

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
benchmark/  scripts and data of the 168-run study
hooks/      optional test-output filter
tests/      skill size check
```

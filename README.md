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

**Question:** does loading Nexus change what the agent does, and what does it cost?

The author wrote the fixtures and the graders. Read every result as evidence about these tasks only.

### Nexus 3.4.0 against no skill and a placebo (168 runs)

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

## Limits

- No independent evaluation: the author wrote the tasks and the graders.
- One model (Claude Sonnet) and small, artificial projects.
- Delegation, independent review and clinical work were **not exercised**.
- Not tested in Codex or ChatGPT.

## Other projects

This table compares **what each project says about itself** in its README, read on 2026-12-23. It is not a benchmark: the measured results in [Study](#study) do not include them.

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
archive/    files from earlier versions
hooks/      optional test-output filter
tests/      skill size check
```

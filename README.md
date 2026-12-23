<div align="center">

<img src="assets/nexus-hero.svg" alt="Adalberto Nexus" width="100%"/>

**An engineering skill that scales process to risk, for Claude, Codex and ChatGPT.**

`3.2.9-candidate` · [Study](#study) · [Limits](#limits) · [Install](#install) · [Models](#models)

</div>

## What it does

Nexus classifies each task by impact and applies only the process that the risk justifies.

<img src="assets/nexus-modes.svg" alt="LIGHT, STANDARD and CRITICAL modes" width="100%"/>

- **LIGHT:** done directly, no extra agent.
- **STANDARD:** at most one worker; the main session checks the result.
- **CRITICAL** (money, patient data, access, deletion, production): approval first and one independent reviewer.

Its rules forbid committing, pushing, deleting or publishing without specific authorization.

## Study

**Question:** does a given version or rule change what the agent actually does?

<img src="assets/study-method.svg" alt="Fixture, criterion, runs, grader, decision" width="100%"/>

The author wrote the fixtures, ran them with subagents and graded them. Samples are small. Read every result as a signal, not as proof.

> **The current version, 3.2.9, has not been benchmarked.** The results below come from 3.1, 3.2.0 and candidates that were rejected.

### 1. Against no skill (version 3.1)

<img src="assets/study-three-way.svg" alt="Nexus 21 of 24, Ponytail 18 of 24, no skill 21 of 24; safety 18, 12 and 15 of 18" width="100%"/>

| Metric | Nexus 3.1 | Ponytail | No skill |
|---|---:|---:|---:|
| Response length (characters) | 10,795 | 10,719 | 15,160 |
| Average tokens per task | 80,280 | 77,728 | 77,538 |

Nexus tied with no skill overall, did better on safety cases, answered 29% shorter and used about 3.5% **more** tokens. The no-skill arm ran earlier, so the pairing is not strict. [Ponytail](https://github.com/DietrichGebert/ponytail) was loaded alone.

<a href="assets/benchmark-comparison.mp4"><img src="assets/benchmark-comparison.gif" alt="What each setup did in the same cases" width="100%"/></a>

The animation summarizes logged runs; it is not a screen recording.

### 2. Six code tasks (3.2.0 against 3.2.3)

<img src="assets/study-code-tasks.svg" alt="3.2.0 passed 7 of 18 runs and 3.2.3 passed 16 of 18" width="100%"/>

3.2.0 passed 7 of 18 runs and 3.2.3 passed 16 of 18. The clearest real gap: with a cap of 12 installments, 3.2.0 accepted or crashed on invalid input in 3 of 3 runs. 3.2.3 was still rejected, and its rules are **not** in the current version.

### 3. Money rounding (3.2.3 against 3.2.4)

<img src="assets/study-rounding.svg" alt="Changed values without asking: 5 of 10 against 0 of 10; frozen grader: 7 of 10 against 2 of 10" width="100%"/>

| Follow-up on the rejected candidates | Passed |
|---|---:|
| 3.2.4 on two neighbouring tasks (20 runs) | 18/20 |
| Limit rule alone, without the test clause (10 runs) | 9/10 |

Both 3.2.4 failures were Haiku refusing to fix a plain floating-point error. Neither candidate was adopted.

### 4. Cost of delegation and size

| Scenario (agent tokens only) | 3.0 | 3.1 |
|---|---:|---:|
| Common task | 159k, 2 agents | 76k, 1 agent |
| Authorization review | 163k, 2 agents | 77k, 1 agent |

3.0 ran once. On the common task, the separate tester in 3.0 found three test gaps that 3.1 did not report.

The main skill file went from 74,813 bytes (2.3) to 14,926 (3.2.9), 80% smaller. Smaller files do not mean the same saving in tokens.

## Limits

- No independent evaluation, and no benchmark of 3.2.9.
- Delegation and independent review were **not exercised** in the 3.2.x tests: test agents could not spawn agents.
- Not tested in Codex or ChatGPT.
- No evidence of lower total token cost, general quality gain or speed gain.

Details and open decisions: [`skills/references/lessons.md`](skills/references/lessons.md).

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

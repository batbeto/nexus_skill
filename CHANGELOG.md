# Changelog

## 3.2.9-candidate
- Models and effort per role in `skills/nexus-config.json`; `nexus-config.ps1` applies them to the agent files.

## 3.2.8-candidate
- Codex and ChatGPT support: `references/platforms.md`, 12 Codex agents and a settings example. Not tested on either.
- Reload the skill after a resume or compaction, before delegating.
- Shared handoffs: check and mark tasks in progress.
- Critical reports carry a `Reviewer:` line; without an independent reviewer the task is not completed.
- README rewritten as a study, with charts of the test results.
- `references/lessons.md`: evaluation results and the Buzz Effect control for proposed changes.

## 3.1.0-candidate
- Short core skill; detail moved to `skills/references/` (replaces `SKILL-EXTENSIONS.md`).
- Self-contained, shorter agent definitions; reviewers without Write and Edit (they still have Bash).
- One worker for standard work; one independent reviewer for reviews and critical work.
- No separate tester or new tests on simple and common tasks unless asked.
- Product Owner on Sonnet; model chosen per delegation.
- Short replies, longer when findings, risks or unexecuted checks require it.
- Optional hook for long test output, and a settings example that asks before protected actions.

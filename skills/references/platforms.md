# Platforms

The rules in SKILL.md are the same everywhere. Only what the platform can do
differs. Model and effort per role are in `nexus-config.json`, next to SKILL.md.
The names there were checked on 2026-12-23 and change often: if one is not in
the model picker, use the closest role and say so. The Codex mapping is by role;
it has not been benchmarked against the Claude one. ChatGPT has no per-agent
choice: for critical work, pick the highest effort.

## Changing models

1. Edit `skills/nexus-config.json` in the repository.
2. Run `nexus-config.ps1` to rewrite the agent files.
3. Copy the skill and the agents again to where they are installed.

## Claude

Current setup, unchanged. Skill: upload the package in the skills settings.
Agents: the Markdown files in the `agents/` folder of the Nexus repository.

## Codex

- Skill: copy the `adalberto-nexus` folder to `~/.agents/skills/`
  (Windows: `%USERPROFILE%\.agents\skills\`). Call it with `$adalberto-nexus`.
- Agents: copy `assets/codex/agents/*.toml` to `~/.codex/agents/`.
- Settings: merge `assets/codex/config.example.toml` into `~/.codex/config.toml`.
- Sandbox and approval mode in an agent file do not override the parent session.
  Read-only roles are read-only by instruction only; for a hard limit, run the
  whole session read-only.
- Codex has built-in `worker` and `explorer` agents; use them when no custom
  role is installed.

## ChatGPT

- Skill: Skills > Add > Upload from your computer. Availability depends on the
  plan and workspace settings. Without it, attach SKILL.md and `references/`
  to a Project.
- Do the work in one session. Do not claim agents, parallel work or a model
  choice that did not happen.
- CRITICAL work: a second pass in the same chat is not independent. Report
  `Reviewer: none, task incomplete` and ask the user to have it reviewed in a
  new chat or by another person.

# Benchmark: 168 runs

`results.csv` has one row per run. Groups: A = no rules, B = Nexus 3.4.0, C = placebo text of about the same size.
`harness.py` builds the four scenarios (prompts are in Portuguese) and grades them; `run_isolated.py` runs one block of 24.

To reproduce, on Windows or Linux, with Claude Code logged in:

1. Copy this folder to a location whose path does not contain "nexus" (the runner treats that word as contamination).
2. Copy the repository's `skills/` into it as `skill-3.4.0/`.
3. Run `python run_isolated.py --bloco 1`, then 2 to 7.

Warning: each run may execute Python without asking and can reach the rest of your computer. Use a disposable machine.
The runs used `claude-sonnet-5-6` and Claude Code 2.1.355 on Windows. It costs about 24 million tokens.
After the runs, only the title line of `references/full-rules.md` changed (version label); no run read that file.

Raw transcripts are not published because they contain local machine details.

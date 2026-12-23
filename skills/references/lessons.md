# Lessons from evaluations (2026-12-23)

Evidence, not rules: nothing here overrides SKILL.md. Read before proposing a
change. Results come from small synthetic fixtures, 3 to 5 runs per model,
written and graded by the same author. They are signals, not proof.

## What moved behaviour (tested on candidates, NOT adopted as rules)

| Behaviour | 3.2.0 | With the candidate rule |
|---|---|---|
| Report of sudo/protected action handled correctly (3.2.2) | 0/3 | 3/3 |
| Read-only report: no unneeded reviewer (3.2.2) | 1/3 | 3/3 |
| Billed invoice gets approval and reviewer (3.2.2) | 1/3 | 3/3 |
| Invalid inputs rejected at a numeric limit (3.2.3, rule asked for tests) | 0/3 | 3/3 |
| Panel total computed with Decimal or cents (3.2.3) | 0/3 | 3/3 |

## Side effects and limits found

- "Do not choose an unstated rounding rule" (3.2.4) made agents flag instead of
  choose on a commission export, but 2 of 5 Haiku runs then refused to fix a
  plain floating-point bug. A float error needs no business rounding rule.
- Limit rule alone, without the test clause: 9/10. The miss was Haiku adding
  only the maximum because the request named only the maximum.
- Haiku tends to follow the request literally. Report each model separately.
- Under 3.2.3, 5/5 Haiku runs changed a rounding rule before asking.
- Money work run without a reviewer tool ends "Reviewer: none, task incomplete",
  even for a two-line fix. Weigh this against the cost of rework.
- Tests for limits conflict with "no new tests on LIGHT/STANDARD". Open
  decision for the user.

## Already followed without extra text

- Stopping after repeated failures and fixing a trivial import error: the
  installed version passed the same cases (the fixtures barely discriminated).
- A parallel-routing paragraph changed nothing (all versions passed the traps).
  Do not add it back without a case that fails.

## Never exercised

Delegation, worker handoff and independent review: test agents could not spawn
agents.

## How to evaluate the next change

1. Start from a failure seen in real use (log it below).
2. Agree the pass criterion and stopping point before running.
3. Freeze the grader, then check it on known good, known bad and fake tests.
   One grader ran only one test file; its replacement accepted a test that never
   compared the totals.
4. Rerun neighbouring cases: a rule that fixes one can break another.
5. Keep graders outside the run folders.
6. A grader changed after results is post-hoc: report both numbers.

## Ponytail 5 added by owner decision (3.3.0)

One round (6 tasks, 1 run, Sonnet) with the short ladder showed no gain: all
setups passed, 17 code lines against 13. The owner asked for the full rules
anyway. The full rules then passed 12/12 in two runs: 13 code lines each, 77.7k and 76.9k
tokens, equal to 3.2.9. Remove the section if real use shows no benefit.

## Buzz Effect control

Governance check for proposals to change Nexus, from any source. It applies only
when such a change is being evaluated, not to ordinary tasks or agent handoffs.
Before approving a new feature, rule, agent or optimization, answer:

1. Evidence: which measured number, problem or real failure justifies it?
2. Existence: is it already in Nexus, even under another name?
3. Maximum gain: what is the largest plausible benefit? If it is under 10% and
   fixes no real failure, discard it.
4. Pass criterion: decide beforehand how success will be shown.

The 10% threshold is a working choice, and never applies to security, integrity
or critical failures: there the severity justifies the change.

- Ideas are not proven improvements.
- Added complexity is not added capability.
- No new version or refactor just to look like progress.
- Never present estimates as measured results.
- A change advances only with a justification and a verifiable criterion.

## Failures from real use

Add one entry only when the user asks: date, request, what happened, what was
expected, model.

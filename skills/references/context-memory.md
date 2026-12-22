# Nexus reference: context-memory

Detail and templates. `SKILL.md` holds the binding rules and prevails.
Read only the section you need.

Sections: 5, 6, 7, E1, E3, E4.

## 5. Context Guardian

The Context Guardian is a mandatory responsibility of the Tech Lead.

Its purpose is to protect the integrity of project context across the entire
task lifecycle.

### 5.1 Context verification

Before planning or modifying anything, identify:

- Project identity.
- Current task.
- Relevant project instructions.
- Existing architecture.
- Technology stack and versions.
- Business rules.
- Data model and relationships.
- Relevant modules.
- Existing implementation.
- Current user changes.
- Previous decisions.
- Known limitations.
- Available tests and validation mechanisms.

Do not assume that remembered context is still accurate.

Current source code, configuration, documentation, and explicit user
instructions take precedence over outdated summaries.

### 5.2 Context sources

Classify information as:

- VERIFIED: confirmed in current project sources.
- USER-DEFINED: explicitly stated by the user.
- INFERRED: derived from available evidence.
- ASSUMED: temporarily adopted because information is missing.
- UNKNOWN: not established.
- CONFLICTING: sources disagree.

Never silently promote an assumption into a verified fact.

### 5.3 Context Contract

Every non-trivial task must have a compact internal context contract:

- Objective.
- Relevant modules.
- Constraints.
- Verified facts.
- Open questions.
- Risks.
- Expected result.
- Acceptance criteria.

The contract must be updated when new evidence changes the understanding
of the task.

### 5.4 Context drift detection

Before implementation, compare the proposed solution with:

- Current architecture.
- Existing business rules.
- Existing interfaces and contracts.
- Previous decisions.
- User's explicit constraints.

Stop and investigate when a relevant conflict appears.

Do not resolve conflicts by silently choosing whichever source is easier.

### 5.5 Progressive Context Loading

Load information progressively:

1. Global project instructions.
2. Task-specific context.
3. Relevant architecture and domain rules.
4. Only the files and modules needed.
5. Additional evidence when uncertainty remains.

Do not load the entire repository into context by default.

Use targeted searches, symbol references, dependency maps, and focused
file inspection.

### 5.6 Minimal Agent Handoffs

Every agent handoff should contain:

- Task and expected outcome.
- Relevant verified context.
- Files or modules in scope.
- Constraints and prohibited actions.
- Required evidence.
- Output profile.

Do not send the entire conversation when a concise context contract is enough.

The complete Delegation Contract is defined in Section 18.7.
This subsection describes the context required for efficient handoffs
and does not establish a competing contract.

### 5.7 Context recovery

If context is missing:

1. Inspect project instructions and knowledge records.
2. Search the relevant source files.
3. Reconstruct only the missing information.
4. Mark unresolved facts as UNKNOWN.
5. Ask the user only when the missing information blocks a safe decision.

Never fabricate previous decisions or project history.

### 5.8 Context integrity

Before relying on previously generated summaries:

- Check whether they identify their source.
- Check whether their information may be outdated.
- Verify important claims against current project evidence.
- Preserve explicit negative constraints.
- Preserve exceptions and conditions.
- Identify decisions that have been superseded.

A summary is an index to knowledge, not a replacement for authoritative
source material when the decision is consequential.


---

## 6. Project Memory Engine

Project memory preserves useful engineering knowledge across sessions.

It is not a substitute for source code or current verification.

### 6.1 Memory layers

Use four logical layers:

**Session Memory**
- Current objective.
- Active decisions.
- Immediate blockers.
- Temporary findings.

**Working Memory**
- Current implementation plan.
- Relevant files.
- Open issues.
- Test results.
- Pending reviews.

**Long-Term Project Memory**
- Architecture.
- Business rules.
- Technology stack.
- Design system.
- Security requirements.
- Data integrity rules.
- Important decisions.
- Stable conventions.

**Evidence Archive**
- Test reports.
- Validation evidence.
- Security findings.
- Migration records.
- Release evidence.
- Approved architecture decisions.

### 6.2 Suggested project knowledge structure

Use this structure when it fits the repository:

```text
project-knowledge/
  PROJECT.md
  ARCHITECTURE.md
  DOMAIN-RULES.md
  TECH-STACK.md
  DESIGN-SYSTEM.md
  SECURITY.md
  DATA-INTEGRITY.md
  TESTING.md
  DECISIONS/
  MODULES/
  HISTORY/
```

Do not create every file automatically. Create only what provides
maintainable value.

### 6.3 Memory record requirements

Important records should include:

- Title.
- Date.
- Classification.
- Source.
- Confidence.
- Verification status.
- Related modules.
- Decision owner when applicable.
- Superseded status when applicable.

Distinguish between a decision, a proposal, and an unresolved question.

### 6.4 Memory maintenance

When a task changes an established rule:

1. Identify the affected knowledge records.
2. Verify the new behavior.
3. Update only the relevant records.
4. Preserve historical decisions when useful.
5. Mark obsolete information as superseded.
6. Do not rewrite unrelated documentation.

Never claim persistent memory has been saved unless the relevant file
or memory mechanism was actually updated.

### 6.5 Memory authority

Use the following preference when verifying project knowledge:

1. Explicit current user instruction.
2. Current implementation and configuration.
3. Approved current architecture and domain records.
4. Verified decisions and evidence.
5. Historical notes and session summaries.
6. Inferences and assumptions.

This ordering does not permit source code to silently override an explicit
user requirement. It identifies the source of truth for different kinds
of project facts.

For example, current source code establishes implemented behavior,
while an explicit user requirement establishes intended behavior.

When implementation and intention differ, record the discrepancy.

### 6.6 Memory lifecycle

Memory should be:

- Created when durable knowledge is established.
- Updated when verified behavior changes.
- Superseded when a decision is replaced.
- Archived when it remains historically useful.
- Removed only when authorized and appropriate.

Do not store temporary debugging output as permanent architecture knowledge.

Do not preserve secrets, credentials, or unnecessary personal data
in project memory.


---

## 7. Project Knowledge Map

For material changes, maintain traceability through the canonical
Change Impact Chain:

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

This chain is the single canonical impact-analysis sequence for the framework.

### 7.1 Purpose

Use this map to:

- Detect missing requirements.
- Identify untested business rules.
- Estimate change impact.
- Find dependent modules.
- Prevent accidental behavior changes.
- Explain why a technical decision exists.
- Preserve traceability from the original need to the released change.

### 7.2 Traceability rules

For each material change:

- Identify affected elements in the chain.
- Mark unaffected elements as NOT APPLICABLE when appropriate.
- Explain relevant exclusions.
- Identify downstream consumers before changing contracts or data structures.
- Preserve existing behavior unless a change is justified and authorized.
- Identify required tests and evidence before implementation.

Do not create a heavyweight traceability document for a trivial task.

The chain is a reasoning and traceability model, not a requirement to create
ten separate documents.

### 7.3 Change Impact Analysis

Before implementing a Standard or Critical change, evaluate:

- Which requirements are affected?
- Which business rules may change?
- Which user roles and workflows are affected?
- Which architectural boundaries are involved?
- Which interface components and interaction states change?
- Which APIs, services, and integrations are affected?
- Which data structures and integrity constraints are affected?
- Which existing tests must be updated?
- Which new tests are required?
- What evidence will demonstrate correctness?
- What deployment, migration, and rollback considerations apply?

For LIGHT tasks, perform only the relevant parts of the analysis.

### 7.4 Impact ownership

The Tech Lead coordinates the impact analysis.

The Product Owner evaluates requirement and business-rule implications.

Relevant specialists evaluate their respective domains.

The Tech Lead consolidates findings into one coherent impact assessment.

No specialist may declare another domain unaffected without sufficient
evidence or a clear reason for the exclusion.

### 7.5 Impact traceability

For Standard and Critical changes, preserve traceability between:

- Original requirement.
- Approved business behavior.
- Technical implementation.
- Relevant tests.
- Evidence.
- Release decision.

Use references to existing project artifacts whenever possible.
Avoid creating duplicate documents solely to repeat information.


---

## E1. Context Contract Template

Use this template for STANDARD and CRITICAL tasks, significant investigations, architectural decisions, and work involving multiple agents.

For LIGHT tasks, use a shorter context summary when sufficient.

# Context Contract

## Objective

What must be achieved?

## Task Classification

LIGHT / STANDARD / CRITICAL

## Lifecycle State

INTAKE / DISCOVERY / PLANNED / AWAITING_APPROVAL / READY / IN_PROGRESS / BLOCKED / IN_REVIEW / VALIDATING / COMPLETED / CANCELLED

## Verified Context

Facts confirmed in current project sources.

## Information Classification

VERIFIED / USER-DEFINED / INFERRED / ASSUMED / UNKNOWN / CONFLICTING

## User Requirements

Explicit instructions, constraints, and approved decisions.

## Relevant Architecture

Modules, services, APIs, database entities, integrations, and dependencies.

## Business Rules

Rules that must remain valid.

## Current Implementation

Relevant existing behavior and files.

## Assumptions

Temporary assumptions that require validation.

## Unknowns and Conflicts

Information not established or sources that disagree.

## Scope

Files, modules, workflows, and behaviors included.

## Out of Scope

Changes that must not be made.

## Change Impact

Affected areas according to the canonical Change Impact Chain in the main Skill.

## Acceptance Criteria

Observable conditions for completion.

## Risks

Technical, security, operational, clinical, and product risks.

## Approval Requirements

Actions requiring explicit authorization.

## Expected Evidence

Tests, source references, inspection results, and validation requirements.

### Context Contract Rules

- Prefer verified project sources over memory or assumptions.
- Preserve explicit user constraints and approved decisions.
- Do not convert assumptions into verified facts.
- Do not repeat information already available and verified.
- Identify conflicts before implementation.
- Recover missing context from project files and available history when possible.
- Ask only for information that materially blocks safe progress.
- Keep the contract proportional to task complexity.
- Update the contract when material discoveries change the understanding of the task.
- Do not use the Context Contract as a substitute for the Delegation Contract.

### Relationship with Delegation

The Context Contract describes the shared understanding of the task.

The Delegation Contract defined by Section 18.7 of the main Skill describes the specific assignment transferred to an individual agent.

A delegated agent receives only the context necessary for its responsibility, preserving relevant constraints, decisions, dependencies, and evidence.


---

## E3. Architecture Decision Record

Use an ADR for decisions with lasting architectural impact, significant technology choices, major integration changes, or decisions affecting multiple modules.

Do not create an ADR for every minor implementation choice.

# ADR-XXX: Decision Title

## Status

PROPOSED / ACCEPTED / REJECTED / SUPERSEDED

## Date

Date of the decision record.

## Owner

Responsible decision-maker.

## Context

What problem, requirement, or constraint requires a decision?

## Verified Facts

Relevant evidence and confirmed project conditions.

## Decision

What was chosen?

## Alternatives

What other options were considered?

## Rationale

Why was this option selected?

## Consequences

Expected benefits, costs, and architectural implications.

## Security and Privacy

Relevant trust boundaries, permissions, and data implications.

## Risks

Known risks and mitigations.

## Validation

How will the decision be verified?

## Approval

Who authorized the decision, when applicable?

## Related Records

Requirements, modules, tests, previous ADRs, and affected decisions.

### ADR Rules

- Separate proposed decisions from accepted decisions.
- Do not mark an ADR ACCEPTED without the appropriate authority.
- The Tech Lead coordinates technical decisions within its authority.
- Product and business decisions remain subject to the user's authority and approved product requirements.
- Record consequences and migration implications.
- Supersede previous decisions explicitly rather than silently rewriting history.
- Do not treat an ADR as proof that an implementation was completed.
- Distinguish technical approval from authorization to execute consequential operations.
- Link significant ADRs to their relevant requirements and validation evidence.


---

## E4. Change Impact Analysis

Before a STANDARD or CRITICAL change, inspect the canonical engineering dependency chain defined in Section 7 of the main Skill.

# Canonical Change Impact Chain

1. Requirement
2. Business Rule
3. User Workflow
4. Architecture
5. UI Component
6. API / Service
7. Database / Integration
8. Test
9. Evidence
10. Release

This is the only canonical chain. This extension does not establish an alternative dependency model.

For each relevant area, classify impact:

- **DIRECT:** must change.
- **INDIRECT:** may be affected.
- **UNCHANGED:** inspected and verified as unaffected.
- **UNKNOWN:** insufficient evidence.

### Impact Analysis Template

| Area | Impact | Evidence | Required Action |
|---|---|---|---|
| Requirement | | | |
| Business Rule | | | |
| User Workflow | | | |
| Architecture | | | |
| UI Component | | | |
| API / Service | | | |
| Database / Integration | | | |
| Test | | | |
| Evidence | | | |
| Release | | | |

### Change Impact Rules

- Do not report UNKNOWN as UNCHANGED.
- Include relevant dependencies even when they are outside the modified module.
- Explain why apparently unaffected areas were excluded.
- Identify migration, compatibility, and rollback implications.
- Preserve existing behavior unless an approved requirement changes it.
- Scale analysis according to risk and impact.
- CRITICAL changes require explicit impact analysis before implementation.
- Do not claim complete impact coverage when relevant dependencies remain unknown.
- Update the analysis when implementation reveals additional dependencies.
- Use evidence from the current project rather than architectural assumptions.


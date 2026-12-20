# show status

## Purpose
Display the current Shape workflow state in a compact, user-friendly form so the user can quickly understand active context, artifact status, structural warnings, and the most likely next action.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

When a feature is resolved, read its Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence. Check relevant supporting references. Surface gaps before recommending dependent work.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to inspect current Shape state, understand what is active, or decide what to do next.

Typical triggers:
- “show status”
- “where are we in Shape?”
- “what is the current workflow state?”
- “what’s active right now?”
- “what should I do next?”

## Inputs
Expected inputs:
- optional active feature reference
- optional repository root or Shape root override

This skill should still be useful even if the user gives no further detail.

## What to Inspect
Inspect the following where available:

### Active feature context
- currently active feature, if one is already resolved
- likely candidate feature if active context is not yet set
- feature folder path
- whether no active feature is currently selected because the last feature was completed

### Core artifacts
- Report the configured plan path, status and structural issues.
- For each specification, show `omitted` for an explicit opt-out. Otherwise show the resolved path, existence, status, pending updates and any access or readiness issues.
- Check supporting links and flag missing information required for implementation. Supporting documents have no separate Shape status.

### Implementation state
When an Implementation Plan exists, inspect where practical:
- overall plan status: `draft | approved | done`
- feature-level execution structure through Iterations
- whether Iterations exist
- per-Iteration status where available: `draft | approved | done`
- iteration-level execution through task checkboxes and any pending implementation, review or commit
- whether unfinished Iterations remain
- whether execution tasks exist
- whether the plan's transition to `done` has been committed
- whether there are obvious signs that review, approval, commit, or iteration closure is the likely next step

## Output Structure
Present status in a compact structure that is easy to scan.

Recommended sections:
- Active feature
- Artifacts
- Implementation state
- Warnings
- Likely next step

## Decision Logic for Next Step
Check for an accepted but uncommitted checkpoint before suggesting new work. Even a `done` plan may still need its artifact commit. Report any successful codebase commit and the remaining scope. Never infer commit consent.

Examples:
- no feature selected but one obvious in-progress feature exists → `pick up feature`
- no feature selected and only completed features are visible → `initiate feature` or explicitly inspect a completed feature
- missing plan, missing selected file, conflicting entries or inaccessible required material → report the gap and suggest how to resolve it before dependent work
- selected Product Specification still in draft → `create product specification`
- selected Technical Specification still in draft and Product approved or omitted → `create technical specification`
- draft plan with all selected specifications approved or both omitted → `plan implementation`
- plan is `approved` and next Iteration still `draft` → `plan iteration`
- Iteration `approved` and ready for coding → `implement tasks`
- Iteration `approved` with implemented but unapproved work → `review code` for an independent assessment, or continue `implement tasks` for review and approval handling
- Iteration `approved` with approved but uncommitted work → continue `implement tasks` if the user wants to commit those changes
- Iteration `approved` with all tasks done and committed → `finish iteration`
- all Iterations `done` but plan not closed → `finish feature`
- committed Implementation Plan is `done` and no further change flow is requested → `initiate feature` or explicit update flow on the completed feature

## Behavior Principles
- Optimize for orientation, not exhaustiveness
- Keep the result compact and decision-useful
- Surface missing prerequisites explicitly
- Prefer plain language over internal jargon when possible
- Make the next step obvious
- Treat the committed Implementation Plan as the canonical record of Feature completion

## Workflow Boundary Rules

- YOU MUST treat status reporting as orientation, not permission to start the next Shape workflow step.
- YOU MUST NOT modify artifacts, mark statuses, or create commits while showing status.
- When there is a specific next workflow step to offer, ask whether to start that step.
- YOU MUST NOT start the likely next Shape workflow step unless the user explicitly approves proceeding.

## Completion Criteria
This skill is complete when the user can answer all of the following quickly:
- What feature is active?
- Which artifacts exist and what state are they in?
- Are there any structural warnings?
- What is the next likely workflow step?

## Guardrails
- Do not dump raw file listings when a summary is enough
- Do not hide structural problems or missing artifacts
- Do not end with status alone; always include the most likely next step
- YOU MUST NOT proceed to the next workflow step without explicit approval

## Follow-up Questions

- When asking the user to select tasks for implementation, YOU MUST end the question with this exact text, including the final question mark.

> (you can select one or more tasks to implement and review together)?

- When a follow-up is needed, put one question in its own final paragraph after any summary, findings, checks, or links. Do the same when pausing for input.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

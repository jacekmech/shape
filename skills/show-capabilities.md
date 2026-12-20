# show capabilities

## Purpose
Display the currently supported Shape skills in a compact, user-friendly form so the user can see what operations are available now and which ones are most relevant for the current workflow state.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

When a feature is resolved, read its Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence. Check relevant supporting references. Surface gaps before recommending dependent work.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to understand what Shape can do in this repository, which operations are available in the current stage, or what the valid next actions are.

Typical triggers:
- “show capabilities”
- “what can Shape do?”
- “what skills are available?”
- “what can I do next in this workflow?”
- “show the available operations”

## Inputs
Expected inputs:
- optional active feature reference
- optional repository root or Shape root override

Helpful but optional:
- current stage the user cares about
- whether the user wants the full inventory or only currently relevant actions

## Preconditions
Before presenting capabilities:
- inspect `.shape/config.json` for the repository-declared Shape skill inventory
- inspect the active feature context if one is already resolved or can be inferred cheaply
- inspect current artifact availability where needed to avoid suggesting impossible next steps
- prefer the repository-declared Shape skill inventory over ad hoc repository guesses

If no active feature is resolved, this skill should still be usable.

## Behavior
Present capabilities in plain language rather than as a raw file listing.

When useful, group the result by workflow stage:
- orientation
- Product Specification
- Technical Specification
- implementation

Call out the currently most relevant operations based on the best available state evidence.

Examples:
- no feature context yet: emphasize `initiate feature`, `pick up feature`, and `show status`
- accepted changes still awaiting commit: prioritize resolving that checkpoint before recommending new work
- missing or conflicting required inputs: identify the gap before suggesting dependent operations
- selected specifications: offer creation for the first draft in Product then Technical order, skipping explicit omissions
- draft plan with all selected specifications ready or both omitted: emphasize `plan implementation`
- approved Iteration with work remaining: offer `implement tasks` for one or more tasks, or resume the current review or revision first

Keep the result concise and easy to scan.
The goal is orientation and workflow discoverability, not exhaustive theory.

## Workflow Boundary Rules

- YOU MUST treat capability reporting as orientation, not permission to start the next Shape workflow step.
- YOU MUST NOT modify artifacts, mark statuses, or create commits while showing capabilities.
- When the current context supports offering a specific workflow step, ask whether to start that step.
- YOU MUST NOT start a suggested Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
This skill may read:
- `.shape/config.json` for the repository-declared Shape skill inventory and local artifact conventions
- the plan and selected inputs for relevance cues when an active feature is available

This skill must not:
- create or modify any Shape artifact
- invent unsupported operations not present in the declared Shape skill inventory
- imply support for Shape skills that are not declared in `.shape/config.json`

When the declared Shape skill set is intentionally partial, distinguish clearly between:
- Shape skills declared for this repository
- additional workflow operations that may exist in the broader Shape model but are not declared here

## Outputs
This skill should produce:
- a compact list of repository-declared Shape skills
- optional grouping by stage when that improves readability
- a short note on the most relevant current actions
- a clear likely next step

## Completion Signals
This skill is complete when:
- the user can quickly see what Shape operations are available here
- the distinction between declared repository skills and broader possible workflow operations is clear
- the currently most relevant actions are easy to identify
- the next likely step is stated plainly

## Guardrails
- Do not dump a raw directory listing without interpretation
- Do not invent new operations or aliases that are not grounded in the declared Shape skill inventory
- Do not hide that the declared repository inventory may be only a subset of the broader Shape model
- Do not present every operation as equally relevant when workflow state makes the next step obvious
- Do not end with capabilities alone; connect them to the current state when possible
- YOU MUST NOT proceed to the next workflow step without explicit approval

## Likely Next Step
Usually suggest one of:
- `initiate feature`
- `pick up feature`
- `show status`
- the single stage-specific operation that best matches the current artifact state

Prefer the most workflow-relevant action over a generic inventory recap.

## Follow-up Questions

- When asking the user to select tasks for implementation, YOU MUST end the question with this exact text, including the final question mark.

> (you can select one or more tasks to implement and review together)?

- When a follow-up is needed, put one question in its own final paragraph after any summary, findings, checks, or links. Do the same when pausing for input.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

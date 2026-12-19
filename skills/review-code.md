# review code

## Purpose
Perform a code review of the current working-tree changes for the selected tasks, using the Implementation Summary and defining Iteration as context, and report actionable issues without modifying code or workflow state.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence.

Use the plan's objective, acceptance criteria and supporting references together with the selected approved specifications and their approved updates. Report missing, inaccessible or conflicting inputs as incomplete review context.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report incomplete review context.

## When to Use
Use this skill when the user asks for a code review, asks to inspect the current changes or working tree, or provides an Implementation Summary from `implement tasks` for independent assessment.

Typical triggers:
- “review the code”
- “code review”
- “review these changes”
- “inspect the working tree”
- a pasted `## Implementation Summary`

## Inputs
Expected inputs:
- a self-contained Implementation Summary from `implement tasks` with task numbers, Iteration, literal artifact paths and current state
- the repository working tree containing the implementation changes

Helpful but optional:
- an explicit diff range or base commit
- focused files, risks, or validation commands
- relevant review feedback from an earlier pass

## Preconditions
Start from the pasted summary and repository. No prior conversation or active workspace selection is needed.

- Resolve the first **Shape artifacts** path from the repository root as the Implementation Plan, even if absent from the diff. Check it against the configured root and plan filename. Never substitute a different active feature or a default filename.
- Match the stated Iteration and task numbers to `## Execution Order`. For unnumbered tasks, count from one within the Iteration, including checked tasks. An unchecked task may be awaiting acceptance.
- Resolve each additional repository-root-relative path and inspect the artifact changes. Follow the plan's specification inputs and relevant supporting references.
- Inspect the actual staged, unstaged and relevant untracked changes, or the explicitly requested diff range, together with surrounding code. Check for unrelated changes and differences between the summary and the implementation.
- If the summary, paths, task mapping or reviewable changes are missing or ambiguous, explain the gap and ask for the specific missing context. Never silently substitute another scope.

## Behavior
Review the implementation against the selected tasks, iteration intent, repository guidance, and relevant behavior in the surrounding code. Prioritize defects that are introduced by the reviewed changes and that have a concrete impact.

Run relevant checks only when they preserve the read-only boundary. Report a failed check as a finding only when its failure is attributable to the reviewed changes.

Use these priorities:
- `P1`: a correctness, security, data-loss, or availability defect that should block acceptance
- `P2`: a significant defect or missed requirement that should be fixed before acceptance
- `P3`: a lower-risk issue that improves reliability, maintainability, or edge-case handling

For every finding:
- report it as a bullet whose first text is the priority in brackets, for example: `- [P1] Rejects valid requests when ...`
- include a precise file and line reference when one exists
- explain the triggering condition and concrete impact
- keep the finding limited to an actionable issue introduced by, or materially exposed in, the reviewed changes

Do not report praise, general summaries, hypothetical concerns without evidence, style preferences without a material effect, or issues that predate the implementation unless the user asks for a broader review.

## Workflow Boundary Rules

- YOU MUST treat this as a read-only assessment.
- YOU MUST NOT modify code, workflow artifacts, task checkboxes, statuses, or workspace state.
- YOU MUST NOT approve the implementation, mark tasks done, create a commit, or advance the workflow.
- YOU MUST NOT treat an absence of findings as approval from the user.
- YOU MUST surface an unclear or contaminated review boundary rather than attributing unrelated changes to the selected tasks.

This skill provides an independent assessment. The user decides whether to request revisions, approve the implementation, or authorize commits.

## Artifact Rules
Read the Implementation Plan referenced by the Implementation Summary, especially:
- `## Specification Inputs` when present and `## Objective`
- `## Iterations`
- `## Execution Order`
- `## Important Decisions`
- `## Relevant Files`

Check the diff against the resolved requirements and design, including information supplied directly through the plan. Consult relevant repository guidance and validation results.

This skill must not create or update any Shape artifact.

## Outputs
This skill should produce:
- a `## Findings` section containing only actionable findings, each as a `[P1]`, `[P2]`, or `[P3]` bullet
- `No issues found.` only after a complete review with no actionable findings
- a brief note when review context or scope is incomplete
- a clear statement that no code or workflow state was changed

## Completion Signals
This skill is complete when:
- the review scope is grounded in the Implementation Summary, referenced tasks, and available diff
- each reported issue has an appropriate priority, location, trigger, and impact
- no findings are reported when no actionable issue is supported by the evidence
- no code, artifact, approval, or commit state was changed

## Guardrails
- YOU MUST NOT report a finding without evidence in the reviewed code or its execution context
- YOU MUST NOT use priorities other than `P1`, `P2`, and `P3`
- YOU MUST NOT begin a finding bullet with anything other than its bracketed priority
- YOU MUST NOT conflate review findings with approval from the user or workflow progress
- YOU MUST NOT modify the working tree as part of the review

## Likely Next Step
Usually suggest:
- address reported findings through the same `implement tasks` revision loop
- if no issues are found, let the user decide whether to approve the implementation

Do not proceed to revision, approval, commit, or another Shape workflow step without explicit instruction from the user. End a completed review with the findings or outcome when no input is needed. If review context is missing, ask for the specific missing item on the last line.

## Follow-up Questions

- When a follow-up is needed, put one question in its own final paragraph after any summary, findings, checks, or links. Do the same when pausing for input.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

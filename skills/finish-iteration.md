# finish iteration

## Purpose
Validate an `approved` Iteration and transition it to `done` in the Implementation Plan once its tasks are completed, explicitly approved, and committed where needed.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence.

Use the plan's objective, acceptance criteria and supporting references together with the selected approved specifications and their approved updates. Pause dependent work if required inputs are missing, inaccessible, inconsistent or still awaiting approval.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to close an `approved` Iteration whose tasks are completed, confirm that the iteration objective was actually met, or transition the Iteration to `done` in the Implementation Plan after its accepted changes have been committed.

Typical triggers:
- “finish iteration”
- “close this iteration”
- “mark the iteration done”
- “validate the approved iteration”
- “is this iteration ready to close?”

## Inputs
Expected inputs:
- active feature reference or resolved feature folder
- active Iteration or selected Iteration in `03-implementation-plan.md`
- completed approved work for that Iteration, committed where needed

Helpful but optional:
- specific iteration objective to validate against
- recent implementation decisions that affect iteration closure
- known follow-up work for the next iteration

## Preconditions
Before finishing an Iteration:
- resolve the active feature and locate `03-implementation-plan.md`
- identify the selected Iteration, defaulting to the approved Iteration with completed tasks when the context is clear
- verify that the Iteration is currently `approved`
- verify that the Iteration tasks are completed
- verify that accepted changes are committed, subject to the exception for the final tasks below
- inspect whether the iteration objective appears satisfied

This skill should close only validated Iterations.
Keep the Iteration open if it is still `draft`, tasks remain open or any earlier checkpoint is uncommitted.

### Closure with related changes

- YOU MUST validate the Iteration and obtain explicit closure approval even when the user has accepted all tasks.
- If codebase changes remain, use the single proposal in `implement tasks` for both commits. YOU MUST commit the codebase first. On failure, stop before changing either closure status.
- Mark the Iteration `done` in both plan sections. If all Iterations are now complete and the user explicitly approved Feature closure, apply `finish feature` before the artifact commit.
- Include all accepted changes in one artifact commit. If Feature closure is blocked, keep the plan `approved` and persist Iteration closure. If the artifact commit fails, report it as pending and retain any successful codebase commit.

## Behavior
Validate the selected iteration against its intended objective and task completion state.

During Iteration validation:
- summarize the delivered outcome against the objective, acceptance criteria and technical expectations
- show how the developer can exercise the running software and what to expect. If impractical, explain why and present the alternative evidence for assessment
- distinguish observed results, automated checks and anything still unverified. Keep the Iteration open if validation fails
- use the existing closure decision for human acceptance. Completed tasks and passing tests alone cannot grant it. Do not require a separate manual test or approval step
- confirm the task list reflects completed approved work
- surface any remaining gap instead of forcing closure
- keep the iteration boundary explicit so the next iteration starts from a clean state

If iteration completion changes what future work should focus on:
- refresh `## Relevant Files` to keep fresh-session pickup useful
- keep the section selective and forward-looking rather than historical

## Workflow Boundary Rules

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- If explicit approval is still missing, YOU MUST pause for the user's review before changing an Iteration from `approved` to `done`.
- YOU MUST NOT mark an Iteration `done` unless the user explicitly approves closing that Iteration.
- Follow the closure procedure above. Include final task updates and any explicitly approved, validated Feature closure at this checkpoint.
- Combine related accepted artifact changes in one commit. Exclude anything still awaiting approval or validation. Never delay a checkpoint or ask extra questions just to combine changes.
- YOU MUST NOT commit without explicit user consent for the current scope. Inspect the scoped diff and preserve unrelated work.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Use a short subject for the accepted outcome, e.g. `shape: iteration 1 done` or `shape: feature done` with Feature closure. Put extra context in the body.
- On failure, report what remains pending. Never rewrite history or depend on branch or push status.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- YOU MUST NOT proceed to planning the next Iteration, finishing the feature, or any other next Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
Update only the Implementation Plan in `03-implementation-plan.md`.

Work against these sections:
- `## Iterations`
- `## Execution Order`
- `## Relevant Files`
- `## Notes`

Apply these rules:
- Iteration completion requires accepted tasks and committed changes, subject to the closure procedure above
- the Iteration status in `## Iterations` should change from `approved` to `done` only after validated completion
- the corresponding Iteration line in `## Execution Order` should already reflect completed tasks before closure
- `## Relevant Files` may be pruned or refreshed when iteration completion changes what is useful for subsequent iterations

This skill may:
- transition the selected Iteration from `approved` to `done` in `## Iterations`
- ensure Iteration state is reflected consistently in the Implementation Plan
- refresh `## Relevant Files` for upcoming execution
- add a short note when it clarifies what the next iteration should pick up

This skill must not:
- mark an Iteration `done` while tasks are still open
- close an Iteration that has not yet reached `approved`
- close an Iteration with uncommitted changes outside the closure procedure above
- use iteration closure to hide incomplete work
- mark the plan `done` outside `finish feature`

## Outputs
This skill should produce:
- a validated Iteration transitioned to `done` in the Implementation Plan
- any helpful `## Relevant Files` or note updates for the next iteration
- a repository state that is ready to be committed as the iteration-completion checkpoint
- a proposed commit message when the accepted iteration-closure state is suitable for checkpointing
- a clear likely next step

## Completion Signals
This skill is complete when:
- the developer has accepted the outcome against the Iteration's objective and acceptance criteria
- the Iteration is `done` in both plan sections after task acceptance and any required codebase commit
- the Implementation Plan reflects the closed Iteration clearly
- the accepted changes are committed, either alone or with related changes at the same checkpoint
- the next likely workflow action is stated plainly

## Guardrails
- YOU MUST NOT close an Iteration with open tasks
- YOU MUST verify the required codebase commits before marking the Iteration `done`
- YOU MUST NOT use iteration closure as a shortcut for unresolved review or approval state
- YOU MUST NOT leave the next execution step implicit once an iteration is closed
- YOU MUST NOT mark implementation done unless all Iterations are `done` and validated

## Likely Next Step
Usually suggest one of:
- `plan iteration` for the next `draft` Iteration
- `finish feature` if all Iterations are now `done` and validated and the Feature is still open
- `update implementation plan` if iteration completion exposed a needed execution reshaping

Prefer `plan iteration` when more Iterations remain and the next one is still `draft`, the commit boundary is resolved, and the user explicitly approves proceeding.

## Follow-up Questions

- When a follow-up is needed, end the reply with one question in its own paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

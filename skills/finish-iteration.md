# finish iteration

## Purpose
Validate an `approved` Iteration and transition it to `done` in the Implementation Plan once its tasks are completed, explicitly approved, and committed where needed.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence.

Use the plan's objective, acceptance criteria and supporting references together with the selected approved specifications and their approved updates. Pause dependent work if required inputs are missing, inaccessible, inconsistent or still awaiting approval.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to close an `approved` Iteration whose tasks are completed, confirm that the iteration objective was actually met, or transition the Iteration to `done` in the Implementation Plan after its approved batches have been committed where needed.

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
- verify that any approved batches for the Iteration that should be committed have already been committed, subject to the final-batch procedure below
- inspect whether the iteration objective appears satisfied

This skill should close only validated Iterations.
If the Iteration is still `draft`, if tasks remain open, or if approved work that should be committed is still uncommitted, surface that clearly instead of marking the Iteration `done`.

### Closure with the final batch

When the user explicitly approves closure and the final approved batch is the only pending checkpoint, validate the Iteration and verify that all its tasks are complete. If both codebase and Shape changes remain, use the `implement batch` commit proposal for both. Propose the codebase commit first and the Shape commit second, with closure listed in the Shape commit's scope. Wait for the codebase commit to succeed before marking the Iteration `done`. The Shape commit then records the final batch's artifact updates and Iteration closure together. When the final batch is already committed and only closure changes remain, propose a single commit with a subject that identifies the Shape artifact change. Use `shape:` when it fits repository conventions.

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

The agent may help validate and update the plan. The final-batch procedure still requires explicit approval of closure and a successful codebase commit before the Iteration status changes.

## Workflow Boundary Rules

- If explicit approval is still missing, YOU MUST pause for the user's review before changing an Iteration from `approved` to `done`.
- YOU MUST NOT mark an Iteration `done` unless the user explicitly approves closing that Iteration.
- Review the accepted Iteration closure diff. When commit consent is still needed, YOU MUST report the new status and propose each commit with its subject and scope in the same reply. End with one yes/no question asking whether to create the proposed commit or commits.
- Create and report the scoped commit or commits only when the user explicitly authorizes committing the current changes, including consent already given for the final-batch proposal. Approval of the status change alone leaves commit consent pending.
- After the commit boundary is resolved, YOU MUST ask whether to proceed to the next Shape workflow step.
- YOU MUST NOT proceed to planning the next Iteration, finishing the feature, or any other next Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
Update only the Implementation Plan in `03-implementation-plan.md`.

Work against these sections:
- `## Iterations`
- `## Execution Order`
- `## Relevant Files`
- `## Notes`

Apply these rules:
- Iteration completion requires completed tasks and committed approved batches, with the final batch's Shape changes allowed in the closure commit as described above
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
- close an Iteration with uncommitted approved batch work outside the final-batch procedure above
- use iteration closure to hide incomplete work
- mark the whole implementation done unless all Iterations are `done`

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
- the Iteration is transitioned from `approved` to `done` only after task completion and commit boundaries are satisfied
- the Implementation Plan reflects the closed Iteration clearly
- the iteration-closure state is ready to be committed before the workflow moves on
- the accepted checkpoint is clear enough that the agent can propose a commit cleanly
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
- `finish feature` if all Iterations are now `done` and validated
- `update implementation plan` if iteration completion exposed a needed execution reshaping

Prefer `plan iteration` when more Iterations remain and the next one is still `draft`, the commit boundary is resolved, and the user explicitly approves proceeding.

## Follow-up Questions

- When a follow-up is needed, end the reply with one question in its own paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

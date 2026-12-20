# plan iteration

## Purpose
Prepare a selected `draft` Iteration for execution by proposing tasks and recording the scope, sequencing, and decisions the user approves.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence.

Use the plan's objective, acceptance criteria and supporting references together with the selected approved specifications and their approved updates. Pause dependent work if required inputs are missing, inaccessible, inconsistent or still awaiting approval.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to refine a `draft` Iteration for execution, break one iteration into implementation tasks, or make the next Iteration `approved` for the user to select tasks.

Typical triggers:
- “plan iteration”
- “break down the next iteration”
- “refine this iteration into tasks”
- “approve the iteration for execution”
- “add tasks for the next iteration”

## Inputs
Expected inputs:
- active feature reference or resolved feature folder
- approved Implementation Plan in `03-implementation-plan.md`
- selected Iteration, or permission to default to the next unfinished Iteration

Helpful but optional:
- constraints on review size or execution order
- known code areas likely to be touched first
- recent implementation learnings that affect task breakdown

## Preconditions
Before preparing an Iteration:
- resolve the active feature and locate `03-implementation-plan.md`
- inspect the current Iterations and execution order
- identify the selected Iteration, defaulting to the next unfinished one when appropriate
- confirm the Iteration is still `draft` and not already fully broken down

In a fresh execution session, this skill should normally begin after `pick up feature` unless the active feature is already unambiguous.

## Behavior
Refine one selected Iteration into a reviewable iteration execution proposal.

During refinement:
- keep the iteration within practical agent context limits
- break iteration implementation into tasks granular enough for execution and review
- map tasks to the Iteration goal and acceptance criteria using the resolved requirements and design
- check that the tasks together deliver an outcome the developer can evaluate in running software without a later Iteration. Individual tasks only need to be reviewable
- clarify the action and expected result, or why runtime evaluation is impractical and what evidence the developer can assess instead. Resolve gaps in the proposed criteria with the user before approval
- avoid turning one Iteration into a full feature plan rewrite
- identify decisions or clarifications that should be preserved in `## Important Decisions` before execution begins

Plan the scope with the user:
- default to the next unfinished Iteration unless the user chose a different one
- propose a task breakdown the user can adjust
- propose any `## Important Decisions` additions the user should approve before execution
- give tasks stable numbers within the Iteration so the user can select them individually or together

This skill should reinforce Shape’s execution discipline:
- each new iteration should normally begin in a fresh agent session
- the next likely step after iteration preparation is selecting one or more tasks
- approved planning transitions the selected Iteration from `draft` to `approved`
- Implementation Plan status does not change merely because an Iteration was approved

The agent may propose task breakdowns and pre-execution decisions, but should not silently over-expand scope or reorder execution without confirmation from the user when the change is material.

Only after the user approves the planning changes should this skill record the agreed tasks, transition the selected Iteration from `draft` to `approved`, and apply any agreed `## Important Decisions` updates in the Implementation Plan.
It must not proceed to implementation without explicit approval.

## Workflow Boundary Rules

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- If explicit approval is still missing, YOU MUST pause for the user's review before changing an Iteration from `draft` to `approved`.
- YOU MUST NOT transition an Iteration to `approved` unless the user explicitly approves the task breakdown and related planning changes.
- When preparing the initial Iteration alongside plan approval, check the plan is approved and the user has separately accepted the tasks and decisions. Include both changes before committing. Finish this checkpoint before implementation.
- Combine related accepted artifact changes in one commit. Exclude anything still awaiting approval or validation. Never delay a checkpoint or ask extra questions just to combine changes.
- YOU MUST NOT commit without explicit user consent for the current scope. Inspect the scoped diff and preserve unrelated work.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Use a short subject for the accepted outcome, e.g. `shape: plan iteration 1`. Put extra context in the body.
- On failure, report what remains pending. Never rewrite history or depend on branch or push status.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- YOU MUST NOT proceed to `implement tasks` or any other next Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
Update only the Implementation Plan in `03-implementation-plan.md`.

Work against these sections:
- `## Iterations` for the selected Iteration's goal and acceptance criteria
- `## Execution Order`
- `## Important Decisions`
- `## Relevant Files`
- `## Notes`

Apply these rules:
- Iteration status is maintained explicitly in `## Iterations`
- tasks belong under the selected Iteration in `## Execution Order`
- tasks are appended continuously during execution planning
- `## Relevant Files` may be refreshed to support fresh-session pickup for the prepared iteration
- `## Iterations` should remain the high-level structure and should not be replaced by task detail

This skill may:
- record agreed clarifications to the selected Iteration's acceptance criteria without expanding its scope
- add implementation tasks beneath the selected Iteration
- transition the selected Iteration from `draft` to `approved` after explicit approval
- add agreed pre-execution entries to `## Important Decisions`
- clarify Iteration sequencing in `## Execution Order`
- refresh `## Relevant Files` for the upcoming Iteration
- add notes that help the next execution step stay obvious

This skill must not:
- mark tasks or Iterations done
- move an Iteration to `done`
- preselect tasks for execution
- prepare multiple Iterations at once
- let the task list grow so large that the iteration stops fitting a focused session
- record unapproved planning decisions as if they were already accepted

## Outputs
This skill should produce:
- a selected Iteration with executable implementation tasks in `## Execution Order`
- a selected Iteration transitioned to `approved` after approved planning
- any agreed pre-execution decisions recorded in `## Important Decisions`
- any helpful `## Relevant Files` updates for the upcoming execution context
- a repository state that is ready to be committed once the user accepts the planning changes for the Iteration
- a proposed commit message when the accepted iteration-planning state is suitable for checkpointing
- a clear likely next step

## Completion Signals
This skill is complete when:
- one selected `draft` Iteration has a bounded, execution-ready task list for its iteration
- that selected Iteration is clearly in `approved` state after approval
- individual tasks support focused code review
- the iteration still fits practical agent context limits
- the accepted changes are committed, either alone or with related changes at the same checkpoint
- the next likely workflow step is stated plainly

## Guardrails
- Do not refine an iteration so broadly that it no longer fits a fresh focused session
- Do not treat task drafting as task completion
- Do not reorder major execution structure without surfacing that to the user
- YOU MUST NOT proceed to the next workflow step without explicit approval

## Likely Next Step
Usually suggest:
- continue `plan iteration` if the breakdown is still too broad or unclear
- `implement tasks` once planning is approved and committed and the user explicitly authorizes execution
- `update implementation plan` if the plan no longer reflects the accepted inputs

## Follow-up Questions

- When asking the user to select tasks for implementation, YOU MUST end the question with this exact text, including the final question mark.

> (you can select one or more tasks to implement and review together)?

- When a follow-up is needed, put one question in the final paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

# update implementation plan

## Purpose
Update the live Implementation Plan for approved Specification Updates or changes to requirements, design or supporting information captured through the plan.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence. Resolve structural gaps before dependent work.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to revise information captured through the plan, propagate approved Specification Updates, add Iterations, or adjust `draft` or `approved` Iterations before the affected work has started.

Typical triggers:
- “update implementation plan”
- “propagate this approved update into the plan”
- “reflect the new design update in execution planning”
- “adjust the plan for this approved spec change”
- “add iterations for the approved update”

## Inputs
Expected inputs:
- active feature reference or resolved feature folder
- approved Implementation Plan in `03-implementation-plan.md`
- approved Specification Updates or proposed changes to the plan’s own inputs

Helpful but optional:
- the specific approved update to propagate
- known affected Iterations
- implementation constraints already discovered during execution

## Preconditions
Before updating the Implementation Plan:
- resolve the approved plan, its supporting references and selected specifications
- check selected baselines and applicable approved updates. Route changes to those baselines through their update skills first
- inspect current plan status and Iteration state
- identify whether the affected work is still `draft`, already `approved`, or already `done`

## Behavior
- For requirements or design supplied through the plan, propose the revised information or supporting links directly. No standalone Specification Update is required for an omitted specification.
- Explain the impact of changed supporting material. Resolve conflicts and obtain explicit approval of the plan changes before relying on them. Never silently adopt revisions.
- If the change conflicts with existing tasks, surface the conflict before dependent execution.

When the change affects execution:
- add new Iterations if new work is required
- adjust existing `draft` or `approved` Iterations when their scope or ordering must change before execution starts
- for each added or revised Iteration, preserve an outcome the developer can evaluate in running software. Update the acceptance criteria with the action and expected result, or explain why alternative evidence is needed and what to inspect
- keep the execution model small, explicit, and reviewable

Respect Shape’s execution boundaries:
- `done` Iterations should not be rewritten
- preserve started `approved` Iterations, including work still awaiting review
- implementation tasks should not be rewritten by this skill
- downstream propagation should remain explicit rather than implied

If a change affects work that has already started:
- surface the conflict clearly
- prefer adding new Iterations or notes that account for the changed iteration direction
- avoid silently reinterpreting already executed or active work

The agent may propose execution reshaping, but should not silently decide how to absorb significant trade-offs without confirmation from the user.

## Workflow Boundary Rules

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- If explicit approval is still missing, YOU MUST pause for the user's review before treating Implementation Plan propagation changes as accepted.
- YOU MUST NOT apply accepted execution-shape changes, new Iterations, or revised Iteration descriptions as final unless the user explicitly approves them.
- Include related approved Specification Updates and accepted plan changes together when propagation is explicitly authorized. Keep unapproved proposals out of the checkpoint.
- Combine related accepted artifact changes in one commit. Exclude anything still awaiting approval or validation. Never delay a checkpoint or ask extra questions just to combine changes.
- YOU MUST NOT commit without explicit user consent for the current scope. Inspect the scoped diff and preserve unrelated work.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Use a short subject for the accepted outcome, e.g. `shape: update plan`. Put extra context in the body.
- On failure, report what remains pending. Never rewrite history or depend on branch or push status.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- YOU MUST NOT proceed to Iteration approval, task implementation, or any other next Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
Update only the Implementation Plan in `03-implementation-plan.md`.

Work against these sections:
- `## Objective`, including requirements, design and supporting references
- `## Iterations`
- `## Execution Order`
- `## Relevant Files`
- `## Notes`

Apply these rules:
- the Implementation Plan is updated inline rather than through append-only updates
- only approved Updates to selected specifications are effective for propagation
- new Iterations may be appended during implementation
- only `draft` Iterations or `approved` Iterations whose execution has not started may be updated
- preserve all tasks and all started or completed Iterations
- `## Relevant Files` may be refreshed when upcoming execution areas changed

This skill may:
- revise plan-level requirements, design or supporting references under `## Objective`
- append new `draft` Iterations
- update existing `draft` or not-yet-started `approved` Iteration descriptions
- adjust execution order for work that has not started
- refresh `## Relevant Files` to reflect upcoming execution reality
- add clarifying notes when propagation creates constraints or sequencing implications

This skill must not:
- modify Implementation Tasks under `## Execution Order`
- mark Iterations or tasks done
- rewrite `done` or already-started `approved` Iterations as if no work has happened
- treat draft upstream updates as effective

## Outputs
This skill should produce:
- an updated Implementation Plan reflecting the accepted changes
- any new or revised `draft` or not-yet-started `approved` Iterations needed for execution
- surfaced warnings when propagation is constrained by already-started or `done` work
- a repository state that is ready to be committed as the planning-update checkpoint
- a proposed commit message when the accepted planning update is suitable for checkpointing
- a clear likely next step

## Completion Signals
This skill is complete when:
- the Implementation Plan reflects the accepted inputs and their impact
- any new work is visible through Iterations rather than implied in prose alone
- protected boundaries around already-started work, `done` work, and tasks were preserved
- any propagation constraints are surfaced clearly
- the accepted changes are committed, either alone or with related changes at the same checkpoint
- the next likely workflow step is stated plainly

## Guardrails
- Do not propagate draft Product Specification or Technical Specification updates as if they were effective
- Do not rewrite Implementation Tasks through this skill
- Do not silently reinterpret closed or already-started Iterations
- Do not use `## Relevant Files` as a substitute for actual iteration or Iteration updates when execution shape changed
- Do not hide conflicts between proposed changes and already-started work
- YOU MUST NOT proceed to the next workflow step without explicit approval

## Likely Next Step
Usually suggest:
- `plan iteration` if the updated plan now has a clear next `draft` Iteration
- continue `update implementation plan` if propagation impact is still being resolved
- `update technical specification` or `update product specification` if a selected baseline needs an update

Prefer `plan iteration` once the updated plan has a clear next `draft` Iteration to refine, the commit boundary is resolved, and the user explicitly approves proceeding.

## Follow-up Questions

- When a follow-up is needed, end the reply with one question in its own paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

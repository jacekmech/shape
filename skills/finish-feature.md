# finish feature

## Purpose
Conclude implementation for the active feature after all Iterations are `done` and validated by verifying repository cleanliness for completion, marking the Implementation Plan as `done`, clearing the active workspace feature context, and making the completed state explicit.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence.

Use the plan's objective, acceptance criteria and supporting references together with the selected approved specifications and their approved updates. Pause dependent work if required inputs are missing, inaccessible, inconsistent or still awaiting approval.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to finish the feature, close the Implementation Plan after all iteration work is complete, or confirm that implementation has actually reached the `done` state.

Typical triggers:
- “finish feature”
- “finalize implementation”
- “mark the plan done”
- “close out this feature implementation”
- “is implementation complete?”

## Inputs
Expected inputs:
- active feature reference or resolved feature folder
- completed Implementation Plan in `03-implementation-plan.md`

Helpful but optional:
- confirmation that the final iteration was just validated
- any final notes about follow-up work outside the current feature scope
- local workspace state in `.shape/workspace.json` when available

## Preconditions
Before finishing implementation:
- resolve the active feature or the supplied plan path when resuming an uncommitted closure
- verify that all Iterations are marked `done`
- verify that Iteration validation is complete
- verify that the Implementation Plan reflects full execution progress
- check selected specifications for unresolved draft Updates and verify the delivered result against the plan and its supporting information
- confirm all earlier checkpoints are committed and no implementation, review or approval remains open
- check repository cleanliness, allowing only accepted changes at the current checkpoint, including final task updates and validated Iteration closure

When planning a combined commit, check eligibility against the proposed final Iteration closure. YOU MUST NOT close the Feature until any required codebase commit succeeds and all Iterations are actually `done`.

If closure is blocked, explain why. Leave the plan and active feature open and proceed with any eligible earlier changes within the authorized scope.

## Behavior
Validate overall implementation completion and close the Implementation Plan.

During completion:
- confirm all Iterations are `done` and validated
- confirm the plan status should now move to `done`
- treat the Implementation Plan as the canonical feature-completion artifact
- confirm unresolved draft updates are either absent or explicitly surfaced as blockers
- clear `.shape/workspace.json` so `activeFeature` becomes `null` after completion is accepted
- check cleanliness again after the final artifact commit. If that commit fails, report the plan path and pending changes without repeating successful commits
- surface any residual structural warning rather than silently closing an incomplete plan
- keep the final state compact and clear

The agent may help verify completion and update the artifact, but should not silently finalize implementation if meaningful execution work is still unresolved.

## Workflow Boundary Rules

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- If explicit approval is still missing, YOU MUST pause for the user's review before changing the Implementation Plan to `done` or clearing the active feature.
- YOU MUST NOT mark the Implementation Plan `done` unless the user explicitly approves feature completion.
- YOU MUST NOT clear `.shape/workspace.json` for the feature unless the user explicitly approves feature completion.
- Combine final Iteration closure and Feature closure when both are validated and explicitly approved. Include pending accepted task updates at the same checkpoint. Keep local workspace state out of Git.
- Combine related accepted artifact changes in one commit. Exclude anything still awaiting approval or validation. Never delay a checkpoint or ask extra questions just to combine changes.
- YOU MUST NOT commit without explicit user consent for the current scope. Inspect the scoped diff and preserve unrelated work.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Use a short subject for the accepted outcome, e.g. `shape: feature done`. Put extra context in the body.
- On failure, report what remains pending. Never rewrite history or depend on branch or push status.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- YOU MUST NOT start another Shape workflow action unless the user explicitly approves proceeding.

## Artifact Rules
Update the Implementation Plan in `03-implementation-plan.md` and `.shape/workspace.json` when available.

Work against these sections:
- `## Header`
- `## Iterations`
- `## Notes`

Apply these rules:
- implementation ends when all Iterations are `done` and validated
- the Implementation Plan status is set to `done` only at that point
- the Implementation Plan is the canonical artifact for feature completion state
- the plan should reflect full progress at completion
- unresolved draft Specification Updates should block clean completion until the user explicitly decides how to handle them
- repository cleanliness is part of the completion check, not a side note
- finishing implementation does not rewrite upstream Product Specification or Technical Specification artifacts
- after clean completion, `.shape/workspace.json` should set `activeFeature` to `null` so the workspace no longer points at a completed feature by default

This skill may:
- set plan status to `done`
- set `.shape/workspace.json` `activeFeature` to `null`
- add a short completion note when it clarifies that implementation is finished
- surface any remaining mismatch if completion is not yet justified

This skill must not:
- mark the plan `done` while any Iteration remains unfinished
- clear the active workspace feature before the feature is actually completed
- ignore unresolved draft updates that keep completion ambiguous
- hide unfinished review, approval, or commit boundaries
- claim completion while repository state is still not clean enough to support a completion checkpoint
- use finalization to compensate for stale or inaccurate plan state
- reopen `done` Iterations as part of completion unless a real inconsistency must be surfaced first

## Outputs
This skill should produce:
- an Implementation Plan marked `done`
- workspace state with `activeFeature` cleared to `null` when workspace state exists
- confirmation that repository state is clean enough for final completion
- a proposed commit message when the accepted feature-completion state is suitable for checkpointing
- a clear statement that implementation is complete, or a clear warning if it is not yet justified
- a clear likely next step

## Completion Signals
This skill is complete when:
- all Iterations are `done` and validated
- the Implementation Plan status is correctly set to `done`
- `.shape/workspace.json` no longer points to the completed feature when local workspace state is available
- repository state is confirmed clean enough for final completion
- the final artifact commit succeeded and the repository is clean
- the finished implementation state is explicit and not ambiguous
- the next likely workflow action is stated plainly

## Guardrails
- YOU MUST NOT mark implementation done with unfinished Iterations
- YOU MUST NOT ignore unresolved implementation, review, approval, or commit boundaries
- YOU MUST NOT use finalization to paper over inaccurate plan state
- YOU MUST NOT confuse “mostly complete” with `done`
- YOU MUST NOT end without stating whether implementation is truly complete

## Likely Next Step
Usually suggest one of:
- `show status` if the user wants a final workflow snapshot
- `pick up feature` only if the user intends to inspect the completed feature again in a later session

Once implementation is finalized and the commit boundary is resolved, offer `show status` if a final workflow snapshot would serve the user's request. Otherwise, end with the completion outcome.

## Follow-up Questions

- When a follow-up is needed, end the reply with one question in its own paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

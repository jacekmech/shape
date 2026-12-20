# implement tasks

## Purpose
Implement one or more tasks the user selects from an approved Iteration. Keep the same scope through review, revision, explicit acceptance and commit.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence.

Use the plan's objective, acceptance criteria and supporting references together with the selected approved specifications and their approved updates. Pause dependent work if required inputs are missing, inaccessible, inconsistent or still awaiting approval.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill to implement selected tasks or continue review, revision, approval or commit handling for the current implementation.

Typical triggers:
- “Implement the next task.”
- “Implement tasks 2 and 3.”
- “Implement the remaining tasks in the current Iteration.”
- “Revise the current implementation based on review findings.”

## Inputs
- Active feature, approved Implementation Plan and approved Iteration
- The user's task selection and execution constraints
- For revisions, the current changes, selected tasks and relevant review findings
- Repository guidance and applicable validation commands

## Preconditions
- Resolve the plan and match the Iteration and task numbers to `## Execution Order`. Use explicit numbers when present, otherwise count tasks from one within the Iteration, including completed tasks.
- For “next”, use the first unchecked task in plan order. For “remaining”, use all unchecked tasks in the current Iteration. For explicit numbers, use exactly those tasks.
- Check for work awaiting review, revision, acceptance or commit before starting new tasks. Resume unfinished work within its scope. If all tasks are complete and committed, offer `finish iteration`.
- If the selection is ambiguous, includes completed or unknown tasks, or has unmet dependencies, explain the issue and clarify the scope. Never silently choose, drop, reorder or add tasks.
- An unambiguous instruction to implement the selected tasks authorizes execution. Planning approval alone does not.

## Task selection
When asking the user to select tasks, show the available tasks with their numbers. YOU MUST end the question with this exact text, including the final question mark.

> (you can select one or more tasks to implement and review together)?

Ask which tasks to implement or propose a specific selection. A follow-up can read as follows.

> Shall I proceed with Task 1.2 (you can select one or more tasks to implement and review together)?

Keep the selection small enough for a focused review. All selected tasks share one implementation, review, revision, acceptance and commit cycle.

## Behavior
- Implement only the selected tasks. Follow repository guidance, run relevant checks and report results and limitations.
- Surface issues outside scope. Suggest an appropriate specification or plan update without starting it.
- Update `## Relevant Files` and `## Important Decisions` as needed for subsequent work. Keep task checkboxes unchanged until acceptance.
- Provide the Implementation Summary and pause for user review. Explain the task-to-diff mapping, decisions and risks when useful.
- For optional independent review, the user can paste the summary into a fresh session with access to the same working tree. YOU MUST NOT present same-session assistance as independent review.
- On revision, recover the original scope from the plan, changes and supplied context. Clarify any uncertainty before editing. Address applicable findings, repeat relevant checks and refresh the summary. Never treat a review result as acceptance.

### Implementation Summary

After implementation and each revision, end the report with a short, self-contained `## Implementation Summary`. A developer must be able to paste it into a fresh session with another coding agent.

1. Under **Implemented**, give a few brief outcome bullets.
2. Name the implemented task numbers and their Iteration in one sentence.
3. Under **Shape artifacts**, list the Implementation Plan first, even if unchanged. Then list every other Shape artifact modified during this implementation, including supporting documents. Check the scoped diff and new files across revisions.
4. Close with the current implementation and approval state. Distinguish work awaiting review, under revision, awaiting approval, approved but awaiting commit, and committed.

YOU MUST display each complete repository-root-relative path as literal text in backticks. Use the actual configured root, feature folder and filenames. Never shorten paths, omit directories, use absolute paths or rely on links or conversation history. Links may be additional.

Example with a custom root and plan filename:

```markdown
## Implementation Summary

**Implemented**
- Added configurable retries and exponential backoff for ingestion failures.

Implemented tasks 2 and 3 from Iteration 1.

**Shape artifacts**
- `engineering/features/ingestion-retry/delivery.md`
- `engineering/features/ingestion-retry/retry-examples.md`

The implementation is ready for review and approval.
```

Keep checks, detailed explanations and requests outside the summary. Avoid repeating it elsewhere in the reply. When ready, ask “Do you approve the implementation of the selected tasks?” in a separate final paragraph.

### Acceptance

Only after explicit approval, check the selected tasks in `## Execution Order`. Report the work as approved but awaiting commit until the required commits succeed. Leave plan and Iteration statuses unchanged unless a separate closure is explicitly approved and validated.

### Commit proposal and execution

Use the configured feature root and resolved feature folder paths to identify Shape artifacts. Files inside Shape feature folders are Shape artifacts. All other files are non-Shape changes, including code, tests, configuration, and documentation outside those folders.

- After marking accepted tasks done, review the scoped diff and determine which closure changes qualify below. Combine related accepted artifact changes in one commit.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- If the approved scope contains both kinds of changes, YOU MUST keep two commits in the sequence. When proposing them, list the codebase commit first and the Shape artifact commit second, with a subject and scope for each. One consent question covers both in that order. If only one kind of change remains to commit, propose one commit.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Use a short subject for the accepted outcome, e.g. `shape: iteration 1 task 1 done`, `shape: iteration 1 tasks 2-4 done` or `shape: iteration 1 tasks 2, 4 done`. Put extra context in the body.
- Spell out `iteration` and `task` or `tasks` and use the actual numbers. Reserve ranges for consecutive tasks. When closure is included, prefer `shape: iteration 1 done` or `shape: feature done` as applicable. Codebase commits follow repository conventions.
- YOU MUST NOT commit without explicit user consent for the current scope. Acceptance alone leaves commit consent pending.
- If the user already explicitly authorized the scoped commit or commits, proceed and report the result.
- Inspect what will enter each commit. Keep both commits scoped to the approved changes and surface any unrelated staged or unstaged changes before committing. Preserve those unrelated changes.
- If all tasks are accepted and the user explicitly approves Iteration closure, apply the checks in `finish iteration`. For the last Iteration, also check `finish feature` if the user separately approves Feature closure. Include eligible closures in the proposed artifact scope, even when only artifact changes remain.
- YOU MUST wait for any required codebase commit to succeed before marking the Iteration `done`. YOU MUST NOT close the Feature without separate explicit approval and validation through `finish feature`. Commit the accepted task updates and validated closures together.
- If a later action lacks approval or fails validation, leave it open and persist the accepted progress without waiting or asking extra questions to combine changes. Propose the revised scope if existing consent does not cover it.
- Never amend, rebase or consolidate earlier commits. Ignore branch and push status.
- If either commit fails, report what succeeded and what remains. If the codebase commit succeeded, retain it and resume from the pending Shape commit. Report the implementation as `committed` only when all required commits have succeeded.

## Workflow Boundary Rules

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- YOU MUST pause for review after implementation and each revision.
- YOU MUST NOT check tasks without explicit user acceptance or commit without explicit consent for the current changes.
- YOU MUST resolve the commit boundary before starting any further tasks or workflow operation, subject to the explicitly authorized closures above. The user may commit directly or ask the agent to commit.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- YOU MUST NOT proceed to the next Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
- Keep the scope tied to individual tasks in `## Execution Order`. Do not introduce a separate plan entry for the selection.
- Keep `## Relevant Files` selective and record material implementation decisions in `## Important Decisions`.
- The Implementation Plan remains `approved` until every Iteration is `done` and the user approves Feature completion.

## Outputs
- Scoped code changes, relevant plan updates, checks and an Implementation Summary
- Explicit current state and, after acceptance, a commit proposal or completed commit report as applicable

## Completion Signals
The user has accepted the implementation, the selected tasks are checked and all required commits have succeeded.

## Guardrails
- Keep revisions within the authorized scope. Separate any request to expand it from the current review.
- Never infer acceptance from implementation, passing checks or the absence of review findings.
- Do not treat accepted but uncommitted changes as completed work.

## Likely Next Step
- Continue review or revision of the same tasks until acceptance, then resolve the commit checkpoint.
- After commit, use the resulting plan state. Offer remaining tasks using the selection guidance above, or the next outstanding planning or closure step. Stop if the Feature is complete.

## Follow-up Questions

- When a follow-up is needed, put one question in the final paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint. For task selection, use the ending shown above.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

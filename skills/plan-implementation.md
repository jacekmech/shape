# plan implementation

## Purpose
Prepare the mandatory Implementation Plan from the available requirements and design. Define independently verifiable Iterations and obtain explicit approval before execution planning.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence. Resolve structural gaps before dependent work.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill to fill or refine a draft plan, including directly after initiation when both standalone specifications were omitted.

Typical triggers:
- “plan implementation”
- “start implementation planning”
- “create the implementation plan”
- “begin implementation”
- “set up iterations for execution”

## Inputs
Expected inputs:
- active feature reference or resolved feature folder
- draft Implementation Plan with the feature's specification choices
- approved local files for selected specifications only
- any available user instructions or supporting material
- relevant codebase context

Helpful but optional:
- implementation constraints already agreed by the user
- known repository areas likely to matter first

## Preconditions
- Resolve the draft plan. If it is missing, report its expected path and resolve the gap before planning. For changes to an approved plan use `update implementation plan`. Treat a `done` plan as completed.
- Check selected specifications in Product then Technical order. Require each local artifact, its approved baseline, applicable approved updates and access to the reviewed source where referenced.
- Report missing or unusable inputs and pause dependent planning. For a selected draft, offer the matching creation skill. Skip omitted specifications without seeking approval for them.

## Behavior
- Investigate repository guidance and code, organize the user's instructions and prepare supporting information as needed. This preparation needs no separate approval.
- In `## Objective`, supply the information needed beyond the selected specifications, directly or through precise supporting references. Cover expected behavior, requirements, constraints, design decisions, repository context and acceptance criteria across the plan and its inputs.
- Resolve material gaps with the user. Present the supporting information for review with the plan. It has no separate Shape specification status or approval.
- Derive Iterations from the objective and available inputs. Check technical feasibility. For any delivery proposal, trace outcomes and explain splits, merges or reordering.
- Wherever feasible, deliver a working path through the necessary components in each Iteration. Avoid splitting by technical layer when that would defer all observable behavior to a later Iteration.
- State in the acceptance criteria how the developer can exercise the running software and what should happen. If impractical, explain why and propose concrete alternative evidence for the developer to assess.
- Give each Iteration a goal, scope and acceptance criteria. Start each in `draft` without implementation tasks.

This skill should reinforce Shape’s execution discipline:
- each new iteration should normally begin in a fresh agent session
- fresh execution sessions should normally begin with `pick up feature` unless the active feature is already unambiguous
- execution will later proceed through Iterations and batches selected by the user
- approved batches may be committed within `implement batch`, but only on explicit instruction from the user before the next batch begins

The agent may propose Iterations and execution order, but should not silently decide implementation strategy where the user needs to choose trade-offs or sequencing.

Plan approval covers the execution structure and the requirements and design supplied through the plan or supporting references.
The Implementation Plan remains `approved` during execution and moves to `done` only when all Iterations are done and the feature is finished.

## Workflow Boundary Rules

- If explicit approval is still missing, YOU MUST pause for the user's review before changing the Implementation Plan from `draft` to `approved`.
- YOU MUST NOT mark the Implementation Plan `approved` unless the user explicitly approves that transition.
- Review the accepted Implementation Plan diff. When commit consent is still needed, YOU MUST report the new status and propose each commit with its subject and scope in the same reply. End with one yes/no question asking whether to create the proposed commit or commits.
- Create and report the scoped commit or commits only when the user explicitly authorizes committing the current changes. Approval of the status change alone leaves commit consent pending.
- After the commit boundary is resolved, YOU MUST ask whether to proceed to the next Shape workflow step.
- YOU MUST NOT proceed to the next Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
Write planning changes to the resolved Implementation Plan. Keep any necessary new supporting notes in the feature folder and link them for review.

Use the canonical Implementation Plan section structure:
- `## Header`
- `## Specification Inputs`
- `## Objective`
- `## Iterations`
- `## Execution Order`
- `## Important Decisions`
- `## Relevant Files`
- `## Notes`

Apply these rules:
- the Implementation Plan is a live inline document rather than an append-only update artifact
- preserve both choices under `## Specification Inputs`. Links must be relative to the plan and point to local artifacts, including for external specifications. Older plans may retain their existing links under `## Relevant Files` without migration.
- `## Iterations` should define the feature implementation breakdown using explicit Iteration status entries
- initial Iterations created by this skill should start in `draft`
- `## Execution Order` should establish Iteration ordering, but implementation tasks must remain empty until `plan iteration`
- `## Relevant Files` should stay selective and useful for fresh-session pickup rather than becoming a full file inventory
- no explicit batch representation should be added to the document

This skill may:
- create or refine `## Objective`
- define initial Iterations in `## Iterations`
- establish corresponding Iteration entries in `## Execution Order`
- seed `## Relevant Files` with a compact working file map when useful
- change plan status between `draft` and `approved` based on explicit acceptance from the user

This skill must not:
- start approving or completing Iterations
- treat batch boundaries as document structure
- rewrite the Product Specification or Technical Specification as part of implementation kickoff
- mark the plan `done`

## Outputs
This skill should produce:
- an Implementation Plan in `03-implementation-plan.md` aligned to the Implementation Plan template
- initial Iterations in `draft` that represent the feature implementation breakdown and are ready for later refinement
- updated plan status of `draft` or `approved`
- a checkpoint covering the accepted plan and any newly prepared supporting notes
- a proposed commit message when the accepted planning state is suitable for checkpointing
- a clear likely next step

## Completion Signals
This skill is complete when:
- the plan and accessible references provide enough information to implement and review the work, including where specifications were omitted
- initial Iterations exist, represent deliverable iterations, and are small enough to support focused execution sessions
- `## Execution Order` contains the execution skeleton without prematurely turning into task-level detail
- the plan status accurately reflects whether execution planning is still being refined or is approved as the execution baseline
- the resulting planning state is clear enough to serve as a repository checkpoint before Iteration refinement begins
- the accepted checkpoint is clear enough that the agent can propose a commit cleanly
- the next likely workflow step is stated plainly

## Guardrails
- Do not start planning implementation from draft upstream artifacts
- Do not collapse Iteration approval into immediate batch execution
- Do not add implementation tasks so early that iteration boundaries become unclear
- Do not turn `## Relevant Files` into a historical changelog or full repository inventory
- Do not mark the plan `done` merely because the initial plan now exists
- YOU MUST NOT proceed to the next workflow step without explicit approval

## Likely Next Step
Usually suggest:
- continue `plan implementation` if Iteration structure is still unstable
- `plan iteration` if the Implementation Plan is `approved`
- `update technical specification` or `update product specification` if a selected approved specification needs correction

Prefer `plan iteration` once the Implementation Plan is explicitly accepted as `approved`, the commit boundary is resolved, and the user explicitly approves proceeding.

## Follow-up Questions

- When a follow-up is needed, end the reply with one question in its own paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

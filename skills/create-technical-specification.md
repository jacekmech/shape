# create technical specification

## Purpose
Create or refine the Technical Specification baseline for the active feature from the available requirements, codebase, repository guidance, and technical context so that implementation planning can begin from a stable design baseline.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

Read the resolved Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence. Resolve structural gaps before dependent work.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to start the Technical Specification, continue technical design work, turn existing design notes into the Shape Technical Specification structure, or decide whether the Technical Specification should be approved for implementation planning.

Typical triggers:
- “create technical specification”
- “draft the technical specification”
- “continue technical design”
- “turn these design notes into the technical specification”
- “approve the technical specification”

## Inputs
Expected inputs:
- active feature reference or resolved feature folder
- requirements from the approved Product Specification when selected, otherwise from user instructions, the draft plan or supporting material
- relevant codebase context
- repository guidance

Helpful but optional:
- existing draft content in `02-technical-specification.md`
- architectural notes or constraints prepared outside Shape
- implementation direction already agreed by the user

## Preconditions
If the Technical Specification is `omitted`, leave it absent. Handle design through `plan implementation` for a draft plan or `update implementation plan` for an approved plan. Do not start another operation automatically.

If a selected file is missing, report its path. Create a draft only for a new baseline. Recover a lost baseline before continuing.

Before editing the Technical Specification baseline:
- resolve the active feature and the selected Technical Specification
- when the Product Specification is selected, require its approved baseline and read the effective updates
- when omitted, clarify the intended behavior using the available requirements and repository context. Carry requirements into plan review without a separate product approval
- inspect repository guidance that shapes architecture, structure, commands, and preferred boundaries
- if the Technical Specification file exists, inspect its content and status

This skill should operate on the Technical Specification baseline only while its status is `draft`.
If a selected Product Specification is not yet `approved`, this skill should not proceed and should redirect upstream to `create product specification` or `update product specification` as appropriate.
If the Technical Specification baseline is already `approved`, this skill should not rewrite it and should redirect design changes to `update technical specification`.

## Choose authored or referenced specification
Before drafting, explain that Shape can draft a Technical Specification or reference an existing one by name, repository path, or URL. If the choice is still open, end the reply with “Which existing Technical Specification, if any, should Shape reference?” Honor a choice already made during initiation.

- Resolve a supplied document name using available repository or connected sources; ask for a path or URL only if ambiguous or unavailable.
- When referencing an existing document, YOU MUST create or update the Technical Specification file in the feature folder using `.shape/workflow-templates/specification-reference-template.md`. Record its title, Shape status, date, source link, relevant scope, and reviewed revision or date. Do not copy the document or require empty authored-template sections.
- Read the source and assess readiness for the feature. The user must explicitly approve the Shape artifact, even if the source has been approved elsewhere. Keep it `draft` while material gaps or access problems remain.
- Add only necessary local supplements, keeping the external source authoritative within its stated scope. Identify conflicts for human resolution rather than silently overriding it.
- Reference mode replaces the full section requirements below. Both modes retain `## Header` and `## Updates` and follow the same approval and append-only lifecycle.

## Behavior
Work with the user iteratively to turn product requirements and repository context into a structured Technical Specification baseline.

For authored mode, use either drafting approach:
- absorb a larger user-provided technical draft, design notes, or architectural constraints into the template structure
- refine incrementally through focused design questions when material gaps remain

Prefer larger existing technical input when available instead of forcing the user through unnecessary question-by-question drafting.

During refinement:
- check whether dependencies allow each proposed outcome to be demonstrated in running software by the end of its Iteration. Suggest adjustments within the approved scope or explain what other evidence the developer can assess
- translate the requirements into architecture, flow, interfaces, and validation expectations
- explicitly align the design with repository guidance and local code organization
- surface requirement gaps for clarification, proposing a Product Specification update only when selected
- keep the design operational enough to guide implementation planning rather than drifting into vague architecture prose
- follow Technical Specification structure when clarifying the technical design

The agent may structure, suggest, and refine, but should not silently finalize uncertain design intent on the user’s behalf.

The Technical Specification may remain `draft` while important design gaps, constraints, or trade-offs remain unresolved.
Set it to `approved` only when the user explicitly accepts it for implementation planning.

## Workflow Boundary Rules

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- If explicit approval is still missing, YOU MUST pause for the user's review before changing the Technical Specification from `draft` to `approved`.
- YOU MUST NOT mark the Technical Specification `approved` unless the user explicitly approves that transition.
- Include accepted Product Specification or plan changes at this checkpoint when separately authorized. Check selected upstream approvals before relying on them.
- Combine related accepted artifact changes in one commit. Exclude anything still awaiting approval or validation. Never delay a checkpoint or ask extra questions just to combine changes.
- YOU MUST NOT commit without explicit user consent for the current scope. Inspect the scoped diff and preserve unrelated work.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Use a short subject for the accepted outcome, e.g. `shape: draft tech spec` or `shape: approve tech spec`. Put extra context in the body.
- On failure, report what remains pending. Never rewrite history or depend on branch or push status.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- YOU MUST NOT proceed to the next Shape workflow step unless the user explicitly approves proceeding.

## Artifact Rules
Update only the Technical Specification baseline in `02-technical-specification.md`.

For authored mode, use the canonical Technical Specification section structure:
- `## Header`
- `## Overview`
- `## Repository Alignment`
- `## Architecture`
- `## Flow`
- `## Interfaces`
- `## Data & Validation`
- `## Frontend / Backend Notes`
- `## Testing Notes`
- `## Risks & Trade-offs`
- `## Notes`
- `## Out of Scope`
- `## Updates`

Apply these lifecycle rules:
- baseline work is mutable only while the Technical Specification status is `draft`
- once the Technical Specification status is `approved`, baseline content becomes immutable
- design changes after approval belong under `## Updates` through `update technical specification`
- `## Repository Alignment` must be filled from actual repository guidance, not left as a generic placeholder when repository constraints materially shape the solution
- `## Updates` must remain present even if no updates exist yet

This skill may:
- create or refine baseline design content in `02-technical-specification.md`
- restructure draft technical input into the template sections
- change Technical Specification status between `draft` and `approved` based on explicit user acceptance

This skill must not:
- silently rewrite an `approved` Technical Specification baseline
- hide repository constraints; use `## Repository Alignment` in authored mode or a local supplement in reference mode
- convert ambiguous requirements into silent design assumptions
- mark the Technical Specification `approved` without clear user confirmation

## Outputs
This skill should produce:
- a Technical Specification baseline in `02-technical-specification.md` aligned to the selected authored or reference template
- updated Technical Specification status of `draft` or `approved`
- surfaced design gaps, risks, or Product Specification misalignments when readiness is not yet justified
- a repository state that is ready to be committed when the user accepts the current Technical Specification change set
- a proposed commit message when the accepted Technical Specification state is suitable for checkpointing
- a clear likely next step

## Completion Signals
This skill is complete when:
- `02-technical-specification.md` exists and follows the selected authored or reference structure
- the current baseline content is coherent enough for its current status
- repository guidance is reflected in `## Repository Alignment`, the referenced source, or a local supplement
- the document status accurately reflects whether the Technical Specification is still being refined or is approved
- the resulting Technical Specification state is clear enough that the current document change can be committed without ambiguity
- the accepted changes are committed, either alone or with related changes at the same checkpoint
- the next likely workflow action is stated plainly

## Guardrails
- Do not treat post-approval design changes as baseline edits
- YOU MUST NOT mark the Technical Specification `approved` without explicit acceptance from the user
- Do not skip repository alignment when local guidance materially affects the solution
- Resolve material requirement gaps before design approval
- Do not drift into implementation task planning; keep this artifact at the design baseline level
- YOU MUST NOT proceed to the next workflow step without explicit approval

## Likely Next Step
Usually suggest:
- continue `create technical specification` if material design gaps remain
- `update product specification` if a selected Product Specification needs a correction
- `plan implementation` if the Technical Specification is `approved`

Prefer `plan implementation` once all selected specifications are `approved`, the commit boundary is resolved, and the user explicitly approves proceeding.

## Follow-up Questions

- When a follow-up is needed, end the reply with one question in its own paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

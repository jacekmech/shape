# initiate feature

## Purpose
Create the initial Shape feature workspace in the repository, scaffold the core artifact files using Shape conventions, and orient the user toward the next workflow step.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

For any specification input, read its `## Source` when present and follow the referenced document and relevant sections, including approved source-revision updates. A reference artifact is valid without the full authored template. If the source is inaccessible or materially changed since review, surface the gap and pause dependent work until it is resolved; do not infer readiness from the link or status alone. Read `.shape/workflow-templates/specification-reference-template.md` for reference and revision rules.

## When to Use
Use this skill when the user wants to start a new Shape feature, create a new feature folder, scaffold the Implementation Plan and selected specifications, or establish a feature as a new unit of work in the repository.

Typical triggers:
- “start a new feature”
- “initiate feature”
- “create the feature workspace”
- “set up Shape docs for this feature”
- “scaffold a new Shape feature”

## Inputs
Expected inputs:
- Feature intent or short description
- Optional preferred feature identifier
- Optional preferred feature slug
- Repository root or relevant artifact root if known
- Any repository-specific location override for the default `docs/implementation/` root

Helpful but optional:
- Explicit opt-outs for either or both standalone specifications
- Names, repository paths, or URLs of existing Product and/or Technical Specifications
- Existing ticket title
- Existing feature brief

## Preconditions
Before proceeding, confirm or infer:
- The user intends to create a **new** feature, not resume an existing one
- The repository contains or can contain Shape artifacts
- The target feature folder does not already exist, unless the user clearly wants to reuse or repair it

This skill should not silently overwrite an existing feature folder.

## Outputs
This skill should produce:
- A new feature folder
- A draft Implementation Plan recording both specification choices
- A draft local file for each selected specification
- A clear next step after review and commit

## Repository and Naming Rules
Default layout when both specifications are selected:

```text
docs/implementation/
  <feature-id>-<feature-slug>/
    01-product-specification.md
    02-technical-specification.md
    03-implementation-plan.md
```

Use these rules:
- Prefer one feature folder per feature
- Prefer a stable feature identifier plus short slug
- Use predictable core filenames exactly as defined by Shape
- Respect repository-specific root overrides when they are already established
- Do not invent alternative filenames unless the repository already requires them

Recommended folder pattern:

```text
<feature-id>-<feature-slug>
```

Examples:
- `202604-contact-form`
- `202604-csv-import-validation`

## Existing specifications and opt-outs
Offer both specifications by default. For each, the user may ask Shape to draft it, reference an existing document by name, repository path or URL, or omit it. Standalone specifications allow separate review and approval. For omitted ones, the plan must cover the necessary information directly or through supporting references.

Honor choices already made. If choices are open, ask “Which specifications, if any, should Shape reference or omit?” Use authored drafts for the remaining selections. Never infer omission from feature size, missing files or an unavailable source.

## Artifact Scaffolding Rules
Use the installed templates and configured paths. Set each new artifact's title, current date and `draft` status.

- Always create the Implementation Plan. Under `## Specification Inputs`, fill both entries. Link each selected specification relative to the plan. For an explicit opt-out, write `omitted` and create no file for that specification. Leave Iterations and tasks for planning.
- For each authored specification, use its Product or Technical Specification template.
- For each referenced specification, create the local reference artifact. Resolve supplied names against repository or connected sources. Record the source, relevant scope, revision or date and access gaps. Clarify ambiguous sources. The corresponding creation skill assesses readiness and handles approval.

## Workflow Boundary Rules

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- YOU MUST stop for human review of the scaffold and any requested initial draft content.
- YOU MUST NOT mark any scaffolded artifact `approved` during feature initiation.
- Include explicitly requested initial drafts or references with the scaffold for one workspace review. Keep all artifacts in `draft`. Wait for workspace acceptance before advancing.
- Combine related accepted artifact changes in one commit. Exclude anything still awaiting approval or validation. Never delay a checkpoint or ask extra questions just to combine changes.
- YOU MUST NOT commit without explicit user consent for the current scope. Inspect the scoped diff and preserve unrelated work.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Use a short subject for the accepted outcome, e.g. `shape: initiate`. Put extra context in the body.
- On failure, report what remains pending. Never rewrite history or depend on branch or push status.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- YOU MUST NOT proceed to `create product specification` or any other next Shape workflow step unless the user explicitly approves proceeding.

## Interaction Style
When feature identity is incomplete:
- infer sensible defaults when possible
- ask only the minimum necessary question if a critical ambiguity remains
- avoid turning setup into a long naming exercise

When a strong default is available:
- propose it clearly
- proceed with minimal friction

## Completion Criteria
This skill is complete when:
- the new feature folder is resolved
- the plan records both choices and every selected specification has a local file
- each file starts in `draft`
- the accepted workspace and any initial preparation are committed together
- the user can immediately proceed to the next meaningful Shape step

## Guardrails
- Do not overwrite an existing feature folder silently
- YOU MUST NOT mark documents `approved` during scaffolding
- Do not invent non-Shape artifact filenames unless repository constraints require it
- Do not bury the next step; state it plainly
- YOU MUST NOT proceed to the next workflow step without explicit approval

## Likely Next Steps
Offer the first applicable step after the commit boundary is resolved. Skip only explicit omissions.

1. `create product specification` when selected.
2. `create technical specification` when selected.
3. `plan implementation` directly when both are omitted.

## Follow-up Questions

- When a follow-up is needed, end the reply with one question in its own paragraph after the summary, findings, checks, links, and any **Commits** block and adjustment hint.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

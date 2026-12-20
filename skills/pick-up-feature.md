# pick up feature

## Purpose
Resolve and select an existing Shape feature as the active working context so that subsequent operations act on the correct feature artifacts with minimal friction.

## Artifact resolution and compatibility
Read `.shape/config.json` before resolving artifacts. Filenames below are fresh-install defaults; use configured `featuresRoot` and `artifacts.productSpecification`, `artifacts.technicalSpecification`, and `artifacts.implementationPlan` values instead when present. Older configurations may use `prd` and `technicalConcept` keys. Existing `01-prd.md`, `02-tech-concept.md`, and “Slice Plan” headings remain valid; interpret them as Product Specification, Technical Specification, and Iteration without renaming files or rewriting existing documents solely for terminology.

When a feature is resolved, read its Implementation Plan first. Under `## Specification Inputs`, each entry must link to the configured local file or say `omitted`. Older plans without this section require both specifications. Report missing required files, incomplete entries and conflicts between choices and files. Never infer omission from absence. Check relevant supporting references. Surface gaps before recommending dependent work.

For a reference, read the source identified by `## Source` and any approved revision updates. Follow `.shape/workflow-templates/specification-reference-template.md` for source drift and supplements. If the reviewed revision is unavailable, report the gap and pause dependent work.

## When to Use
Use this skill when the user wants to resume work on an existing feature, continue a Shape workflow in a fresh session, or set the active feature before performing another operation.

Typical triggers:
- “pick up feature”
- “resume work on this feature”
- “continue implementation”
- “open the in-progress feature”
- “set the active Shape feature”

This skill is especially important at the beginning of a fresh execution session.

## Inputs
Expected inputs:
- Feature name, ID, slug, or partial folder reference

Helpful but optional:
- Current stage or intended next operation
- Whether the user wants the most recent, active, or in-progress feature
- Known feature root override if the repository does not use `docs/implementation/`

## Preconditions
Search under the configured feature root. A plan alone can identify a feature. Include folders with signs of incomplete scaffolding and surface the missing artifacts.

## Resolution Rules
Prefer deterministic resolution in this order:

1. Exact user-provided feature folder match
2. Exact match on feature ID
3. Exact or near-exact match on slug
4. Single unfinished feature that is the obvious candidate
5. Most likely unfinished candidate based on current workflow state

For default resume behavior, consider features with missing, `draft` or `approved` plans. If a transition to `done` is still uncommitted, surface the pending closure by plan path even when `activeFeature` is null. Do not silently reactivate completed work.

When a single unfinished feature is the obvious candidate, resolve it with minimal friction.
Prefer a short confirmation over a heavy selection ritual.

Example:
- “I found one unfinished feature: `202604-contact-form`. I’ll use that.”

When multiple plausible candidates exist:
- list the plausible features briefly
- ask which feature to pick up

When all candidate features appear completed:
- do not silently reactivate one
- state that there is no active unfinished feature to resume by default
- ask which action the user wants when both inspecting a completed feature and starting a new one are plausible

## What to Validate
- Check the plan status and inspect the selected artifacts, approved updates and supporting references.
- Report explicit omissions separately from missing inputs. A plan with both specifications omitted needs no standalone files.
- Set `activeFeature` in `.shape/workspace.json` to the selected repository-relative feature folder. Leave tracked artifacts untouched.

## Output
This skill should produce:
- the resolved active feature
- the resolved plan and selected artifact paths, plus intentional omissions
- any structural warnings
- the most likely next step based on workflow state

## Workflow Guidance Logic
Use current artifact state and the scoped Git diff to suggest the next step. Surface any pending checkpoint first, including uncommitted closure changes. Preserve successful commits and identify only the remaining work.

Examples:
- missing plan, missing selected file, conflicting entries or inaccessible required material → report the gap and suggest how to resolve it before dependent work
- selected Product Specification still in draft → `create product specification`
- selected Technical Specification still in draft and Product approved or omitted → `create technical specification`
- draft plan with all selected specifications approved or both omitted → `plan implementation`
- plan is `approved` and next Iteration is still `draft` → `plan iteration`
- Iteration is `approved` and waiting for execution selection → `implement tasks`
- Iteration is `approved` and active work is awaiting review, approval handling, revision, or commit → use `review code` for an independent assessment when wanted, otherwise continue `implement tasks`
- Iteration is `approved` with all tasks done and committed → `finish iteration`
- all Iterations are `done` and plan nearly complete → `finish feature`
- committed Implementation Plan is `done` → treat the feature as completed unless the user explicitly wants to inspect completed work

## Fresh-Session Behavior
Shape expects each new iteration to normally begin in a fresh agent session.
In such sessions, this skill should usually run before implementation work unless the active feature is already unambiguous.

This skill should support that behavior by making feature pickup quick, not ceremonial.

## Workflow Boundary Rules

- YOU MUST treat feature pickup as orientation, not permission to start the next Shape workflow step.
- YOU MUST ask whether to proceed before starting the likely next Shape workflow step.
- YOU MUST NOT start the likely next Shape workflow step unless the user explicitly approves proceeding.
- YOU MUST NOT modify artifacts, mark statuses, or create commits as part of pickup unless the user explicitly requests a separate supported Shape operation.

## Completion Criteria
This skill is complete when:
- one feature is clearly resolved as active
- core artifacts are located or structural issues are surfaced
- the user can continue without ambiguity
- the next likely workflow step is stated clearly

## Guardrails
- Do not silently pick an ambiguous feature when multiple strong candidates exist
- Do not silently reactivate a completed feature as the default resume target
- Do not pretend a broken feature structure is valid; surface warnings clearly
- Do not force a complex selection flow when one obvious unfinished feature exists
- Do not stop at “feature selected”; always orient the user toward the next likely step
- YOU MUST NOT start the next workflow step without explicit approval

## Follow-up Questions

- When asking the user to select tasks for implementation, YOU MUST end the question with this exact text, including the final question mark.

> (you can select one or more tasks to implement and review together)?

- When a follow-up is needed, put one question in its own final paragraph after any summary, findings, checks, or links. Do the same when pausing for input.
- Use yes/no for a single named action. Ask for approval, commit consent, and permission to start the next step at their respective checkpoints.
- If the answer requires a choice or missing detail, give context first and ask directly for the input. End with the result when no input is needed and there is no concrete next action to offer.

# Prompt for generating Shape skills

Use this prompt in the Shape source repository. Supply the operation names and intended outcomes with your request.

## Read the local sources

Generate one Markdown skill per requested Shape operation. Read these files first.

- [Workflow design](../design.md) for the operation's purpose, prerequisites, permissions and outcome.
- [Skill design principles](./README.md) for structure, exact boundary rules, follow-up questions and reporting.
- [Artifact templates](../workflow-templates/) and [configuration](../config-templates/config.json) for actual sections, paths and managed names.
- The closest existing skill, such as [plan iteration](./plan-iteration.md), [implement tasks](./implement-tasks.md) or [review code](./review-code.md), for wording and level of detail.

Flag any conflict with the design. Do not invent an operation, status, artifact type or approval mechanism.

## Write the requested files

Create `skills/<imperative-kebab-case-name>.md` for each operation. Follow the [recommended heading structure](./README.md#structure-the-file). Give the skill a short imperative title and a one-line purpose suitable for its installed description.

Write direct instructions an agent can use in a target repository without this prompt or the original conversation. Identify natural requests, inputs, readiness checks, allowed edits, prohibited actions, outputs, completion signals and the next valid step. Keep only the rules that apply to the operation.

## Preserve workflow boundaries

Use the literal wording `YOU MUST` and `YOU MUST NOT` for mandatory boundaries. Include these instructions in skills that change tracked artifacts or execution state.

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- YOU MUST NOT proceed to the next Shape workflow step unless the user explicitly approves proceeding.
- YOU MUST NOT commit without explicit user consent for the current scope.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.

Specify when to stop for human review and which transition each approval permits. Keep read-only skills free of instructions to edit, approve or commit.

## Apply the relevant rules

- Resolve configured paths and legacy artifacts. Use the Implementation Plan's `## Specification Inputs` to distinguish selected specifications from explicit `omitted` entries. Older plans without this section expect both. Missing files never imply omission.
- At initiation, offer both specifications by default and allow independent authoring, reference or omission. Keep a local file for every selected specification. For references, check the source and effective approved revision. Preserve approved baselines and append only Specification Updates.
- Require explicit plan approval in all four combinations. Cover missing requirements and design directly or through supporting references reviewed with the plan. Maintain the plan inline.
- Plan reviewable Tasks within an Iteration the developer can evaluate in running software where feasible. Specify alternative evidence when needed. Preserve fresh-session pickup and explicit Iteration validation.
- When asking the user to select tasks for implementation, YOU MUST end the question with this exact text, including the final question mark.

> (you can select one or more tasks to implement and review together)?

- Keep implementation and revisions within the selected scope. Require explicit acceptance before checking Tasks and a completed commit checkpoint before more implementation.
- For `implement tasks`, require a self-contained `## Implementation Summary` with outcomes, Task numbers, Iteration and state. Show complete literal repository-root-relative paths to the plan even if unchanged and to all other modified Shape artifacts.
- For `review code`, use those paths, approved inputs and the actual diff. Require a read-only assessment and keep developer acceptance separate.
- For modifying skills, include the [checkpoint rules](./README.md#persist-accepted-work). Combine related accepted artifact changes without delaying accepted work. For mixed changes, propose the codebase commit first and the Shape artifact commit second. Retain successful commits on failure. Never rewrite history.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`. Name the outcome briefly. Spell out `iteration` and `task` or `tasks` when naming numbered work. Codebase commits follow repository conventions.
- Include the exact commit reporting and adjustment hint rules from the skill design principles. Put a single follow-up question in the final paragraph when needed.

## Check the result

- Confirm every named section exists in the relevant template and every transition has a clear approval boundary.
- Check normal use, missing inputs, intentionally omitted specifications, custom paths and the first case where the agent must stop.
- Write the source files directly unless the user asks for a draft in chat. Report changed files, checks and any remaining integration work. When installation is in scope, follow the [extension checklist](./README.md#check-the-extension).

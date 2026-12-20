# Shape skill design principles

A skill teaches a coding agent how to perform one Shape operation. The [workflow design](../design.md) defines the operation, the [templates](../workflow-templates/) define the artifact structures, and this guide defines how to write the skill. Use the [generation prompt](./skill-generation-prompt.md) to draft new skills.

## Start with one operation

- Give the skill a short imperative name. Use the same words in its kebab-case filename, such as [`plan iteration`](./plan-iteration.md) in `plan-iteration.md`.
- Describe the requested outcome in the first paragraph under `## Purpose`. Installers use it for the agent's skill description.
- Recognize natural requests. Explain when to use a neighboring operation if the distinction matters. For example, `create product specification` refines a draft baseline and `update product specification` changes an approved one through Updates.
- Write direct, self-contained instructions. A target repository has installed skills, configuration and templates. It may have no copy of this guide, the design specification or an earlier conversation.
- Use [show status](./show-status.md) for a read-only example, [implement tasks](./implement-tasks.md) for execution and [review code](./review-code.md) for independent assessment. If examples disagree with the design, follow the design and flag the discrepancy.

## Structure the file

Use these headings where applicable. Keep read-only skills concise and omit instructions that would authorize unrelated changes.

| Heading | What to specify |
| --- | --- |
| `# <skill name>` and `## Purpose` | One operation and its result |
| `## Artifact resolution and compatibility` | Configured paths, required inputs and legacy behavior |
| `## When to Use` and `## Inputs` | Typical requests, required information and optional context |
| `## Preconditions` | Evidence of readiness and action when evidence is missing |
| `## Behavior` | Steps, decisions, checks and stopping points |
| `## Workflow Boundary Rules` | Required approvals, allowed transitions and commit handling |
| `## Artifact Rules` | Exact sections the skill reads, may edit or must preserve |
| `## Outputs` and `## Completion Signals` | Observable result and any pending approval or commit |
| `## Guardrails` and `## Likely Next Step` | Prohibited actions and the next valid choice |
| `## Follow-up Questions` | When and how to ask for a decision |

## Resolve the feature and its inputs

- Read `.shape/config.json` before resolving `featuresRoot` and the filenames in `artifacts`. Respect custom names, legacy `prd` and `technicalConcept` keys and files, and Slice Plan headings. Never rename existing documents just to update terminology.
- Treat `.shape/workspace.json` as transient local context. Use `pick up feature` when the active Feature is unclear. Never commit the workspace file.
- At initiation, offer both specifications by default. For each, the developer may choose authoring, an existing source by name, path or URL, or explicit omission. Invite existing drafts before asking focused questions.
- YOU MUST keep a local file for each selected specification, including an external reference. For each omission, record `omitted` in the plan and create no placeholder.
- Resolve the mandatory Implementation Plan first. Read both entries under `## Specification Inputs`. Links point to the selected local artifacts relative to the plan. Older plans without this section require both specifications.
- YOU MUST NOT infer omission from a missing file. Report missing, inaccessible or inconsistent inputs and pause dependent work. Orientation skills should still describe the problem and suggest a remedy.
- Regardless of the selection, require sufficient requirements, design constraints and acceptance criteria in the plan and its inputs. The agent may investigate the repository and prepare supporting material. The developer reviews that information with the plan. Supporting documents have no separate Shape approval.

## Respect each artifact's lifecycle

- **Authored specifications** use their respective installed templates. Include a provisional delivery proposal in the Product Specification. Check technical feasibility and repository alignment in the Technical Specification.
- **Referenced specifications** use the [reference template](../workflow-templates/specification-reference-template.md). Read the relevant source sections and reviewed revision. Supplement gaps locally. External approval alone cannot authorize downstream use.
- **Approved baselines** stay immutable. Append changes under `## Updates`. Prefer continuing an existing draft. For changed sources, record the old and new revisions and impact. Only approved Updates take effect. Use the last approved source revision or pause dependent work if it cannot be recovered.
- **The Implementation Plan** evolves inline. Use `## Objective` for necessary requirements, decisions and supporting references. Reconcile changes to these inputs through plan approval or `update implementation plan`. Protect started and completed Iterations and existing Tasks during plan updates.
- **Execution** tracks Iteration status under `## Iterations` and `## Execution Order`. The latter holds ordered Task checkboxes. Keep `## Relevant Files` selective and capture material execution decisions under `## Important Decisions`.

## Preserve human decisions

Use literal `YOU MUST` and `YOU MUST NOT` wording in agent-facing instructions for mandatory boundaries. Include the applicable rules in each skill.

- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- If explicit approval is missing, YOU MUST stop for human review before changing a status or marking Tasks complete.
- YOU MUST NOT mark artifacts or updates approved or done, or mark tasks complete, without explicit approval from the user.
- YOU MUST NOT treat completed drafting, planning, implementation, validation, or revision work as approval.
- YOU MUST NOT start implementation, Iteration closure or Feature closure merely because the previous step is complete.
- YOU MUST NOT proceed to the next Shape workflow step unless the user explicitly approves proceeding.
- YOU MUST NOT commit without explicit user consent for the current scope.

A developer may explicitly authorize several decisions together. Apply each operation's prerequisites in order. Approval of a status change covers that transition alone.

## Plan, implement and review

- Plan an Iteration for one focused agent session. Start a fresh session when practical. Prefer an outcome the developer can evaluate in running software. Describe the action and expected result or explain why alternative evidence is appropriate.
- Initial Iterations start in `draft` without Tasks. `plan iteration` records approved reviewable Tasks and marks the Iteration `approved`. Completion requires separate validation and human acceptance through `finish iteration`.
- When asking the user to select tasks for implementation, YOU MUST end the question with this exact text, including the final question mark.

> (you can select one or more tasks to implement and review together)?

- Resolve the user's selection against the approved Iteration. For unnumbered plans, count from one including completed Tasks. YOU MUST NOT silently add, drop or reorder Tasks.
- `implement tasks` carries the same selection through implementation, review, revision, acceptance and commit. Check only explicitly accepted Tasks. YOU MUST NOT start further Tasks before the accepted work is committed.
- After implementation and revision, provide a copyable `## Implementation Summary` with short outcome bullets, Task numbers, Iteration, artifact paths and current state. YOU MUST list the plan first even if unchanged, then every other modified Shape artifact. Use literal, complete repository-root-relative paths. Keep questions and checks outside the summary.
- `review code` uses that summary in a fresh session. Resolve the supplied paths and compare actual changes with the selected Tasks, applicable requirements and design. Flag missing context. Cite actionable findings with `[P1]`, `[P2]` or `[P3]`. YOU MUST NOT modify files or workflow state, approve work or advance the workflow during review.

## Persist accepted work

- YOU MUST keep each commit scoped to the accepted diff and preserve unrelated changes. Combine related accepted artifact changes at one checkpoint. Never wait for a later approval or add a question solely to reduce commits.
- Files inside configured Shape feature folders are Shape artifacts. All other changes in scope belong to the codebase. If both kinds are present, YOU MUST propose the codebase commit first and the Shape artifact commit second. Otherwise propose one commit.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal. Honor consent already given for that scope.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`. Name the accepted outcome briefly, such as `shape: plan iteration 1`. Codebase commits follow repository conventions.
- Validate explicitly approved Iteration and Feature closure in order. Record closure only after any required codebase commit succeeds. On failure, preserve successful commits and report pending work. Never rewrite history or depend on branching or push status.
- When reporting completed commits, YOU MUST put a **Commits** block at the end of the summary. List short hashes and exact, unabridged Git subjects in creation order. For consent given before a subject was shown, put “The commit message can be adjusted if needed.” beneath that entry. If both qualify, use “Either commit message can be adjusted if needed.” beneath the list.

## End with the next decision

- State the actual result, outstanding issues and next valid action. Use one final question in its own paragraph after any findings, links, commit report and adjustment hint.
- Use yes/no for one named action. Ask directly for a choice or missing input. If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
- If nothing needs a decision and there is no concrete next step, end with the result.

## Check the extension

1. Compare the skill with [design.md](../design.md), the affected templates and adjacent skills. Check every allowed edit, status transition and refusal to advance.
2. Walk through each relevant specification combination, a missing input, a custom filename and a fresh session. Confirm that read-only actions remain read-only.
3. When integrating a skill, update the [managed inventory](../config-templates/config.json), [retired names](../config-templates/retired-skills.json) when replacing a skill, agent guidance and tests. Verify fresh installs and upgrades with `bash tests/install.sh`.

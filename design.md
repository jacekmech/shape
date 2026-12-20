# Shape workflow design

Shape guides AI-assisted software development within an existing engineering process. Repository artifacts carry the requirements, design and execution state across people, sessions and coding agents.

- [Scope and responsibilities](#scope-and-responsibilities)
- [Repository and feature context](#repository-and-feature-context)
- [Feature initiation](#feature-initiation)
- [Standalone specifications](#standalone-specifications)
- [Implementation Plan](#implementation-plan)
- [Iteration planning and task execution](#iteration-planning-and-task-execution)
- [Implementation Summary and independent review](#implementation-summary-and-independent-review)
- [Iteration and Feature closure](#iteration-and-feature-closure)
- [Commits](#commits)
- [Installation and extensions](#installation-and-extensions)

## Scope and responsibilities

- A **Feature** defines the overall scope of a change, from a bug fix, refactoring or infrastructure update to a substantial addition to the software.
- An **Iteration** delivers a coherent, independently verifiable outcome the developer can accept. It should fit in one focused agent session.
- A **Task** is a bounded unit of implementation work that produces a reviewable change. Individual Tasks need not deliver runnable behavior.
- The **Implementation Plan** is the mandatory entry point for implementation and the record of Feature completion. Each Feature has one evolving plan.

```text
Feature
  |
  +-- Product Specification    (default, independently optional)
  +-- Technical Specification  (default, independently optional)
  |
  +-- Implementation Plan
        +-- Iteration 1
        |     +-- Task 1
        |     +-- Task 2
        +-- Iteration 2
              ...
```

- Shape covers specification, planning, implementation, review and acceptance in the current repository.
- The project defines product and project management, formal document and pull request reviews, testing strategy, CI/CD, releases and deployment.
- Shape prescribes no agent vendor, instruction filename, branching, merging or pushing strategy.

### Decisions and approvals

- Direct instructions and **must** express requirements. **Should** expresses a recommendation. **May** expresses an option.
- The developer owns requirements, design, scope and acceptance. Teammates may contribute at any step.
- The agent investigates the repository, drafts artifacts, identifies gaps, proposes changes, implements authorized work and reports results.
- Treat each operation as a separate workflow boundary. Even when operations share a commit, perform every required step and check its approvals in order.
- Keep these decisions distinct. The developer may explicitly authorize several together.
  - Start an operation or implement specific Tasks.
  - Accept an outcome or approve a status change.
  - Authorize the agent to create the scoped [commits](#commits), or commit directly.
  - Proceed to another operation.
- Pause before any action that still needs a decision. Never infer approval from completed work, a review result, a commit or approval of an earlier step.
- Preserve accepted checkpoints in Git. Apply the [rules for combining changes](#combining-artifact-changes) before advancing.

### Interaction

- Identify the active step, the result, any unresolved issues and the next valid action. Use brief reminders when starting or resuming work.
- Accept substantial drafts, tickets and notes up front. Ask focused questions only for information that matters to the next decision.
- When input is needed, put one question in the final paragraph after the summary, findings, links and any commit report. Include the [task-selection reminder](#task-selection) when asking the developer to choose Tasks.
  - Ask a yes/no question for a single action. Ask directly for a choice or missing detail.
  - Use the [required wording](#task-selection) whenever asking the developer to select Tasks.
- Ask whether to proceed when a next operation is available and still needs authorization. If no decision or concrete next action remains, end with the result.

## Repository and feature context

### Artifact locations

- Keep Shape artifacts in the target repository, in one folder per Feature under the configured root. Prefer a stable identifier and a short, readable slug.
- Read `.shape/config.json` before resolving paths. Use `featuresRoot` and the filenames in `artifacts.productSpecification`, `artifacts.technicalSpecification` and `artifacts.implementationPlan`.
- Fresh installations use this layout when both specifications are selected.

```text
docs/implementation/
  <feature-id>-<feature-slug>/
    01-product-specification.md
    02-technical-specification.md
    03-implementation-plan.md
```

- Respect legacy `prd` and `technicalConcept` keys, filenames such as `01-prd.md` and `02-tech-concept.md`, and existing roots. Interpret Slice Plan headings as Iterations. Preserve existing documents.
- Keep feature-specific supporting material such as research, diagrams or decision notes alongside the plan where practical. Existing sources may be linked in place.
- Use the installed Markdown templates from `.shape/workflow-templates/`. Their [source templates](./workflow-templates/) define the starting structures.
- Give every core artifact a title, status and date (`YYYY-MM-DD`). Keep content concise and link to information already available elsewhere.

### Resolving inputs

- Resolve the Feature folder and its Implementation Plan first. Read the plan's [Specification Inputs](#specification-inputs) before deciding which other files to expect.
- For each selected specification, resolve the local file, its approved Updates and any [referenced source](#referenced-specifications). Follow relevant supporting links from the plan.
- Distinguish an intentional omission from a missing file, an incomplete draft, a conflicting selection or an inaccessible source. Report the specific gap and pause work that depends on it.
- A missing plan requires attention even if both specifications exist. Never infer an omission from a missing file or silently recreate an approved artifact.
- Use repository guidance and the codebase to identify architecture, local conventions, development commands, validation expectations and implementation boundaries.

### Resuming and inspecting work

- **`pick up feature`** resolves an existing Feature and sets `activeFeature` in the local `.shape/workspace.json` to its repository-relative folder.
  - Prefer an explicit selection. Check the current pointer and available folders when needed.
  - Confirm an obvious unfinished Feature briefly. Offer a choice if several are plausible. Never silently reactivate completed work.
  - Report resolved paths, structural warnings and the likely next step.
- **`show status`** reads configuration, workspace and artifacts without modifying them.
  - Show active context, selected and omitted specifications, readiness, pending Updates, plan and Iteration statuses, Task progress and any unresolved review or commit step supported by the evidence.
  - Surface missing prerequisites and suggest the next valid action. If context is insufficient, say what is unknown.
- **`show capabilities`** presents the repository's `skills.managed` inventory in plain language. Highlight applicable actions when context is available. It must also work without an active Feature and leave state unchanged.

## Feature initiation

- Use **`initiate feature`** to establish a new Feature. Agree on intent and identity, propose a folder name and avoid overwriting existing work.
- Offer both standalone specifications by default. For each, the developer may supply an existing source, request authoring or explicitly opt out.
  - Standalone specifications are useful when requirements or design need substantial refinement, separate approval or a stable baseline.
  - For well-understood work, capture the necessary information through [implementation planning](#plan-implementation).
- Create the Feature folder and scaffold a draft plan with the choices recorded. Create a draft local file for each selected specification, including references. Leave Iterations and Tasks for planning.
- Have the developer review the workspace. Scaffolding grants no document approval.

### Specification Inputs

- In new plans, record one entry for each specification under `## Specification Inputs`. Link to its configured local artifact relative to the plan, or use the literal `omitted`. The repository configuration retains all three filenames.
- Only an explicit opt-out permits `omitted`. It records the absence of a standalone artifact and carries no approval status.
- Older plans without this section expect both specifications. No migration is required. Flag incomplete or contradictory entries for clarification.

| Product Specification | Technical Specification | Preparation before plan approval |
| --- | --- | --- |
| Selected | Selected | Approve Product, then Technical |
| Selected | Omitted | Approve Product |
| Omitted | Selected | Approve Technical using the developer's requirements and available context |
| Omitted | Omitted | Proceed directly to implementation planning |

## Standalone specifications

### Creating a baseline

- Use the corresponding creation skill to start or continue a selected draft. Invite existing material and offer a reference by name, repository path or URL before drafting.
- Resolve named sources when unambiguous. Clarify unresolved sources, assumptions, gaps and conflicts with the developer.
- Refine the draft inline. Check completeness, consistency and fitness for downstream use. Only explicit developer approval changes `draft` to `approved`.
- Freeze the approved baseline. All subsequent changes go through [Specification Updates](#specification-updates).

### Product Specification

- **`create product specification`** defines the intended outcome and observable behavior. Keep implementation design separate.
- Use the [Product Specification template](./workflow-templates/product-specification-template.md) to record the following information when authoring the specification.
  - Goal, problem, user value and expected outcome.
  - Main flow, alternatives, errors, final states and UX feedback.
  - Functional requirements, business rules and non-functional constraints such as performance, reliability and relevant dependencies.
  - Testable acceptance criteria, proposed delivery Iterations, assumptions, open questions, exclusions and Updates.
- Include or link to a provisional delivery proposal with outcomes, scope, [acceptance criteria](#iteration-outcomes) and dependencies. Approval of this proposal leaves actual Iteration planning open.

### Technical Specification

- **`create technical specification`** defines the design and implementation direction. Defer Task breakdown and incidental coding choices to execution planning.
- Use the approved Product Specification when selected. Otherwise use the developer's requirements and available supporting information. Check whether each proposed outcome can be demonstrated at the end of its Iteration.
- Use the [Technical Specification template](./workflow-templates/technical-specification-template.md) to record the following information when authoring the specification.
  - Overview, design principles, constraints and alignment with repository guidance and existing code.
  - Architecture, responsibilities, boundaries, end-to-end flow and internal and external interfaces.
  - Data, validation, error handling and relevant frontend and backend behavior.
  - Testing considerations, including integration, manual and performance validation where relevant.
  - Risks, trade-offs, assumptions, deferred decisions, exclusions and Updates.

### Referenced specifications

- Use the [reference template](./workflow-templates/specification-reference-template.md) in the selected specification's local file. Record the type, source link, relevant sections, reviewed revision or date, and access gaps.
- Read the actual source. External approval alone cannot establish Shape readiness. Resolve material gaps before approval.
- Add only necessary local supplements, including missing delivery proposals or repository alignment. Avoid copying the source or adding empty authored sections.
- On pickup and downstream use, check for drift against the latest approved source revision. Use that revision if retrievable. If unavailable, pause dependent work until reconciled.
- Never silently adopt a changed source or edit it without separate authorization.

### Specification Updates

- **`update product specification`** handles changes to expected behavior or requirements. **`update technical specification`** handles design changes and checks repository alignment.
- Discoveries may arise independently, during design or planning, in implementation or from review. Surface them for a developer decision. Unaffected work may continue.
- For an approved baseline, append Updates chronologically. Record name, status (`draft` or `approved`), date (`YYYY-MM-DD`), context, change or decision, and downstream impact.
  - For source changes, include previous and proposed revisions, links, affected scope and a summary of differences.
  - Prefer continuing one draft per document. Warn about competing drafts.
  - The developer may accept recording a draft or explicitly approve the Update. Only approved Updates take effect. Preserve the baseline and all approved entries unchanged.
- Identify affected specifications, planning and completed work. Propagate changes explicitly through the relevant update operations. Preserve the historical meaning of completed work. Formal links between Updates are optional.
- For an omitted specification, handle changed requirements or design through [plan updates](#update-implementation-plan).

## Implementation Plan

### Iteration outcomes

- Whenever feasible, plan each Iteration around behavior the developer can evaluate in running software without waiting for a later Iteration.
- In the acceptance criteria, describe what the developer can do and the result to expect. A UI, API or CLI can all expose a useful outcome.
- Prefer a small working path through the necessary components. For example, deliver registration before password recovery, with database, API and UI changes as Tasks within each Iteration.
- If runtime evaluation is impractical, explain why and identify evidence the developer can assess instead, such as a compatibility check for a behavior-preserving refactoring.

### Plan implementation

- **`plan implementation`** fills the scaffolded [Implementation Plan](./workflow-templates/implementation-plan-template.md) once every selected specification is approved and usable.
- The agent may investigate the repository, organize instructions and prepare supporting material without a separate approval step.
- Ensure the plan and its references together establish expected behavior, requirements, constraints, relevant decisions, repository context and acceptance criteria.
  - Supply missing information directly or link to a specific supporting document or section. Avoid duplicating approved content.
  - Make the information available for review with the plan. Supporting documents acquire no standalone Shape approval.
- Propose independently verifiable Iterations. Refine any existing delivery proposal against technical feasibility, preserving the connection to intended outcomes. Explain splits, merges or changes in order.
- Record initial Iterations as `draft`, without Tasks. The developer must approve the plan and its supporting information before Iteration planning.

### Plan structure and state

- **Header** tracks the title, status and date of the plan.
- [**Specification Inputs**](#specification-inputs) lists the selected artifacts and explicit omissions.
- **Objective** defines the deliverable, constraints and any necessary requirements, design or references beyond those artifacts.
- **Iterations** defines each increment's number, goal, scope, acceptance criteria and status.
- **Execution Order** is the sole sequence for implementation. Show each Iteration with its matching status in parentheses and its Tasks as numbered or unambiguously ordered checkboxes.
- **Important Decisions** records execution clarifications, trade-offs and implications for later Iterations. Use the appropriate update operation for changes to approved requirements or design.
- **Relevant Files** maps the files and directories useful for upcoming work. Refresh and prune it as relevance changes. Keep progress in Execution Order.
- **Notes** captures other clarifications and a next step when useful.

```text
Plan        draft -- plan implementation --> approved -- finish feature ---> done
Iteration   draft -- plan iteration -------> approved -- finish iteration -> done
Task        [ ]   -- developer accepts the implementation ---------------> [x]
```

- Plan and Iteration statuses are independent. Infer execution progress from Tasks while the Iteration remains `approved`. Checking the last Task closes neither the Iteration nor the Feature.

### Update implementation plan

- **`update implementation plan`** applies relevant approved Specification Updates or changes to requirements and design captured through the plan.
- Summarize the impact, show the proposed changes and obtain explicit developer approval before treating them as effective. Reconcile changed supporting information through this same review.
- Edit the live plan inline. Add new `draft` Iterations or revise the scope and order of draft or approved Iterations whose execution has yet to start.
- Preserve started and completed Iterations. This operation must not edit Tasks. If existing Tasks conflict with a proposed change, surface the conflict before dependent execution.
- Keep routine progress, decisions and file references current through the operations that produce them.

## Iteration planning and task execution

### Plan iteration

- Each Iteration should start in a fresh agent session. Begin with [`pick up feature`](#resuming-and-inspecting-work) unless the Feature is already unambiguous.
- **`plan iteration`** requires an approved plan. Resolve the developer's chosen draft Iteration, defaulting to the next unfinished one when eligible.
- Propose reviewable Tasks that together deliver the [Iteration outcome](#iteration-outcomes). Check session size, dependencies and any decisions needed before execution.
- After explicit approval, record the agreed decisions and unchecked Tasks, and mark the Iteration `approved` in both plan sections.

### Task selection

Whenever a skill asks the developer to select the next Task or Tasks, it **must** end the question with this exact text, including the final question mark.

```text
(you can select one or more tasks to implement and review together)?
```

- Resolve selection against Execution Order in the approved Iteration. Use stable Task numbers. For unnumbered plans, count from one within the Iteration, including checked Tasks.
- `Next` means the first unchecked Task. `Remaining` means all unchecked Tasks in that Iteration. Explicit numbers select exactly those Tasks.
- An unambiguous instruction to implement specific Tasks authorizes that scope. Clarify ambiguity, unmet dependencies or conflicts before acting. Never choose, reorder or expand the work on the developer's behalf.
- Keep the work small enough for a focused review. All selected Tasks share implementation, review, revision, acceptance and commit. Record progress on the individual Tasks.

### Implement tasks

- **`implement tasks`** requires the approved plan, an approved Iteration, explicit authorization for the selected Tasks and completion of the previous [commit checkpoint](#commits).
- Implement only the selected work. Follow repository guidance, run relevant checks and report results, limitations and any issues outside scope.
- Update Relevant Files and Important Decisions as needed. Leave Task checkboxes unchanged until acceptance.
- Provide the [Implementation Summary](#implementation-summary) and pause for developer review. Ask for approval separately from the copyable summary.
- Support the developer's review with explanations of the diff, decisions and risks. Same-session assistance cannot provide an independent assessment.
- On a request such as `Revise the current implementation based on review findings`, keep the same scope, address applicable findings, repeat relevant checks and refresh the summary.
- Only after explicit developer acceptance, check the selected Tasks and report any pending commits. Resolve the [commit checkpoint](#commits) before starting more Tasks.

## Implementation Summary and independent review

### Implementation Summary

- End the implementation report with a concise, self-contained `## Implementation Summary` suitable for pasting into a fresh session with any supported agent.
- Use this order for the handover.
  - A short list of outcomes under **Implemented**.
  - One sentence naming the implemented Task numbers and their Iteration.
  - **Shape artifacts** listing the Implementation Plan first, even if unchanged, followed by every other Shape artifact modified during implementation.
  - A sentence stating the current implementation and approval state, such as `The implementation is ready for review and approval` or `The implementation is approved and awaiting commit.`
- Show each complete repository-root-relative path as literal text using the resolved root, folder and filename. Links may supplement it. Never abbreviate paths, use absolute paths or depend on conversation history.
- Keep detailed checks, commentary and follow-up questions outside the summary. Avoid repeating the summary or embedding a review request in it.

### Review code

- **`review code`** is an optional, independent, read-only assessment. Use a fresh session for independent review. Accept a pasted Implementation Summary or a request to review the current changes.
- Resolve the supplied paths from the repository root, even if the local workspace points to another Feature. Check the plan path against configuration and match the Iteration and [Task numbers](#task-selection) to Execution Order. Inspect modified artifacts, relevant specifications, supporting material, decisions and repository guidance.
- Review actual working-tree changes and surrounding code against the selected scope and acceptance criteria. Use relevant checks only when they preserve the read-only boundary.
- If the summary, plan, Task mapping or diff is missing or ambiguous, ask for the missing context. Flag unrelated changes and avoid substituting or expanding the review scope.
- Under **Findings**, report only actionable issues introduced or materially exposed by the changes. Start each bullet with its priority and include the location where available, trigger and concrete impact.
  - `[P1]` blocks acceptance.
  - `[P2]` identifies a significant defect or missed requirement.
  - `[P3]` identifies a lower-risk reliability, maintainability or edge-case issue.
- When a complete review finds no actionable issues, report `No issues found.` Disclose incomplete coverage and confirm that code and workflow state were unchanged.
- Never edit files, change workspace state, mark Tasks complete, commit, grant acceptance or advance the workflow. End a completed review with the result. Leave requests for revisions, acceptance and commit consent to the implementation session.

## Iteration and Feature closure

### Finish iteration

- **`finish iteration`** requires an approved Iteration, all Tasks accepted and checked, and the corresponding commits complete except for an eligible [combined checkpoint](#combining-artifact-changes).
- Summarize the delivered outcome against the goal, scope, acceptance criteria and technical expectations. Show how to evaluate it and distinguish observed results from unverified expectations. Keep the Iteration open if validation fails.
- The developer accepts the outcome through the existing closure decision. Automated checks may inform that decision. Shape prescribes no separate manual test or approval step.
- Refresh the file map and decisions for subsequent work. Only explicit developer approval of closure permits marking the Iteration `done` in both plan sections.
- Offer the next unfinished Iteration or Feature closure when all are complete.

### Finish feature

- **`finish feature`** requires all Iterations validated and `done`, delivered code consistent with the plan and all earlier checkpoints committed. Resolve outstanding implementation, review and approval decisions first.
- Check repository cleanliness, allowing only the scoped changes awaiting the final checkpoint. Surface remaining draft Specification Updates for an explicit developer decision before closing.
- On explicit approval of Feature completion, mark the plan `done` and clear the local `activeFeature` to `null`. Preserve the specification baselines.
- Confirm completion only after the final artifact commit succeeds and the repository is clean.

## Commits

### Scope and consent

- A checkpoint consists of the related changes the developer has accepted and that are ready to persist together. Every accepted checkpoint must be committed, including the plan changes that record progress. The developer may commit directly or explicitly authorize the agent to commit the current scope.
- Inspect the scoped diff and what will enter each commit. Identify and preserve unrelated staged and unstaged changes.
- Classify files by location. Files inside configured Shape feature folders are Shape artifacts. All other files in scope, including new files and documentation outside those folders, belong to the codebase.
- After applying an authorized change, report the result and status. If commit consent is pending, propose each subject and scope in the same reply. Ask one yes/no question covering the whole proposal.
- For a mixed change, propose and create two separate commits in this order.

```text
accepted changes
   |
   +--> codebase commit --> Shape artifact commit --> checkpoint complete
            |                       |
          failure                 failure
            |                       |
            v                       v
        stop here             retain codebase commit
                              resume pending artifact commit
```

- If only one kind of change is present, create only that commit. If the developer already authorized the exact scope, proceed without asking again.
- On failure, report what succeeded and what remains. Resume from the pending commit. Never report a checkpoint as committed until all required commits succeed.

### Combining artifact changes

- Include related artifact changes in one commit whenever their operations are already authorized and the required checks and approvals are satisfied. Make one proposal for the checkpoint. Authorization to prepare a draft does not approve it.
- Combine these changes when eligible.
  - Feature initiation and initial artifact preparation.
  - Related specification and planning changes.
  - Plan approval and initial Iteration preparation.
  - Final Task completion and Iteration closure.
  - Final Iteration closure and Feature closure.
- Apply each operation's prerequisites in order. Finish earlier checkpoints first. Include authorized closure in the proposed scope and validate it before recording it.
- When codebase changes are present, the codebase commit must succeed before marking the Iteration `done`. Record any approved Feature closure after the final Iteration closes.
- If a later action needs a decision or fails its checks, leave it open and propose or commit the accepted work now. Exclude unaccepted edits even within the same file. Never wait for future work or request extra decisions solely to combine commits.
- If the proposed scope changes, use existing consent only where it still applies. Never extend consent to additional changes or assume consent for part of a conditional request.
- Combine only uncommitted changes. Never amend, rebase, squash or otherwise rewrite history. Whether commits have been pushed has no bearing on the workflow.

### Subjects and reporting

- Codebase subjects follow the target repository's conventions.
- Every proposed or created Shape artifact commit subject must begin with `shape:` or `Shape:`. Match local capitalization and wording where compatible. Default to `shape:`.
- Name the accepted outcome briefly. Spell out `iteration` and `task` or `tasks` when naming numbered work. Put additional context in the body.
  - For preparation, use subjects such as `shape: initiate`, `shape: approve tech spec`, `shape: approve plan` or `shape: plan iteration 1`.
  - For task completion, use the actual numbers. Use ranges only for consecutive Tasks, as in `shape: iteration 1 tasks 2-4 done`. For separate Tasks use `shape: iteration 1 tasks 2, 4 done`.
  - For combined changes, name the furthest accepted outcome, such as `shape: iteration 1 done` or `shape: feature done`. List the full scope in the proposal.
- When reporting completed commits, end the summary with a **Commits** block listing each commit's short hash and exact, unabridged Git subject in creation order.
- Only for commits authorized before the developer saw their exact subjects, add `The commit message can be adjusted if needed.` beneath the eligible entry. If both qualify, use `Either commit message can be adjusted if needed.` beneath the list. This hint grants no authority to rewrite history.
- Put any [follow-up question](#interaction) in the final paragraph.

## Installation and extensions

### Repository-local installation

- Use the [agent-specific installers](./installation.md) for Codex, Claude Code, Gemini CLI and OpenCode. Install equivalent workflow behavior in each agent's native skill layout.
- Keep configuration, templates, per-agent inventories and generated integration snippets under `.shape/`. Generate repository instruction snippets without editing instruction files or committing changes.
- Track shared settings in `config.json` and each agent's managed skills and release in `installations/<agent>.json`. Keep `workspace.json` local and Git-ignored. A null active Feature is valid.
- Use `version` for the configuration schema and `shapeVersion` for the installed Shape release.
- Require `--overwrite` for upgrades. Validate configuration, inventories, source files and destination ownership before replacement. Stop on invalid metadata, conflicting keys or an unowned destination.
- Refresh shared templates and the selected agent's managed installation. Use the shared inventory, per-agent inventory and [retired names](./config-templates/retired-skills.json) to remove obsolete skills even after another agent has upgraded.
- Migrate legacy artifact keys while retaining their values. Preserve custom settings, configured paths, existing documents, workspace state, unrelated skills and other agents' installations.

### Extending Shape

- Each named operation above defines a skill's purpose, inputs and outcome. Keep skills discoverable by intent and independent of exact prompt wording.
- Follow the [skill design principles](./skills/README.md) and [generation guidance](./skills/skill-generation-prompt.md). Use a short imperative name and a corresponding kebab-case Markdown file in `skills/`.
- Define prerequisites, permitted changes, approval boundaries, outputs and next steps. Use literal `YOU MUST` and `YOU MUST NOT` instructions for mandatory workflow boundaries. Reuse the artifact, review and commit rules in this specification.
- Keep [managed skills](./config-templates/config.json), templates, installation guidance, integrations and tests aligned. Register retired names when replacing a skill.

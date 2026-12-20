# Shape Manual

## Workflow at a glance

Shape helps you plan, implement and review a software change with a coding agent. If you're opening a new session, [resume work](#resume-work) to see where you are. For a new Feature, follow these steps.

1. [Start a Feature](#start-a-feature). Shape includes both specifications by default. You can omit either or both.
2. Approve the specifications you selected, first the [Product Specification](#create-the-product-specification) and then the [Technical Specification](#create-the-technical-specification).
3. [Approve the Implementation Plan](#approve-the-plan). Every Feature needs one.
4. [Plan the next Iteration](#plan-an-iteration) and approve its Task breakdown.
5. [Choose one or more Tasks](#implement-tasks) for the agent to implement together.
6. [Review the changes](#review-and-revise) and request revisions as needed. An independent code review is optional.
7. [Accept and commit](#accept-and-commit) the work. Repeat steps 5 to 7 for the remaining Tasks.
8. [Validate and close the Iteration](#finish-an-iteration). Start a [fresh session](#session-discipline) for the next Iteration when practical and repeat from step 4.
9. [Finish the Feature](#finish-the-feature) once all Iterations are complete.

You decide when to proceed, approve a result and authorize a commit. You can give several instructions together. The agent checks each step in order and pauses for any decision still open. Commit each accepted checkpoint, including specification and planning changes.

If requirements or design change, see [Handling changes](#handling-changes). Use the [Daily checklist](#daily-checklist) to pick up unfinished work or the [Quick Start](./quick-start.md) to follow a small fix from start to finish.

**How to use this manual** - Each section below introduces a step, gives a prompt you can copy and suggests alternatives for common situations. **What happens** explains what the agent does and which decisions are yours. **What changes** lists the effects on Shape artifacts, code and, where relevant, your local workspace and Git.

## Resume work

When you open a session in a repository with [Shape installed](./installation.md), start here. Ask your agent where things stand, whether you want to continue a Feature or start a new one.

**Example prompt**

```text
Resume Shape
```

| Situation | What to say |
| --- | --- |
| Select a Feature | `Pick up contact-attachments.` |
| Check progress | `Show status. What's waiting for my review?` |
| Explore the workflow | `Show capabilities. What can I do here?` |

**What happens**

Shape checks the repository for unfinished work. If one Feature is the obvious choice, the agent confirms it briefly. If several are plausible, it asks you to choose. If there is no unfinished work, you can [start a Feature](#start-a-feature).

For an active Feature, the agent starts with the Implementation Plan and follows its references. Look for the current Iteration, completed Tasks, pending reviews or commits and the suggested next step. The agent waits for your instructions before proceeding.

Use `pick up feature` to select a specific Feature. For a read-only check, use `show status` or `show capabilities`. You can ask about capabilities even before starting a Feature.

**If something looks wrong**

- Check the plan, selected specifications, pending Updates and actual Git changes. If the agent picked up the wrong Feature, give it the folder or the repository-relative plan path.
- For a missing file, check `.shape/config.json` and the plan links. Older plans without **Specification Inputs** expect both specifications. Restore or reconcile missing inputs before relying on them. Only an explicit `omitted` entry records an opt-out.
- If a referenced source changed, use the last approved revision. If it is unavailable, pause affected work and [resolve the change](#handling-changes).

**What changes**

- **Shape artifacts** - The plan, specifications and Task checkboxes stay unchanged.
- **Code** - Unchanged.
- **Local workspace** - Picking up a Feature sets `activeFeature` in `.shape/workspace.json` to its repository-relative folder. This file stays out of Git.

## Start a Feature

Use `initiate feature` to give a new change its own folder and draft Implementation Plan. This is when you choose which specifications to prepare.

**Example prompt**

```text
Start a Shape Feature for adding attachments to the contact form.
I have a ticket and a draft of the upload rules.
```

| Situation | What to say |
| --- | --- |
| Default preparation | `Use both specifications. I'll supply notes for each.` |
| Reuse a specification | `Use the product brief and draft the technical design.` |
| Product only | `Change retention rules. Omit the Technical Specification.` |
| Technical only | `Replace the queue adapter. Omit the Product Specification.` |
| Plan only | `Reject blank messages. Omit both specifications.` |

**What happens**

The agent proposes a Feature folder. If you haven't already specified your choices, it asks which specifications to reference or omit. By default, Shape creates local drafts for both. Choose each independently based on whether the requirements or design need substantial refinement or separate approval.

Review the folder and check **Specification Inputs** in the plan. Each entry should link to the selected local file or say `omitted` for an explicit opt-out. Accept and commit the setup and any requested initial drafts together. Each document still needs its own approval.

To reuse a specification, give the agent a name, repository path such as `docs/briefs/attachments.md` or URL. Shape keeps a local reference with the source, relevant sections and reviewed revision or date. Check that the agent read the source and supplemented any gaps, such as a missing delivery proposal or repository constraints. Even if the source was approved elsewhere, you approve the local reference in Shape.

Continue with the first specification you selected, Product before Technical. If you omitted both, go straight to [implementation planning](#approve-the-plan).

**What changes**

- **Shape artifacts** - The new folder contains a draft Implementation Plan and a draft local file for each selected specification. An omitted specification has no file. Referenced sources stay unchanged.
- **Code** - Unchanged.
- **File locations** - New installations put each Feature folder under `docs/implementation/`. Your repository's [configured root and filenames](./installation.md#configure-the-repository) take precedence.

## Create the Product Specification

Use `create product specification` to describe what people should be able to do and how you will know it works. Start with whatever you have, from rough notes or a ticket to a detailed draft.

**Example prompt**

```text
Draft the Product Specification from this ticket.
Include what happens when an attachment is too large.
```

| Situation | What to say |
| --- | --- |
| Use an existing brief | `Use docs/briefs/attachments.md as the Product Specification.` |
| Refine the requirements | `Which upload rules are still ambiguous?` |
| Clarify scope | `Leave multiple attachments for a later Iteration.` |
| Approve requirements | `I approve the Product Specification. Propose the commit.` |

**What happens**

The agent turns your material into a description of the behavior people should see. If details are missing, it asks focused questions. Refine the draft until you can confirm the following points.

- The goal, main user flow and expected result are clear.
- The requirements cover important alternatives, errors and user feedback.
- Acceptance criteria describe observable results.
- The delivery proposal gives each outcome a scope, acceptance criteria and dependencies. For attachments, you might deliver one file first, then several files within a total size limit.
- Exclusions are visible and ambiguities that would affect design are resolved.

The delivery proposal is provisional. Technical design checks feasibility and implementation planning refines the Iterations.

**What changes**

- **Shape artifacts** - Only the local Product Specification changes (default `01-product-specification.md`). Approval moves it from `draft` to `approved`. Record later changes as [Updates](#handling-changes).
- **Code** - Unchanged.

## Create the Technical Specification

Use `create technical specification` to decide how the change fits the existing codebase. If you omitted the Product Specification, give the agent the requirements directly or point to the relevant material.

**Example prompt**

```text
Design attachment delivery using our existing email code.
Check the mail provider's limits before proposing a solution.
```

| Situation | What to say |
| --- | --- |
| Provide requirements directly | `Use the acceptance criteria in this ticket for the design.` |
| Check compatibility | `Which changes would break existing API clients?` |
| Examine risks | `What happens if the mail provider rejects the file?` |
| Approve the design | `I approve the Technical Specification. Propose the commit.` |

**What happens**

If you selected a Product Specification, approve it first. The agent checks the requirements against the existing code and repository guidance, then proposes a design. Before approving it, check the following points.

- The design identifies the components involved, their responsibilities and the interfaces between them.
- It follows local patterns and explains any departure from existing architecture or repository guidance.
- Validation, error handling and important constraints are clear. For example, where does the server enforce the attachment limit?
- The agent has identified the relevant tests and validation commands.
- Important risks and trade-offs are visible. You can plan implementation without guessing how the design should work.

If the design reveals a requirement that needs changing, [update the approved agreement](#handling-changes) before relying on the change.

**What changes**

- **Shape artifacts** - Only the local Technical Specification changes (default `02-technical-specification.md`). Approval moves it from `draft` to `approved`. Record later changes as [Updates](#handling-changes).
- **Code** - Unchanged.

## Approve the plan

Every Feature needs an Implementation Plan. Use `plan implementation` to divide the work into Iterations once the selected specifications are approved, or immediately after initiation if you omitted both.

**Example prompt**

```text
Plan the implementation. What can I try after each Iteration?
Explain any changes to the proposed delivery order.
```

| Situation | What to say |
| --- | --- |
| Fill in missing details | `Record the expected browser and API behavior in the plan.` |
| Reuse supporting material | `Link to the existing test cases and identify gaps.` |
| Approve the plan | `I approve the Implementation Plan. Propose the commit.` |
| Approve and prepare | `Approve the plan and prepare Iteration 1 for review.` |

**What happens**

The agent investigates the repository and proposes a delivery order. If you omitted a specification, check that the plan describes or links to the requirements and design details you would otherwise find there. You review supporting material with the plan. It has no separate Shape approval.

| Section | What to check |
| --- | --- |
| **Specification Inputs** | Each link opens the correct local file. Each omission matches your choice. |
| **Objective** | Together, the plan and its references cover expected behavior, requirements, constraints, design decisions, repository context and acceptance criteria. |
| **Iterations** | Each increment has a goal, a scope and acceptance criteria you can evaluate independently. |
| **Execution Order** | The sequence respects dependencies and matches the proposed Iterations. |

Whenever feasible, plan each Iteration around working software. For example, you could send a message with one attachment and inspect the received file. Parsing files, adding a file picker and testing delivery can be Tasks within that Iteration. If runtime evaluation is impractical, agree on other evidence, such as compatibility checks for a refactoring.

The **Approve and prepare** example authorizes a Task proposal for Iteration 1 alongside plan approval. You still decide whether to approve those Tasks, start implementation and authorize a commit.

**What changes**

- **Shape artifacts** - The agent fills in the Implementation Plan (default `03-implementation-plan.md`) and may add linked notes in the Feature folder. Your approval changes the plan to `approved`. Iterations remain `draft` without Tasks until [Iteration planning](#plan-an-iteration).
- **Code** - Unchanged.

## Session discipline

Start each Iteration in a fresh session when practical. The plan and the repository should give the agent enough context to pick up the work without relying on the previous conversation.

**Example prompt**

```text
I'm starting a fresh session for the next Iteration.
Pick up contact-attachments and check the last committed work.
```

| Situation | What to say |
| --- | --- |
| Recover context from files | `Read the plan and list the decisions that affect this Iteration.` |
| Keep the review focused | `Flag unrelated fixes separately. Leave them out of this diff.` |
| Carry decisions forward | `Record this implementation trade-off for the next session.` |

**What happens**

The agent reads the plan, follows its references and compares the recorded progress with Git. If you resume partway through an Iteration, check which Tasks are still open. Resolve pending review, approval or commit decisions before starting new Tasks.

**What changes**

- **Shape artifacts** - Reading the plan leaves it unchanged. If you ask to record a trade-off within the agreed scope, the agent can add it to **Important Decisions** in the plan.
- **Code** - Opening a session leaves existing changes intact.
- **Local workspace** - [Picking up a Feature](#resume-work) can change the local `activeFeature` selection.

## Plan an Iteration

Use `plan iteration` to break the next draft Iteration of an approved plan into Tasks. Each Task should be easy to review on its own, and together they should deliver an outcome you can evaluate.

**Example prompt**

```text
Break Iteration 1 into reviewable Tasks.
Show how they let me send a message with one attachment.
```

| Situation | What to say |
| --- | --- |
| Use the default order | `Plan the next Iteration.` |
| Check sequencing | `Which Tasks depend on each other?` |
| Separate changes | `Split the API and file picker changes into separate Tasks.` |
| Approve the breakdown | `I approve the Task breakdown. Wait for my selection.` |

**What happens**

Unless you name an Iteration, the agent starts with the next unfinished one in **Execution Order**. For a draft Iteration, it proposes an ordered list of Tasks. If that Iteration is already approved, [resume its existing work](#resume-work).

Check that the work fits one focused session and covers the acceptance criteria without depending on a later Iteration. Separate unrelated changes and resolve sequencing or design questions before approving the breakdown.

**What changes**

- **Shape artifacts** - Only the Implementation Plan changes. On approval, Shape adds unchecked Tasks to **Execution Order**, records agreed decisions and marks the Iteration `approved` in **Iterations** and **Execution Order**. The plan itself stays `approved`.
- **Code** - Unchanged. Commit the approved breakdown before starting implementation.

## Implement Tasks

Once the Iteration is approved, use `implement tasks` to choose one or more Tasks you can review in one sitting. They share one implementation, review, revision, acceptance and commit cycle.

**Example prompt**

```text
Implement tasks 2 and 3 from Iteration 1.
Stop for my review.
```

| Situation | What to say |
| --- | --- |
| First unchecked Task | `Implement the next task.` |
| One specific Task | `Implement only task 2.` |
| All unchecked Tasks | `Implement the remaining tasks.` |

**What happens**

The agent matches your selection to **Execution Order** in the approved Iteration. A clear request to implement specific Tasks authorizes exactly that work. When asking you to choose, Shape lists the available Tasks by number and ends its question with a reminder.

> Shall I proceed with Task 1.2 (you can select one or more tasks to implement and review together)?

Task numbers stay fixed. For older unnumbered lists, count from one and include completed Tasks. Clarify any ambiguous selection, missing dependency or conflict before coding. The agent must stay within the selected scope and flag unrelated issues separately.

The agent implements the selected work, runs the relevant checks and reports any limitations. After presenting the Implementation Summary, it must pause for your review.

| Current state | What happens next |
| --- | --- |
| Awaiting review | Inspect the changes and decide whether you want an independent review. |
| Under revision | The agent addresses findings within the same selection and repeats the relevant checks. |
| Awaiting approval | You decide whether to accept the result or request further changes. |
| Approved, awaiting commit | The agent checks the accepted Tasks. Complete the required commits before starting more Tasks. |

**What changes**

- **Shape artifacts** - The agent may update **Relevant Files** and **Important Decisions** in the Implementation Plan, plus related supporting notes. The plan and Iteration stay `approved`. Task checkboxes stay open until [acceptance](#accept-and-commit).
- **Code** - Only files needed for the selected Tasks change. These can include application code, tests, configuration and documentation.
- **Git** - The changes stay uncommitted during review.

## Review and revise

Inspect the diff and check results. Ask the implementation agent to explain its decisions. If you're satisfied, you can [accept the work](#accept-and-commit) directly. For an optional independent assessment, use `review code` in a fresh session before acceptance.

**Example prompt**

```text
Review the code for the Tasks in this Implementation Summary.
Check the actual changes against the plan and acceptance criteria.
```

| Situation | What to say |
| --- | --- |
| Implementation session | `Walk me through the diff for task 2.` |
| Independent review session | `Check whether direct API requests bypass the file limit.` |
| After review | `Revise the implementation using these findings. Rerun the checks.` |

**What happens**

The reviewer compares the selected Tasks and acceptance criteria with the actual changes. You can switch coding agents as long as the reviewer has access to the same working tree, including staged, unstaged and relevant untracked files.

1. Copy the [Implementation Summary](./quick-start.md#4-review-the-changes) from the implementation session. It names the outcomes, Iteration, Task numbers and approval state.
2. Check the literal repository-root-relative paths. The Implementation Plan comes first even if unchanged, followed by every other modified Shape artifact. Keep custom directories and filenames intact.
3. Paste the summary into the review session with the opening request above.

The reviewer asks for missing context if the scope is unclear. Findings identify blockers (`[P1]`), significant issues (`[P2]`) and lower-risk issues (`[P3]`). `No issues found.` requires a complete review. You still decide whether to accept the work.

Bring findings back to the implementation session. Keep revisions within the selected Tasks, review the new diff and check the refreshed Implementation Summary. If a finding changes the agreed requirements or design, [handle that change](#handling-changes) before continuing affected work.

**What changes**

- **Shape artifacts** - Independent review leaves all files and approvals unchanged. During a requested revision, the implementation agent may update the same plan sections and supporting notes as in [implementation](#implement-tasks).
- **Code** - The reviewer edits nothing. Only the implementation agent makes requested revisions within the selected scope and reruns the checks.
- **Workspace and Git** - The reviewer leaves both unchanged. Findings never count as acceptance.

## Handling changes

A discovery during design, implementation or review can change an earlier agreement. Identify which requirements, design decisions or planned work it affects. You can continue unaffected work while you resolve the change.

**Example prompt**

```text
The mail provider has a lower attachment limit than we expected.
Show me which agreements and planned work this affects.
```

| Situation | What to say |
| --- | --- |
| Requirements or scope | `Draft a Product Specification Update for the new limit.` |
| Design or constraints | `Update the Technical Specification to explain where we enforce it.` |
| Planned work | `Apply the approved limit to the plan. Flag any Task conflicts.` |

**What happens**

The agent traces the impact before editing anything. For example, a lower attachment limit might affect both the message users see and the validation performed by the API.

Use `update product specification` for behavior, scope or user-facing rules. Use `update technical specification` for architecture, interfaces, constraints or design assumptions.

Check each Specification Update for a name, status, date, context, change or decision, and downstream impact. Prefer continuing one draft per document. Recording a draft leaves the current agreement in force. Only approved Updates take effect.

For a changed source, compare the previous and proposed revisions. Check the links, affected sections and impact before approving the new revision.

Check the impact on design, planning and completed work. Approve each affected change in turn.

Use `update implementation plan` to apply approved changes to execution or to revise information supplied through the plan. When a standalone specification was omitted, handle changes to its requirements or design here.

Review any proposed changes to the scope or order of unstarted Iterations and any new draft Iterations. Resolve conflicts with existing Tasks before continuing affected work.

**What changes**

- **Shape artifacts** - Assessment alone leaves files unchanged. A specification change appends an Update, preserving the baseline and approved Updates. A plan change edits the Implementation Plan in place, preserving started and completed Iterations and all existing Tasks.
- **Code** - Unchanged. Implement an approved change through the relevant Tasks.

## Accept and commit

Once you are satisfied with the changes, accept the selected Tasks so the agent can check them off in the plan. You can commit the work yourself or explicitly authorize the agent to do it.

**Example prompt**

```text
I accept tasks 2 and 3.
Mark them complete and propose the commits.
```

| Situation | What to say |
| --- | --- |
| Inspect the proposal | `Show which files and changes go into each commit.` |
| Authorize the proposal | `Create both commits as proposed.` |
| Commit yourself | `I will commit these changes. Wait for me to finish.` |

**What happens**

The agent checks the prerequisites, applies the approved status change and reports the result. If it still needs commit consent, it proposes each subject and scope in the same reply and ends with one yes/no question covering the whole proposal. Review the diff and exclude unrelated staged and unstaged work. The agent proceeds without asking again for commits you already authorized.

| Order when both are needed | Contents | Example subject |
| --- | --- | --- |
| 1. Codebase | Changes outside configured Shape Feature folders, following repository conventions | `Validate attachments before sending mail` |
| 2. Shape artifacts | Accepted changes inside those folders, including progress | `shape: iteration 1 tasks 2-3 done` |

If only one kind of file changed, create one commit. For example, approving the plan on its own produces one artifact commit such as `shape: approve plan`. Artifact subjects must start with `shape:` or `Shape:`. Follow local style and default to `shape:`. Keep the subject short and put additional context in the body.

Combine related artifact changes in one commit when you have already authorized the operations and each has passed its checks. Examples include initiation with initial drafts, related specification and planning changes, or plan approval with preparation of the first Iteration.

If a later action needs a decision, leave it open and commit the accepted work now. Shape never rewrites history to group changes. Branching and integration remain up to you.

**Check the result**

- The **Commits** block ends the summary with short hashes and exact Git subjects in creation order. If you authorized a commit before seeing its subject, the agent adds a brief note that the message can be adjusted. Any follow-up question comes last.
- If the codebase commit fails, stop before the artifact commit. If only the artifact commit fails, keep the codebase commit and retry the pending one.
- Once the commits succeed, the agent asks whether to proceed if the next step still needs your permission. Choose more Tasks or validate the Iteration if all its Tasks are complete.

**What changes**

- **Shape artifacts** - The agent checks off only the accepted Tasks in the Implementation Plan's **Execution Order**. Closing an Iteration or Feature requires separate validation and approval.
- **Code** - Acceptance leaves the reviewed implementation intact.
- **Git** - With your authorization, the agent commits accepted codebase changes first and Shape artifacts second. If you commit yourself, use the same order.

## Finish an Iteration

Once you have accepted all the Tasks, use `finish iteration` to check whether the delivered behavior meets the Iteration's acceptance criteria.

**Example prompt**

```text
Check Iteration 1 against its acceptance criteria.
How can I verify attachment delivery? What remains untested?
```

| Situation | What to say |
| --- | --- |
| Try the outcome | `Show me how to inspect the file in the development mailbox.` |
| Keep work open | `Delivery failed. Keep Iteration 1 open and explain the gap.` |
| Accept the outcome | `I approve closing Iteration 1. Mark it done.` |

**What happens**

The agent compares the result with the Iteration goal and reports what it verified and what remains untested. Confirm the plan shows all Tasks checked off and earlier checkpoints are committed. Try the running software when possible or assess the agreed alternative evidence. Keep the Iteration open if validation fails.

You accept the outcome by approving closure. Shape requires no separate manual test.

After committing closure, [resume work](#resume-work) on the next Iteration. If all Iterations are complete, you can ask to finish the Feature.

**What changes**

- **Shape artifacts** - After validation and your approval, the agent marks the Iteration `done` in **Iterations** and **Execution Order**. It refreshes file references and notes as needed. The Implementation Plan stays `approved` until Feature closure.
- **Code** - Unchanged. Fixes require a separate implementation request.

## Finish the Feature

When all Iterations have been validated and marked `done`, use `finish feature` to check the whole change against the Implementation Plan and resolve any remaining decisions.

**Example prompt**

```text
Check the delivered Feature against the Implementation Plan.
Flag unresolved work or draft Updates before I approve closure.
```

| Situation | What to say |
| --- | --- |
| Check delivery | `Show which Iteration delivered each agreed outcome.` |
| Confirm readiness | `Are any decisions or commits still pending?` |
| Approve closure | `I approve Feature closure. Propose the final artifact commit.` |

**What happens**

The agent checks the delivered work against the plan and looks for unfinished implementation, review or approval decisions. Resolve any draft Specification Updates explicitly. Check that the only pending repository changes belong to the final checkpoint.

Final Task completion, Iteration closure and Feature closure can share one artifact commit when you explicitly approve each applicable step and validation succeeds. Any required codebase commit must succeed before the agent records Iteration closure, followed by Feature closure.

**What changes**

- **Shape artifacts** - After your approval, the agent marks the Implementation Plan `done`. Selected specifications remain `approved`.
- **Code** - Unchanged.
- **Local workspace** - Shape sets `activeFeature` to `null` in `.shape/workspace.json`.
- **Git** - Confirm completion only after the final artifact commit succeeds and the working tree is clean.

## Daily checklist

Use this checklist when you pick up work, pause for review or hand over to another session. Start with the item that matches where you are in the workflow.

**Example prompt**

```text
Before we move on, check the plan against the working tree.
What still needs my attention?
```

| Situation | What to say |
| --- | --- |
| Starting the day | `What was the last change we accepted?` |
| Before switching sessions | `Does the plan reflect the decisions we made today?` |
| After a commit | `What is the next unfinished Task or Iteration?` |

**What happens**

The agent compares the current plan with the working tree and points out any unfinished decisions. Use the links below to return to the step that needs attention.

- [ ] **Starting a session** - Confirm the [active Feature and current status](#resume-work). What decision is pending?
- [ ] **Before coding** - Check the selected inputs, approved plan and approved Iteration. Which [Tasks](#implement-tasks) have you authorized?
- [ ] **After implementation** - Inspect the diff and checks. Are any [review findings](#review-and-revise) unresolved?
- [ ] **When something changes** - Have you [updated the affected agreements](#handling-changes) and checked downstream impact?
- [ ] **Before moving on** - Confirm acceptance, Task checkboxes and [completed commits](#accept-and-commit).
- [ ] **At Iteration end** - Can you [accept the outcome](#finish-an-iteration) and close the Iteration?

For a refresher on the documents and their status values, see [Basic Concepts](./basic-concepts.md).

**What changes**

- **Shape artifacts** - Checking progress leaves the plan, specifications and Task checkboxes unchanged.
- **Code** - Unchanged. Ask separately for any follow-up work.

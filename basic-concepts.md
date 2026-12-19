# Shape

**Shape is a small AI-assisted software development workflow implemented as a set of agent skills.**

It helps teams and individuals build software with an AI coding agent in a way that stays structured and reviewable. Each skill gives the agent instructions for one part of the work, such as preparing a specification, planning implementation or reviewing code.

You describe the change you want. The agent helps you capture it in a small set of documents in your repository, then implements the work you select. You own the requirements, design and acceptance decisions.

## Core idea

Shape is built around the **Feature** as its main unit of work. A Feature can be a new capability, a bug fix, a refactoring or a maintenance change.

### 1. Feature artifacts

Suppose you ask your coding agent to add file attachments to an existing contact form. When you start the Feature, Shape creates a folder in your repository. With the default settings, it contains three Markdown files.

```text
docs/implementation/042-contact-attachments/
  01-product-specification.md
  02-technical-specification.md
  03-implementation-plan.md
```

These documents are the **artifacts** of the Feature. The agent creates and updates them under your guidance. They preserve intent, design and progress in a form that survives individual sessions.

- **[Product Specification](./workflow-templates/product-specification-template.md) - What should we build?** It defines the expected behavior, scope and acceptance criteria. Which files can people attach? What happens when a file is too large? What should the recipient receive? It also proposes an initial delivery order.
- **[Technical Specification](./workflow-templates/technical-specification-template.md) - How should we build it?** It describes how the design fits the existing codebase, including how the browser sends files, where the server checks their size and how the email service delivers them.
- **[Implementation Plan](./workflow-templates/implementation-plan-template.md) - How do we get there, and where are we now?** It breaks delivery into Iterations, each with a goal, scope and acceptance criteria. As work progresses, it records Tasks, their completion, important decisions and relevant files.

You can write either specification with Shape or reference an existing document. For example, the local Product Specification can link to your team’s product brief and identify the relevant sections and reviewed revision. You approve each selected specification before implementation planning.

**Both standalone specifications are included by default.** You can omit either or both when starting a Feature. Separate documents are useful when requirements or design need discussion and approval in their own right. For a small fix such as rejecting empty contact messages, you might go straight to planning.

**The Implementation Plan is always required.** It is the starting point for implementation. Its `Specification Inputs` section links to each selected specification or records `omitted` for an explicit opt-out. When you omit a specification, the plan must still describe or link to the necessary requirements, design decisions and acceptance criteria. You review that information with the plan.

### 2. Execution units

You first approve the overall plan, then agree on the Tasks for one Iteration at a time. Here is how the `Execution Order` section of the contact form plan might look after you accept the first Task.

```markdown
- Iteration 1 - Send a message with one attachment (approved)
  - [x] Task 1 - Accept and validate one file in the API
  - [ ] Task 2 - Add a file picker and show validation errors
  - [ ] Task 3 - Deliver the attachment by email and test receipt
- Iteration 2 - Send several attachments within a total size limit (draft)
```

An **Iteration** is a coherent, independently verifiable increment of the Feature. Whenever feasible, you should be able to evaluate it in running software. At the end of Iteration 1 you can submit the form, open the email and check the attached file without waiting for multiple-file support. If running the software is impractical, agree on other evidence you can assess.

A **Task** is a concrete implementation step inside an approved Iteration. Each Task should produce a change small enough to review. The API change above can be reviewed and accepted on its own, even while the form still lacks a file picker.

### 3. Agent and developer attention

- **Agent context.** Each Iteration should be small enough for one focused agent session. Start the next Iteration in a fresh session when practical. The agent can pick up the Feature from the plan, follow its references and see what has already been accepted.
- **Developer attention.** Choose how much code you want to review at once. In the example, you could ask the agent to implement Task 2 alone or Tasks 2 and 3 together. The selected Tasks share one implementation, review, revision, acceptance and commit cycle.

After implementation, the agent provides an **Implementation Summary**. It describes the changes, names the Iteration and Tasks, and lists full paths from the repository root to the plan and any other modified Shape artifacts. For an independent, read-only review, paste it into a fresh session with access to the same changes. You decide whether to request revisions or accept the work.

## How decisions and progress are preserved

- **Approved specifications** preserve the original agreement. If implementation reveals a lower attachment limit at the email provider, the agent can propose a Specification Update describing the impact. The Update is appended to the specification and takes effect only after you approve it.
- **The Implementation Plan** evolves in place. You approve changes to the plan when an agreement changes. During execution, the agent checks off accepted Tasks and keeps decisions and file references current.

Accepted progress is committed to the repository. When both code and Shape artifacts change, the codebase commit comes first and the artifact commit follows. You can commit the changes yourself or explicitly authorize the agent to do so.

## Status vocabulary

An approved plan tells you what you have agreed to build. The Task checkboxes tell you how much of it you have accepted.

| Record | States | What changes it |
| --- | --- | --- |
| Selected specification or Update | `draft` → `approved` | You approve the specification or individual Update. |
| Implementation Plan | `draft` → `approved` → `done` | You approve the overall delivery plan, then close the Feature after all Iterations finish. |
| Iteration | `draft` → `approved` → `done` | You approve the Task breakdown, then accept the validated Iteration outcome. |
| Task | `[ ]` → `[x]` | You accept the implementation. |

In the example, Iteration 1 stays `approved` while work is under way. Even after all three Tasks are checked, you still need to validate and accept the outcome before closing the Iteration.

Try the [Quick Start](./quick-start.md) for a small fix or see the [Manual](./manual.md) for day-to-day requests.

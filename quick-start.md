# Shape Quick Start

Try Shape on a small fix in a repository with an existing contact form. [Install Shape](./installation.md) for your coding agent, then start a session in the target repository. Use ordinary requests like the ones below. Review each result before giving the next instruction.

## 1. Describe the fix

```text
Start a Shape feature called contact-validation.
Our contact form accepts messages containing only spaces.
Reject blank messages in the browser and the API.
Preserve the text of valid messages.
Omit both standalone specifications.
```

Shape normally prepares a Product Specification and a Technical Specification. This fix follows existing validation patterns, so you can omit both. Shape creates just the draft Implementation Plan in the new Feature folder. With the default settings, look for `docs/implementation/contact-validation/03-implementation-plan.md`.

Check that the plan records both inputs as `omitted`. The application code and tests are unchanged. At each checkpoint, review the proposed commit and authorize it or commit the accepted changes yourself.

## 2. Agree on the outcome

```text
Plan the implementation.
Check the existing validation and test conventions first.
```

The agent reads the existing code and tests and updates the same plan. Look for the validation rules under **Objective** and one draft Iteration with three acceptance criteria you can try in the running app.

- Enter only spaces. The form shows an error without sending the message.
- Send the same input directly to the API. It rejects the request without sending email.
- Submit a valid message. Its original text reaches the development mailbox.

Review the plan and any linked material. Approval moves the plan to `approved`. Commit it with Iteration 1 still in `draft`, ready for Task planning. No code or tests change yet.

## 3. Choose the work

Start a fresh session for the Iteration.

```text
Pick up contact-validation and plan Iteration 1.
```

Picking up the Feature sets `activeFeature` in your local `.shape/workspace.json`. The agent then proposes Tasks like these.

- [ ] Task 1 — Reject blank messages in the API and test direct requests.
- [ ] Task 2 — Show the validation error in the form and test submission.

On your approval, the agent marks Iteration 1 `approved` in the Implementation Plan and adds the unchecked Tasks under **Execution Order**. Commit the plan. The workspace file stays local. The agent ends its task-selection question with a parenthetical reminder.

```text
Which tasks should I implement (you can select one or more tasks to implement and review together)?
```

For this small fix, choose both. This request authorizes changes to the API validator, the form and their tests. Both Tasks stay unchecked until you accept the work.

```text
Implement tasks 1 and 2. Stop for my review.
```

## 4. Review the changes

Inspect the browser and API changes and the regression tests. Check that valid messages keep their original text. The agent may update **Relevant Files** or **Important Decisions** in the plan. The handover includes the plan path even when the file is unchanged.

```markdown
## Implementation Summary

**Implemented**
- Rejected blank messages in the form and API.
- Added regression tests for blank input and preservation of valid text.

Implemented tasks 1 and 2 from Iteration 1.

**Shape artifacts**
- `docs/implementation/contact-validation/03-implementation-plan.md`

The implementation is ready for review and approval.
```

For an independent review, open a fresh session with access to the same working tree. Paste the summary and ask the agent to review the code. The reviewer leaves the code, tests, plan and workspace unchanged.

Bring any findings back to the implementation session. If you request revisions, the agent updates the affected code or tests, reruns the checks and refreshes the summary. Review the new diff.

## 5. Accept and finish

```text
I accept tasks 1 and 2. Mark them complete and propose the commits.
```

Acceptance checks off Tasks 1 and 2 in the plan. Review the proposal and authorize two commits in order. The first records the form, API and test changes. The second records the updated Implementation Plan.

Ask to finish Iteration 1. Try the three cases above before approving closure and committing the Iteration as `done`. Then ask to finish the Feature. Your approval marks the plan itself `done` and clears `activeFeature` in the local workspace. Confirm the final plan change is committed and the working tree is clean.

For larger features, see the [Manual](./manual.md) for specification choices, multiple Iterations and changes to approved work.

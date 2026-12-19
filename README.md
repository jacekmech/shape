# Shape

Shape is a lightweight, specification-driven workflow for AI-assisted software development. It fits into your existing engineering process and works with Codex, Claude Code, Gemini CLI and OpenCode.

- **Specify the change.** Start with Product and Technical Specifications by default. Write them with the agent, reference existing documents or omit either or both. One mandatory Implementation Plan captures or links to any requirements and design details still needed.
- **Plan an outcome you can try.** Each Iteration should deliver something you can evaluate in running software whenever feasible. Break it into small, reviewable Tasks.
- **Choose what to implement together.** Select one or more Tasks. Review the diff, optionally get an independent read-only review in a fresh session, and request revisions before accepting the work.

You own the requirements, design and acceptance decisions. The repository records approved work and progress across sessions. Codebase changes and Shape artifacts have separate commits.

## Repository guide

- [Installation](./installation.md) covers setup, configuration and upgrades.
- [Quick Start](./quick-start.md) walks through a small fix from initiation to acceptance.
- [Basic Concepts](./basic-concepts.md) explains Features, Iterations, Tasks and artifact states.
- [Manual](./manual.md) covers day-to-day requests, handovers and changes to approved work.
- [Design](./design.md) defines the workflow and its approval boundaries.
- [Workflow templates](./workflow-templates/) and [configuration templates](./config-templates/) provide the files installed in each repository.
- [Skills](./skills/) include the individual operations, [design principles](./skills/README.md) and [generation prompt](./skills/skill-generation-prompt.md).

## Comparison with other workflows

### Shape vs. GSD

[GSD](https://github.com/gsd-open/get-shit-done-redux) provides an end-to-end project delivery workflow, while Shape focuses on software development within an existing engineering process.

- **Scope** - Shape covers software development. GSD also covers project discovery, research, roadmaps and release management.
- **Specifications** - Shape uses product and technical specifications as implementation inputs. GSD maintains a broader set of project, research and planning artifacts.
- **Execution** - Shape emphasizes developer-directed iterations, tasks and acceptance. GSD automates execution and verification and guides human acceptance testing.
- **Git** - Shape remains branching-model agnostic. GSD provides integrated branching and shipping workflows.

### Shape vs. GitHub Spec Kit

[GitHub Spec Kit](https://github.com/github/spec-kit) and Shape are both specification-driven development workflows, with Shape emphasizing simplicity, flexibility and incremental implementation.

- **Scope** - Shape provides a focused development workflow. Spec Kit provides a broader, extensible development framework.
- **Specifications** - Shape supports authored or referenced specifications and details embedded in the plan. Spec Kit's standard workflow relies on dedicated specification artifacts.
- **Execution** - Shape uses one evolving Implementation Plan organized into independently verifiable iterations. Spec Kit uses separate planning and task artifacts.
- **Git** - Shape remains branching-model agnostic. Spec Kit provides optional Git workflow integration.

## Version History

- `v0.6` (in development) makes standalone specifications independently optional, plans Iterations around outcomes developers can evaluate and lets developers select Tasks to implement together. Implementation Summaries include complete artifact paths for independent review. Related approved artifact changes share a checkpoint commit with a short `shape:` or `Shape:` subject.
- `v0.5` introduced concise Batch Summaries, an optional read-only `review code` skill and a consistent final question when a skill needs input or approval. Upgrades preserve configured artifact filenames, including legacy defaults.
- `v0.4` introduced Product and Technical Specifications, delivery Iterations, `docs/implementation` defaults, existing-document references and upgrade-safe installation with obsolete skill removal.
- `v0.3` unified artifact states around Implementation Plans and Slice Plans, refreshed installation and removed repository readiness checks.
- `v0.2` clarified software development terminology and strengthened workflow boundaries.
- `v0.1` introduced PRD, Technical Concept and Implementation Plan support and the initial skill set.

[Upgrade existing projects](./installation.md#upgrade-an-existing-installation) with `--overwrite` to keep configured paths and existing documentation.

## License

[MIT](./LICENSE)

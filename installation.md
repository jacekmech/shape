# Shape installation

Install Shape in each target repository. Use Bash and standard POSIX tools including `awk`. Keep the scripts and helpers together in the Shape source checkout.

## Install for your agent

From the Shape checkout, run the command for your agent. Replace `../my-project` with the path to the existing target repository. The first path is the Shape source root and the second is the target root.

| Agent | Command | Installed skills |
| --- | --- | --- |
| Codex | `bin/install-codex.sh . ../my-project` | `.codex/skills/` |
| Claude Code | `bin/install-claude.sh . ../my-project` | `.claude/skills/` |
| Gemini CLI | `bin/install-gemini.sh . ../my-project` | `.agents/skills/` |
| OpenCode | `bin/install-opencode.sh . ../my-project` | `.opencode/skills/` |

Each installer copies shared configuration and workflow templates into `.shape/`, installs one `<skill-name>/SKILL.md` per managed skill and generates an instruction snippet. The scripts leave repository instructions and Git commits to you.

If Shape is already installed, including for a different agent, follow the [upgrade procedure](#upgrade-an-existing-installation) for each additional agent.

## Connect the repository instructions

Copy the generated snippet from `.shape/generated/` into the indicated file at the target repository root. Create the file if needed. Keep existing project instructions and replace any previous Shape block for that agent.

| Agent | Generated snippet | Instruction file |
| --- | --- | --- |
| Codex | `agents-codex-snippet.md` | `AGENTS.md` |
| Claude Code | `claude-shape-snippet.md` | `CLAUDE.md` |
| Gemini CLI | `gemini-shape-snippet.md` | `GEMINI.md` |
| OpenCode | `opencode-shape-snippet.md` | `AGENTS.md` |

Codex and OpenCode share `AGENTS.md`. Keep the correct skill path for each agent. When `AGENTS.md` already exists, the Claude snippet includes `@AGENTS.md`. Avoid duplicating an existing import.

## Configure the repository

Review `.shape/config.json` before initiating the first Feature. The [starter configuration](./config-templates/config.json) defines these defaults.

| Setting | Default |
| --- | --- |
| `featuresRoot` | `docs/implementation` |
| `artifacts.productSpecification` | `01-product-specification.md` |
| `artifacts.technicalSpecification` | `02-technical-specification.md` |
| `artifacts.implementationPlan` | `03-implementation-plan.md` |

Use a repository-relative root and keep all three filename settings, even if some Features omit specifications. Each Feature has its own folder under this root. Initiation creates the plan and the selected local specification files. The plan records each selection under `## Specification Inputs`. See the [Manual](./manual.md#start-a-feature) for the available choices.

Keep existing settings aligned with the documents they describe. Changing a setting does not move files. The installer manages `skills.managed`, the configuration schema (`version`) and installed release (`shapeVersion`).

### What to commit

- Review and commit shared `.shape/` files, including `config.json`, `.gitignore`, `README.md`, `workflow-templates/`, `generated/` and each `installations/<agent>.json` inventory. The inventories record managed skill names and the installed release per agent.
- Include the repository instructions and installed skills. Check repository ignore rules for the agent directories.
- Keep `.shape/workspace.json` local. Shape's `.gitignore` excludes it. The `activeFeature` value is a repository-relative folder or `null` when no Feature is active.
- Commit Feature artifacts separately from codebase changes as described in the [Manual](./manual.md#accept-and-commit).

## Upgrade an existing installation

Run the installer from the desired Shape checkout with `--overwrite`. For example, to upgrade Codex and Claude Code in one repository, run both commands.

```bash
bin/install-codex.sh --overwrite . ../my-project
bin/install-claude.sh --overwrite . ../my-project
```

1. Repeat for every agent you use. Each run refreshes the shared files, the selected agent's skills, inventory and generated snippet. Other agents keep their own installations until you update them.
2. [Replace the instruction blocks](#connect-the-repository-instructions) with the refreshed snippets. Change any custom instructions that invoke `implement batch` to `implement tasks`. The installer removes the retired skill.
3. Review the diff, verify the installation and commit the updated files.

### What changes on upgrade

- Shape replaces managed templates and skills. Review local customizations before overwriting. The installer uses shared and per-agent inventories plus [retired names](./config-templates/retired-skills.json) to remove obsolete skills. Unrelated skills are preserved.
- Custom configuration, `featuresRoot` and artifact filenames are retained. Legacy keys `prd` and `technicalConcept` migrate to `productSpecification` and `technicalSpecification` with their values intact.
- Existing Feature documents and local workspace state stay in place. PRD, Technical Concept and Slice Plan artifacts remain usable. No document migration is required.
- Older plans without `## Specification Inputs` still require both specifications. Missing or incomplete files need attention. Only explicit `omitted` entries indicate an opt-out.

If an upgrade stops during validation, check for missing configuration, malformed metadata, conflicting old and new artifact keys, or a destination owned by an unrelated skill. Restore or reconcile the affected files before retrying.

## Verify the installation

Start a fresh agent session in the target repository. Ask to `show capabilities` and check for `implement tasks` and `review code`. Ask to `show status` to check that the agent resolves the configured Feature folder and any existing work. A new installation can have no active Feature.

To check the installers themselves, run `bash tests/install.sh` from the Shape checkout. The tests use temporary directories and exercise all four agents, including sequential upgrades, preservation of existing projects and failures before replacement.

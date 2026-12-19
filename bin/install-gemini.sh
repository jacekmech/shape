#!/usr/bin/env bash

set -euo pipefail

SCRIPT_NAME="$(basename "$0")"
OVERWRITE=0

usage() {
    cat <<'USAGE'
Usage:
  install-gemini.sh [--overwrite] <shape-root> <target-root>

Arguments:
  <shape-root>   Path to the Shape source repository
  <target-root>  Path to the target repository where Shape should be installed

Options:
  --overwrite    Replace the existing Shape installation in <target-root> while
                 preserving project documents, configured paths, and workspace state.
                 Previous and retired Shape skills for this agent are removed
                 before installing the new skill set.

What this script does:
  1. Installs the generic Shape layer into <target-root>/.shape/
  2. Copies workflow templates into <target-root>/.shape/workflow-templates/
  3. Installs Gemini-native skills into <target-root>/.agents/skills/
  4. Generates a pasteable GEMINI.md snippet at:
       <target-root>/.shape/generated/gemini-shape-snippet.md

What this script does NOT do:
  - It does not patch GEMINI.md
  - It does not commit any changes
  - It stops if Shape is already installed unless --overwrite is provided

Expected Shape source layout:
  <shape-root>/
    config-templates/
      README.md
      gitignore
      config.json
      workspace.json
    workflow-templates/
    skills/

Examples:
  install-gemini.sh ~/src/shape ~/src/my-app
  install-gemini.sh . ../demo-repo
  install-gemini.sh --overwrite . ../demo-repo
USAGE
}

fail() {
    echo "ERROR: $*" >&2
    exit 1
}

info() {
    echo "==> $*"
}

warn() {
    echo "WARNING: $*" >&2
}

require_dir() {
    local path="$1"
    local label="$2"
    [[ -d "$path" ]] || fail "$label does not exist or is not a directory: $path"
}

require_file() {
    local path="$1"
    local label="$2"
    [[ -f "$path" ]] || fail "$label is missing: $path"
}

copy_if_missing() {
    local src="$1"
    local dest="$2"

    if [[ -e "$dest" ]]; then
        warn "Skipping existing file: $dest"
    else
        mkdir -p "$(dirname "$dest")"
        cp "$src" "$dest"
        info "Copied: $dest"
    fi
}

copy_managed_file() {
    local src="$1"
    local dest="$2"
    local preserve_existing="${3:-0}"

    if [[ -e "$dest" ]]; then
        if [[ "$preserve_existing" -eq 1 ]]; then
            warn "Preserving existing file: $dest"
            return
        fi

        if [[ "$OVERWRITE" -eq 1 ]]; then
            mkdir -p "$(dirname "$dest")"
            cp "$src" "$dest"
            info "Overwritten: $dest"
        else
            warn "Skipping existing file: $dest"
        fi
    else
        mkdir -p "$(dirname "$dest")"
        cp "$src" "$dest"
        info "Copied: $dest"
    fi
}

remove_path_if_exists() {
    local path="$1"
    local label="$2"

    if [[ -e "$path" || -L "$path" ]]; then
        rm -rf -- "$path"
        info "Removed existing $label: $path"
    fi
}


trim() {
    local value="$1"
    value="${value#"${value%%[![:space:]]*}"}"
    value="${value%"${value##*[![:space:]]}"}"
    printf '%s' "$value"
}

extract_skill_title() {
    local src_file="$1"
    local title

    title="$(awk '
        /^# / {
            sub(/^# /, "", $0)
            print
            exit
        }
    ' "$src_file")"

    printf '%s' "$(trim "$title")"
}

extract_skill_purpose() {
    local src_file="$1"
    local purpose

    purpose="$(awk '
        BEGIN {
            in_purpose = 0
        }

        /^## Purpose[[:space:]]*$/ {
            in_purpose = 1
            next
        }

        /^## / {
            if (in_purpose) {
                exit
            }
        }

        {
            if (in_purpose) {
                if ($0 ~ /^[[:space:]]*$/) {
                    next
                }

                line = $0
                sub(/^[[:space:]]*-[[:space:]]*/, "", line)
                sub(/^[[:space:]]*\*[[:space:]]*/, "", line)
                gsub(/^[[:space:]]+|[[:space:]]+$/, "", line)

                if (line != "") {
                    print line
                    exit
                }
            }
        }
    ' "$src_file")"

    printf '%s' "$(trim "$purpose")"
}

fallback_skill_name_from_filename() {
    local src_file="$1"
    local base_name

    base_name="$(basename "$src_file" .md)"
    printf '%s' "${base_name//-/ }"
}

yaml_escape() {
    local value="$1"
    value="${value//\\/\\\\}"
    value="${value//\"/\\\"}"
    printf '%s' "$value"
}

install_gemini_skill() {
    local src_file="$1"
    local skills_root="$2"

    local base_name skill_dir skill_md skill_name skill_description
    base_name="$(basename "$src_file" .md)"
    skill_dir="$skills_root/$base_name"
    skill_md="$skill_dir/SKILL.md"

    skill_name="$(extract_skill_title "$src_file")"
    skill_description="$(extract_skill_purpose "$src_file")"

    if [[ -z "$skill_name" ]]; then
        skill_name="$(fallback_skill_name_from_filename "$src_file")"
        warn "Falling back to filename-derived skill name for: $src_file"
    fi

    if [[ -z "$skill_description" ]]; then
        skill_description="Shape workflow skill: $skill_name"
        warn "Falling back to generic skill description for: $src_file"
    fi

    mkdir -p "$skill_dir"

    if [[ -e "$skill_md" ]]; then
        warn "Skipping existing Gemini skill: $skill_md"
        return
    fi

    {
        echo "---"
        echo "name: $base_name"
        echo "description: \"$(yaml_escape "$skill_description")\""
        echo "---"
        echo
        cat "$src_file"
    } > "$skill_md"

    info "Installed Gemini skill: $skill_md"
}

generate_gemini_snippet() {
    local snippet_path="$1"
    local target_root="$2"

    mkdir -p "$(dirname "$snippet_path")"

    {
        cat <<'SNIPPET'
<!-- Shape / Gemini integration: start -->

## Shape workflow

This repository uses the Shape workflow for AI-assisted software development.

Shape is a step-by-step workflow with explicit approval boundaries.

When working in this repository:

- Follow the default Shape step order unless the user explicitly asks for another supported Shape operation.
- Treat each Shape operation as a separate boundary.
- Do not move to the next Shape operation without explicit user approval.
- Do not silently combine multiple Shape operations into one step.
- Keep the commit boundary between Shape operations, subject to the exception for the final tasks below.
- When the approved diff includes files both inside and outside configured Shape feature folders, YOU MUST propose the codebase commit first and the Shape artifact commit second, with one consent question for both. If the approved diff contains only one kind of change, propose one commit.
- Each Shape artifact commit subject MUST identify the Shape changes. Use `shape:` where it fits repository conventions.
- When the user explicitly approves closing the Iteration with its final tasks, follow the closure procedure in `finish iteration`. Complete the closure checks and commit the codebase changes before marking the Iteration done. Record closure with the final task updates in the Shape commit.
- At an accepted checkpoint, review the scoped diff. If you still need commit consent, YOU MUST report the change and propose the commit subject and scope in the same reply. End with one yes/no question asking whether to create the proposed commit or commits.
- An explicit request to change a status authorizes that transition once its preconditions are met. It leaves commit consent pending unless the user also explicitly asks you to commit the scoped changes. If they already did, proceed with the authorized commit without asking again.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order. Put any follow-up question in its own final paragraph after the block and any adjustment hint.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- `implement tasks` covers the selected tasks through review, revision, acceptance and commit. Require explicit acceptance before checking tasks and explicit consent before committing.
- Do not mark tasks done before explicit approval, and do not commit without explicit user instruction.
- Never deviate from the workflow, e.g. by skipping a required step, combining two steps or implementing two iterations in one go.
- Whenever asking the user to select tasks for implementation, YOU MUST display this exact sentence before the final question:

> You can select one or more tasks to implement and review together.

Default Shape step order:
1. initiate feature
2. create product specification (if selected)
3. create technical specification (if selected)
4. plan implementation
5. plan iteration
6. implement tasks
7. finish iteration
8. finish feature

Before acting:

- Read `.shape/config.json` to understand the configured Shape feature root and canonical artifact filenames.
- Resolve filenames from configuration; legacy `prd`/`technicalConcept` keys, `01-prd.md`/`02-tech-concept.md`, and Slice Plan headings remain valid without document migration.
- At initiation, offer both specifications by default. The user may omit either or both. Always create the Implementation Plan.
- For an existing feature, read `## Specification Inputs` in the plan first. Skip only entries marked `omitted`. Older plans without this section require both specifications. Report missing required files.
- For referenced specifications, read the linked source and reviewed revision before dependent work; use the reference template rules for source changes.
- Treat `.shape/workspace.json` as transient local workspace state. Do not rely on it as committed project state.
- Use `.shape/workflow-templates/` as the canonical source for workflow artifact templates.
- Treat feature folders under the configured feature root as the primary Shape work units.
- Use installed Gemini CLI skills from `.agents/skills/` when a matching Shape workflow operation applies.

Default feature filenames:
- `01-product-specification.md` (if selected)
- `02-technical-specification.md` (if selected)
- `03-implementation-plan.md` (required)

Do not invent alternative artifact naming or layout if the configured Shape files already exist.

<!-- Shape / Gemini integration: end -->
SNIPPET
    } > "$snippet_path"

    info "Generated GEMINI.md snippet: $snippet_path"
}

main() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            -h|--help)
                usage
                exit 0
                ;;
            --overwrite)
                OVERWRITE=1
                shift
                ;;
            --)
                shift
                break
                ;;
            -*)
                usage
                echo >&2
                fail "Unknown option: $1"
                ;;
            *)
                break
                ;;
        esac
    done

    [[ $# -eq 2 ]] || {
        usage
        echo >&2
        fail "Expected <shape-root> and <target-root>"
    }

    local shape_root target_root
    shape_root="$(cd "$1" && pwd)"
    target_root="$(cd "$2" && pwd)"

    require_dir "$shape_root" "Shape source root"
    require_dir "$target_root" "Target root"

    local shape_config_templates="$shape_root/config-templates"
    local shape_workflow_templates="$shape_root/workflow-templates"
    local shape_skills="$shape_root/skills"

    require_dir "$shape_config_templates" "Shape config-templates"
    require_dir "$shape_workflow_templates" "Shape workflow-templates"
    require_dir "$shape_skills" "Shape skills"

    require_file "$shape_config_templates/README.md" "config-templates/README.md"
    require_file "$shape_config_templates/gitignore" "config-templates/gitignore"
    require_file "$shape_config_templates/config.json" "config-templates/config.json"
    require_file "$shape_config_templates/workspace.json" "config-templates/workspace.json"

    local target_shape="$target_root/.shape"
    local target_shape_generated="$target_shape/generated"
    local target_shape_workflow_templates="$target_shape/workflow-templates"
    local target_gemini_skills="$target_root/.agents/skills"

    if [[ -e "$target_shape" && "$OVERWRITE" -ne 1 ]]; then
        fail "Shape already appears to be installed at: $target_shape. Re-run with --overwrite to replace the managed Shape installation."
    fi

    require_file "$shape_root/bin/install-common.sh" "shared installer"
    require_file "$shape_root/bin/install-config.awk" "config migration helper"
    require_file "$shape_config_templates/retired-skills.json" "retired skill inventory"
    source "$shape_root/bin/install-common.sh"
    prepare_shape_install "gemini" "$target_gemini_skills" "$shape_root" "$target_root"

    if [[ "$OVERWRITE" -eq 1 ]]; then
        info "Preparing overwrite of existing Shape + Gemini installation"
        while IFS= read -r skill_name; do
            [[ -n "$skill_name" ]] || continue
            remove_path_if_exists "$target_gemini_skills/$skill_name" "Gemini skill"
        done < "$SHAPE_INSTALL_STAGE/cleanup.txt"

        remove_path_if_exists "$target_shape/README.md" "Shape file"
        remove_path_if_exists "$target_shape/.gitignore" "Shape file"
        remove_path_if_exists "$target_shape_workflow_templates" "workflow templates"
    fi

    info "Installing generic Shape layer"
    mkdir -p "$target_shape"
    mkdir -p "$target_shape_workflow_templates"

    copy_managed_file "$shape_config_templates/README.md" "$target_shape/README.md"
    copy_managed_file "$shape_config_templates/gitignore" "$target_shape/.gitignore"
    copy_managed_file "$shape_config_templates/workspace.json" "$target_shape/workspace.json" 1

    info "Installing workflow templates"
    while IFS= read -r -d '' template_file; do
        copy_if_missing "$template_file" "$target_shape_workflow_templates/$(basename "$template_file")"
    done < <(find "$shape_workflow_templates" -maxdepth 1 -type f -name '*.md' -print0)

    info "Installing Gemini-native skills"
    mkdir -p "$target_gemini_skills"
    while IFS= read -r skill_name; do
        [[ -n "$skill_name" ]] || continue

        local skill_file="$shape_skills/$skill_name.md"
        require_file "$skill_file" "managed skill: $skill_name"
        install_gemini_skill "$skill_file" "$target_gemini_skills"
    done < "$SHAPE_INSTALL_STAGE/install.txt"

    finish_shape_install "gemini" "$target_shape"

    info "Generating GEMINI.md snippet"
    generate_gemini_snippet "$target_shape_generated/gemini-shape-snippet.md" "$target_root"

    echo
    info "Shape + Gemini installation complete"
    echo
    echo "Installed generic Shape files under:"
    echo "  $target_shape"
    echo
    echo "Installed Gemini-native skills under:"
    echo "  $target_gemini_skills"
    echo
    echo "Generated GEMINI.md snippet at:"
    echo "  $target_shape_generated/gemini-shape-snippet.md"
    echo
    echo "Next steps:"
    echo "  1. Review .shape/config.json"
    echo "  2. Review installed skills under .agents/skills/"
    echo "  3. Paste the generated snippet into $target_root/GEMINI.md"
}

main "$@"

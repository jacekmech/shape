#!/usr/bin/env bash
# Shared helpers sourced by the agent-specific installers.

# Keep approval and commit rules identical in all four generated snippets.
print_shape_checkpoint_rules() {
    cat <<'CHECKPOINTS'
- YOU MUST treat each Shape operation as a separate workflow boundary.
- YOU MUST NOT skip a required step or combine multiple Shape operations into one step, even when they share a commit.
- YOU MUST NOT proceed to the next Shape workflow step unless the user explicitly approves proceeding. The user may authorize several operations together. YOU MUST check each operation's prerequisites and approvals in order.
- If explicit approval is missing, YOU MUST stop for human review. YOU MUST NOT mark artifacts or updates approved or done, or mark tasks complete, without explicit user approval.
- An explicit request for a status change authorizes that transition once its prerequisites are met. It grants no commit consent.
- Combine related accepted artifact changes in one commit at the same checkpoint. This includes initial preparation, related specification and planning changes, plan approval with first Iteration preparation, and final task updates with Iteration and Feature closure.
- If a later action needs a decision or fails validation, leave it open and propose or commit the accepted changes now. Exclude unaccepted edits even within the same file. Never delay a checkpoint or ask extra questions just to combine changes.
- Review the scoped diff and preserve unrelated changes. Files inside configured Shape feature folders are artifacts. For mixed changes, YOU MUST propose the codebase commit first and the Shape artifact commit second. For one kind of change, propose one commit.
- YOU MUST NOT commit without explicit user consent for the current scope. Do not ask again for an already authorized scope.
- If commit consent is pending, YOU MUST report the accepted changes and propose each commit with its subject and scope in the same reply. End with one yes/no question covering the proposal.
- YOU MUST start every proposed or created Shape artifact commit subject with `shape:` or `Shape:`. Match repository style where compatible. Default to `shape:`.
- Name the accepted outcome briefly, e.g. `shape: approve plan`, `shape: iteration 1 tasks 2-4 done` or `shape: feature done`. Spell out `iteration` and `task` or `tasks` when naming numbered work. Put details in the body. Codebase commits follow repository conventions.
- YOU MUST validate each explicitly approved closure separately. YOU MUST wait for any required codebase commit to succeed before recording Iteration closure, then Feature closure.
- On failure, report what succeeded and resume only the pending work. Never rewrite history, combine existing commits or depend on branching or push status.
- When reporting completed commits for the current operation, YOU MUST put a **Commits** block at the end of the summary. List each commit's short hash and exact, unabridged Git subject in creation order. Put any follow-up question in its own final paragraph after the block and any adjustment hint.
- Include a passive hint only for commits the user authorized before seeing their exact subjects. Put “The commit message can be adjusted if needed.” directly beneath the eligible entry, or put “Either commit message can be adjusted if needed.” beneath the list when both commits qualify. Omit the hint for commits whose subjects the user saw before consenting.
- If a next step is available after commit and still needs authorization, YOU MUST ask whether to proceed.
CHECKPOINTS
}

prepare_shape_install() {
    local agent="$1" skills_root="$2" source_root="$3" target_root="$4"
    local config="$target_root/.shape/config.json"
    local manifest="$target_root/.shape/installations/$agent.json"
    local has_old=0 has_manifest=0 name path snippet

    # Do not follow redirected installation roots when replacing managed files.
    for path in "$target_root/.shape" "$(dirname "$skills_root")" "$skills_root" \
        "$target_root/.shape/installations" "$target_root/.shape/generated" \
        "$target_root/.shape/workflow-templates"; do
        [[ ! -L "$path" ]] || fail "Installation directory must not be a symlink: $path"
        [[ ! -e "$path" || -d "$path" ]] || fail "Expected an installation directory: $path"
    done
    if [[ -e "$target_root/.shape" && ! -f "$config" ]]; then
        fail "Existing .shape/config.json is missing. Restore it before upgrading so project paths and the old skill inventory can be preserved."
    fi
    [[ ! -L "$config" && ! -L "$manifest" ]] || fail "Shape config and installation inventory must not be symlinks"
    [[ ! -e "$manifest" || -f "$manifest" ]] || fail "Invalid installation inventory: $manifest"
    [[ -f "$config" ]] && has_old=1
    [[ -f "$manifest" ]] && has_manifest=1
    case "$agent" in
        codex) snippet="agents-codex-snippet.md" ;;
        *) snippet="$agent-shape-snippet.md" ;;
    esac
    path="$target_root/.shape/generated/$snippet"
    [[ ! -L "$path" && ( ! -e "$path" || -f "$path" ) ]] || fail "Invalid generated snippet destination: $path"
    for name in product-specification technical-specification implementation-plan specification-reference; do
        require_file "$source_root/workflow-templates/$name-template.md" "workflow template: $name"
    done

    SHAPE_INSTALL_STAGE="$(mktemp -d "${TMPDIR:-/tmp}/shape-install.XXXXXXXX")"
    trap 'rm -rf -- "$SHAPE_INSTALL_STAGE"' EXIT
    printf '{}\n' > "$SHAPE_INSTALL_STAGE/empty.json"
    local old_input="$SHAPE_INSTALL_STAGE/empty.json" manifest_input="$SHAPE_INSTALL_STAGE/empty.json"
    [[ "$has_old" -eq 0 ]] || old_input="$config"
    [[ "$has_manifest" -eq 0 ]] || manifest_input="$manifest"
    awk -v has_old="$has_old" -v has_manifest="$has_manifest" \
        -v merged_file="$SHAPE_INSTALL_STAGE/config.json" \
        -v manifest_file="$SHAPE_INSTALL_STAGE/manifest.json" \
        -v install_file="$SHAPE_INSTALL_STAGE/install.txt" \
        -v cleanup_file="$SHAPE_INSTALL_STAGE/cleanup.txt" \
        -f "$source_root/bin/install-config.awk" \
        "$source_root/config-templates/config.json" "$old_input" "$manifest_input" \
        "$source_root/config-templates/retired-skills.json" || fail "Configuration validation failed; installation was not changed."

    # Validate the entire source skill set and destinations before removal begins.
    while IFS= read -r name; do
        require_file "$source_root/skills/$name.md" "managed skill: $name"
        if [[ -e "$skills_root/$name" || -L "$skills_root/$name" ]]; then
            grep -Fxq "$name" "$SHAPE_INSTALL_STAGE/cleanup.txt" || \
                fail "Skill destination is not owned by the previous Shape inventory: $skills_root/$name"
        fi
    done < "$SHAPE_INSTALL_STAGE/install.txt"
    for path in "$target_root/.shape/workspace.json" "$target_root/.shape/README.md" "$target_root/.shape/.gitignore"; do
        [[ ! -L "$path" ]] || fail "Managed file must not be a symlink: $path"
        [[ ! -e "$path" || -f "$path" ]] || fail "Expected a file: $path"
    done
}

finish_shape_install() {
    local agent="$1" target_shape="$2"
    cp "$SHAPE_INSTALL_STAGE/config.json" "$target_shape/config.json"
    mkdir -p "$target_shape/installations"
    cp "$SHAPE_INSTALL_STAGE/manifest.json" "$target_shape/installations/$agent.json"
}

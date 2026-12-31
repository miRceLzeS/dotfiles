---
description: Review changes, optionally limited to staged changes
agent: pair
---
Perform a read-only review. Confirm the scope with git status --short. If the argument is staged, use only git diff --no-ext-diff --no-textconv --cached for the diff. Otherwise, run that command and git diff --no-ext-diff --no-textconv separately. Distinguish staged changes from unstaged changes and list untracked files separately. Do not read untracked files unless the user names them explicitly. If there are no changes, say so directly.
Give reviewer the user's specific concerns, relevant paths, and a sanitized diff for independent review. Do not share the author's conclusions or any secrets. Split large diffs by module and identify any gaps in coverage. In staged mode, use the index version and request read-only inspection with git show :path if needed. Verify issues in the main session before reporting up to five concrete findings in order of severity. Include file:line, the trigger, and a way to test each finding. If there are no substantive findings, state what you checked and what remains unchecked. Do not edit code.
Scope and concerns:
$ARGUMENTS

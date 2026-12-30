---
name: commit-progression-changelog-builder
description: >-
  Audits the repository template and Git state before committing, asks "Commit
  these files?" for explicit confirmation, then runs the two-commit Git
  progression workflow: analyzes staged changes and the latest log in
  setup/keylogger/Windows/logs/, asks for a commit message, commits staged
  changes, prepends a progression entry (3-4 line Progression Summary and 3-4
  line Keylogger Report) to CHANGELOG.md, commits CHANGELOG.md separately, and
  pushes both commits to origin. Use when the user invokes
  /commit-progression-changelog-builder, asks to run /commit, wants to audit the
  template/baseline commit, or wants to commit staged changes with the
  progression changelog workflow.
---

# Commit Progression Changelog Builder

Portable project-template skill for the audited two-commit Git progression workflow:
1. **Read-only audit & confirmation gate**: Verifies required template files, tooling, agent configuration, and Git state, prints the full audit report, and asks `"Commit these files?"`.
2. **Primary commit (`<new_commit>`)**: Commits the user's already-staged changes with their chosen commit message.
3. **Automatic changelog commit (`<new_changelog_commit>`)**: Prepends a 3–4 line Progression Summary and a 3–4 line Keylogger Report to `CHANGELOG.md` and commits it separately.
4. **Push to remote**: Pushes both commits to the configured Git remote (`origin`).

Commit chain across runs:
`<old_commit_a> --> <old_changelog_commit_a> --> <new_commit> --> <new_changelog_commit>`

---

## Safety Rules

- **Never automatically stage or commit files.** Only commit files already staged by the user, after explicit confirmation.
- **Never execute destructive Git commands** (no `git push --force`, `git reset --hard`, `git clean -fd`, or discarding user edits).
- **Never expose API keys, credentials, or secrets.** Do not print secret values and never commit `android/local.properties`, `.env`, or credentials.
- **Report missing files, merge conflicts, and errors accurately.** Do not invent tool status or log contents.
- **Wait for explicit user confirmation** before performing any write, commit, or push operation.
- **Preserve existing changelog generation and commit functionality**, including `scripts/update_changelog.py`.

---

## Step-by-Step Workflow

### Step 1: Audit the Template and Prepare a Baseline Commit (Read-Only)

Perform a read-only audit before modifying, staging, committing, or pushing anything:

1. **Verify these exact files** (`PASS` if present, `MISSING` if absent; flag unresolved merge conflict markers such as `<<<<<<<`, `=======`, `>>>>>>>`):
   - `setup/.agents/skills/commit-progression-changelog-builder/SKILL.md`
   - `setup/AGENTS.md`
   - `setup/COMMIT_COMMAND.md`
   - `opencode.json`
   - `setup/keylogger/Windows/logs/.gitkeep`
2. **Check development tools status**:
   - `git --version`, `python --version` (needed for `scripts/update_changelog.py`), and any project tools present (e.g., `flutter`, `node`).
3. **Check agent configuration status**:
   - `.agents/skills.json` (Google Antigravity discovery manifest pointing to `setup/.agents/skills`)
   - `opencode.json` (OpenCode skill and `/commit` command wiring)
   - `setup/AGENTS.md` and `setup/COMMIT_COMMAND.md` (existence and conflict-free status)
   - `setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`
4. **Audit Git**:
   - Current branch (`git branch --show-current`)
   - Remote origin (`git remote -v`)
   - Staged files (`git diff --cached --name-only`)
   - Unstaged modifications (`git diff --name-only`)
   - Untracked files (`git ls-files --others --exclude-standard`)
   - Uncommitted changes (`git status --short --branch`)
5. **Display the complete audit report** with these sections:
   - Repository structure
   - Development tools status
   - Agent configuration status
   - Git status
   - `PASS` / `MISSING` summary
   - Issues requiring attention
6. **Confirmation gate**: End the audit by asking verbatim:
   *"Commit these files?"*
   Wait for an explicit affirmative reply before proceeding. If the user declines or does not confirm, stop without making any changes.

### Step 2: Pre-Flight Gate Check (Staged Files)
Run:
```bash
git diff --cached --name-only
```
If nothing is staged, **stop immediately** and ask the user to stage files with `git add` first. Do not stage files automatically unless instructed.

### Step 3: Resolve Previous Hashes & Analyze Changes
1. Resolve `<old_commit_a>` and `<old_changelog_commit_a>` from `HEAD` (and `HEAD~1` if `HEAD` is a `docs(changelog):` commit).
2. Inspect `git diff --cached --stat` and `git diff --cached`.
3. Check `setup/keylogger/Windows/logs/` for the newest `.log` file. If a `.log` file exists, inspect it (reconstructing backspaces and line breaks) and compare it against the staged changes. If no `.log` file or directory exists, record `"No keylogger log recorded for this session"` instead of inventing content.

### Step 4: Prompt for Commit Message (Required)
List the staged files briefly and ask:
*"What commit message would you like to use for this commit?"*
Wait for the user's reply before committing.

### Step 5: Create Primary Commit (`<new_commit>`)
1. Ensure `CHANGELOG.md` is unstaged (`git reset HEAD CHANGELOG.md`) so it stays in its own commit.
2. Commit staged files: `git commit -m "<user_commit_message>"`
3. Capture `NEW_HASH` (`git rev-parse --short=7 HEAD`) and current IST timestamp (`YYYY-MM-DD HH:MM:SS IST`).

### Step 6: Prepend Progression Section to `CHANGELOG.md`
Prepend immediately below the `---` divider under `# Changelog`:

```markdown
## [<new_commit>] - <YYYY-MM-DD HH:MM:SS IST>

- **Progression**: `<old_commit_a>` --> `<new_commit>`
- **Old Commit Hash**: `<old_commit_a>`
- **New Commit Hash**: `<new_commit>`
- **Timestamp (IST)**: `<YYYY-MM-DD HH:MM:SS IST>`
- **Commit Message**: `<user_commit_message>`

### Progression Summary
<3 to 4 simple, plain-English lines summarizing what changed.>

### Keylogger Report
<3 to 4 simple, plain-English lines comparing the latest .log file in setup/keylogger/Windows/logs/ with the commit.>

---
```

*(If a prior changelog commit `<old_changelog_commit_a>` exists, format Progression as `` `<old_commit_a>` --> `<old_changelog_commit_a>` --> `<new_commit>` ``.)*

You can also run the bundled helper script:
```bash
python setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py \
  --changelog CHANGELOG.md \
  --from-git \
  --summary "<3-4 line summary>" \
  --keylog-comparison "<3-4 line keylogger report>" \
  --auto-commit \
  --auto-push
```

### Step 7: Create Separate Changelog Commit (`<new_changelog_commit>`)
```bash
git add CHANGELOG.md
git commit -m "docs(changelog): record progression for <new_commit>"
```

### Step 8: Push to Remote
```bash
git push -u origin HEAD
```
Report the new commit hash, changelog commit hash, push status, and added `CHANGELOG.md` section to the user.

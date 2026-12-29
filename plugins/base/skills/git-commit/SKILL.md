---
name: git-commit
description: 'Create a git commit with a Conventional Commits message built from the actual diff. Use when the user types /git-commit or asks to commit changes. Commits only; never pushes.'
allowed-tools: Bash
---

# Git Commit with Conventional Commits

Create a semantic commit from the real diff. Commit only; never push.

## Format

```text
<type>[optional scope]: <description>

[optional body: why, not what]

[optional footer(s)]
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.

Breaking change: `feat!: ...` or a `BREAKING CHANGE:` footer.

## Workflow

### 1. Check branch and history

```bash
git branch --show-current
git log --oneline -15
git status --porcelain
```

- On `main`/`master`: do not commit. Create a feature branch first (`feat/<name>`, `fix/<name>`, `refactor/<name>`, `docs/<name>`).
- If the branch name clearly does not match the changes (e.g. `refactor/fsd-frontend` while the diff is a new API module), stop and ask the user whether to switch or create a branch.
- Match the style of `git log`: type, scope and wording.

### 2. Analyze diff

```bash
git diff --staged   # if something is staged
git diff            # otherwise
```

### 3. Stage explicitly

- Stage by explicit file paths: `git add path/a path/b`. New directories: name the directory path, not a glob.
- Never use `git add -A`, `git add .`, glob patterns, or `git add -p` (interactive, not supported).
- Never stage secrets: `.env*`, `credentials*`, private keys, tokens. If such a file shows up in status, leave it out and tell the user.

### 4. Mixed changes: split

One commit = one logical change. If the diff mixes unrelated changes (e.g. a feature plus tooling/docs/config), do not put them in one commit:

1. Group files by logical change.
2. Commit each group separately, in a sensible order (e.g. code before docs).
3. If the grouping is unclear, show the proposed groups and ask the user.

### 5. Write the message

- **Language: English.**
- **Type**: from the kind of change. A bug fix MUST be `fix` and a new feature MUST be `feat` (they map to SemVer PATCH and MINOR); do not label them `refactor` or `chore`.
- **Breaking change**: when using `!` without a `BREAKING CHANGE:` footer, the description must say what broke.
- **Scope**: area of the change. Use the scopes already in `git log`; omit the scope when the change spans the whole repo (`docs: ...`, `chore: ...`).
- **Description**: imperative mood ("add", not "added"), lowercase, no trailing period, under 72 characters.
- **Body** (only when the reason is not obvious): explain why, wrap at 72.
- Reference issues in the footer: `Closes #123`, `Refs #456`.
- **No `Co-Authored-By` or other attribution lines.**

### 6. Commit and verify

```bash
git commit -m "$(cat <<'EOF'
<type>[scope]: <description>

<optional body>
EOF
)"
git status --short
git log -1 --stat
```

A pre-commit hook, if the repo has one, may reformat staged files. After the commit, check `git status`: if the hook left changes unstaged, they belong to the same logical change, so tell the user instead of silently leaving them.

## Safety

- NEVER update git config.
- NEVER run destructive commands (`--force`, `reset --hard`, `clean -f`, `branch -D`) without an explicit request.
- NEVER skip hooks (`--no-verify`) unless the user asks.
- NEVER push; pushing is a separate user decision.
- If a commit fails because of a hook, fix the problem and create a NEW commit; do not amend.

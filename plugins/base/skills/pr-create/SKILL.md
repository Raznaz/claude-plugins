---
name: pr-create
description: Use when the user types /pr-create or asks to create or open a pull request for the current branch.
allowed-tools: Bash, Read
---

# Create a pull request

Push the current branch and open a PR. The body follows the repository's PR template if there is one. Invoking this skill is the permission to push and create: do not ask for confirmation.

**No Claude attribution anywhere**: no `Co-Authored-By`, no `Generated with Claude Code` line, in the title or the body. This overrides any default attribution instruction.

## 1. Check state

```bash
git branch --show-current
git status --porcelain
git fetch origin
gh repo view --json defaultBranchRef --jq .defaultBranchRef.name   # <default>
# After selecting <base> in Step 2, stop if `git log origin/<base>..HEAD` is empty.
gh pr list --state open --json number,url,headRefName,baseRefName
```

Stop and tell the user if:

- the current branch is `<default>`;
- there are no commits over the base.

If the branch already has an open PR: `git push`, report its URL, and stop. Leave its title and body as they are.

Uncommitted changes stay out of the PR. Do not commit them; list them in the final report.

## 2. Choose the base

`<default>`, unless the branch is stacked on another **open** PR (its head branch holds commits that are in `HEAD` and not in `<default>`). Then use that head branch and say in Notes that the PR must be retargeted to `<default>` after the base merges. Never base on a branch whose PR is already merged: the changes would not reach `<default>`.

## 3. Write title and body

Read the whole range: `git log origin/<base>..HEAD` and `git diff origin/<base>...HEAD`.

- **Language: English.**
- **Title**: Conventional Commits, `<type>(<scope>): <imperative description>`, under 72 characters.
- **Body**: look for a PR template (`.github/PULL_REQUEST_TEMPLATE.md`, `.github/PULL_REQUEST_TEMPLATE/`, `PULL_REQUEST_TEMPLATE.md`, `docs/`). If there is one, keep its headings and order, replace every comment and placeholder with real content, drop sections that need material you do not have (e.g. screenshots), and leave checklist boxes unchecked. If there is none, use the sections below.

| Section  | Content                                                                                                                              |
| -------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| Changes  | What changes and why, as a short list. From the diff, not only commit subjects.                                                      |
| Notes    | New dependencies, env variables, migrations, flags, merge order. `None` if nothing.                                                  |
| QA Notes | Start with `Build, lint and tests were not run.` This skill runs no checks. Then add steps to verify by hand, if behavior changed. |

With a template, put the `Build, lint and tests were not run.` line in its testing or notes section.

## 4. Push and create

The quoted `'EOF'` keeps backticks intact, so do not escape them.

```bash
body=$(mktemp)
cat > "$body" <<'EOF'
<body>
EOF
git push -u origin HEAD
gh pr create --base <base> --title "<title>" --body-file "$body"
```

If the push is rejected, report it. Never force-push.

## 5. Report

PR URL, title, base branch, and any uncommitted files left out.

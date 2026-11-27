---
name: atomic-commits
description: Review all uncommitted changes in a repo, propose atomic commits, and make them after confirmation. Use when the user wants to break messy changes into clean, logical commits.
disable-model-invocation: true
allowed-tools: Bash(git *), Read, Grep, Glob
---

Review all uncommitted changes in the current repository and propose a series of atomic commits. Each commit should be a single logical unit of work.

## Steps

1. **Survey changes**: Run `git status` and `git diff` (both staged and unstaged) to understand all modifications. Also check for untracked files.

2. **Read changed files**: Read the relevant files and diffs to understand what each change does and why.

3. **Check recent commit style**: Run `git log --oneline -20` to match the repo's existing commit message conventions.

4. **Propose atomic commits**: Present a numbered plan of commits in the order they should be applied. For each commit, show:
   - The proposed commit message
   - Which files/hunks belong in that commit
   - A one-line rationale for why this is a coherent unit

5. **Get confirmation**: Ask the user to approve, modify, or reorder the plan before making any commits. Give them clear options to approve all, edit the plan, or cancel.

6. **Execute commits**: For each approved commit, stage only the relevant files/hunks and commit. Use specific file paths. To stage only some hunks of a file, write those hunks to a patch and run `git apply --cached <patch>`. Do not use interactive commands such as `git add -p`. Do NOT push to any remote.

7. **Show results**: Run `git log --oneline` to show the new commits.

## Rules

- Never push to a remote. Only local commits.
- Never use `--no-verify` or skip hooks.
- Never amend existing commits.
- If a change doesn't fit cleanly into any atomic unit, propose it as its own commit or ask the user where it belongs.
- Prefer smaller, more focused commits over larger ones.
- Commit messages should follow the repo's existing style. If no clear style exists, use conventional commits (e.g. `fix:`, `feat:`, `refactor:`, `docs:`, `test:`, `chore:`).
- If your harness or the user gives attribution lines for commits, add them. Do not invent a model name.

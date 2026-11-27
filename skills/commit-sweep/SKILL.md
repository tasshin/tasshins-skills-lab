---
name: commit-sweep
description: Sweep a set of git repos, propose atomic commits for every dirty one, and execute after confirmation. Use when the user wants to commit across multiple repos at once.
disable-model-invocation: true
allowed-tools: Bash(git *), Read, Grep, Glob
---

Sweep a set of git repos, find dirty ones, propose atomic commits for each, and execute after explicit approval.

## Steps

1. **Get the repo list**: Use the first source that applies:
   - Repos or a folder the user names in the request.
   - A list file the user names (one path per line), or a repo list in their CLAUDE.md or memory.
   - Otherwise, ask the user. Suggest every git repo one level under `~/src` (`find ~/src -mindepth 2 -maxdepth 2 -name .git`).

   Read the list at runtime. Never hardcode it in this skill.

2. **Survey all repos**: For each repo, run `git status --porcelain` to identify dirty repos (modified, staged, or untracked files). Collect results and skip clean repos.

3. **Report dirty repos**: Show a summary of which repos have uncommitted changes and which are clean. If no repos are dirty, say so and stop.

4. **Analyze each dirty repo**: For each dirty repo, in order:
   - Run `git diff` and `git diff --cached` to see all changes
   - Run `git ls-files --others --exclude-standard` for untracked files
   - Read relevant changed files to understand the changes
   - Run `git log --oneline -10` to match the repo's commit style
   - Propose one or more atomic commits — each a single logical unit of work

5. **Present full plan**: Show ALL proposed commits across ALL repos in one numbered overview. Format:

   ```
   ## Commit Plan

   ### repo-name-1 (~/src/repo-name-1)
   1. `commit message here`
      Files: file-a.el, file-b.el
      Rationale: ...

   ### repo-name-2 (~/src/repo-name-2)
   2. `commit message here`
      Files: ...
      Rationale: ...
   3. `another commit message`
      Files: ...
      Rationale: ...
   ```

   Number commits sequentially across all repos so the user can reference them easily.

6. **Get confirmation**: Ask the user (with AskUserQuestion, if available) to approve, edit, or cancel the whole batch. Options:
   - "Approve all" — execute every proposed commit
   - "Pick commits" — let user specify which numbers to execute (e.g. "1, 3, 5")
   - "Cancel" — make no commits

7. **Execute approved commits**: For each approved commit, `cd` to the repo, stage only the relevant files/hunks, and commit. Use specific file paths. To stage only some hunks of a file, write those hunks to a patch and run `git apply --cached <patch>`. Do not use interactive commands such as `git add -p`. Do NOT push to any remote.

8. **Show results**: For each repo that received commits, run `git log --oneline -5` and show the new commits.

## Rules

- Never push to a remote. Only local commits.
- Never use `--no-verify` or skip hooks.
- Never amend existing commits.
- Prefer smaller, more focused commits over larger ones.
- Commit messages should follow each repo's existing style. If no clear style exists, use conventional commits (e.g. `fix:`, `feat:`, `refactor:`, `docs:`, `chore:`).
- If your harness or the user gives attribution lines for commits, add them. Do not invent a model name.
- If a repo has changes that don't fit cleanly into any atomic unit, propose them as their own commit or flag them for user input.
- Get the repo list at runtime (step 1). Never hardcode it.
- Expand `~` in repo paths before using them.

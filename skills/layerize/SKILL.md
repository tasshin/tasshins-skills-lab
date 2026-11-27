---
name: layerize
description: Make a new layered skill, a thin skill that reads a procedure file (or one heading in it) at runtime. Use when the user wants to turn an existing SOP, checklist or procedure note into a skill without copying its text.
---

## Layerize: make a layered skill

A layered skill has two layers:

- **The procedure**: a file that the user owns and keeps up to date, for example an SOP in their notes.
- **The skill**: a thin SKILL.md that tells the agent to read that file and follow it.

### Why layer?

- **One source of truth.** The procedure lives in one place. When the user improves it, every skill and agent that reads it gets the improvement. Nobody has to keep two copies in sync.
- **Procedures stay where people work.** People write and revise SOPs in their own tools: an org-mode file in Emacs, a Markdown note in Obsidian, a plain text file. The skill does not move the procedure into an agent's config folder, where the person forgets it.
- **Humans and agents share the same procedure.** The user can follow the SOP by hand, and the agent follows the same text. When the agent does something wrong, the fix goes into the procedure, so it improves for both.
- **Skills stay small.** The skill only says where to look. It is easy to read, easy to check, and easy to point at a different file.

The trade-off: a layered skill depends on a file outside the skill. If the file moves or the heading changes, the skill breaks. To share a layered skill with other people, copy the procedure text into the skill first.

### Procedure files

Any text file works. Org-mode is a good default: one file (for example `procedures.org`) can hold many procedures, one under each heading, and the agent can find a heading easily. Markdown files with `#` headings work the same way. A file with a single procedure needs no heading.

### Steps

Ask the user each question one at a time (with AskUserQuestion, if available).

1. **Ask for the skill name** in kebab-case, for example `morning-review`. Make sure that it is kebab-case.
2. **Ask for the path of the procedure file**, for example `~/notes/procedures.org` or `~/notes/sops/weekly-review.md`. Make sure that the file exists.
3. **Ask if the skill uses the whole file or one heading in it.**
4. If one heading: **ask which heading.** List the headings in the file so that the user can select one, or let them type it.
5. **Ask for a one-line description** of what the skill does and when to use it. If the user does not give one, write one from the procedure.
6. **Write** `<skills-dir>/<name>/SKILL.md` from the template below. `<skills-dir>` is the user's skills folder, for example `~/.claude/skills` for Claude Code. Make the folder if it does not exist.
7. **Tell the user** the path of the new skill, and give a short summary.

### Template for the new SKILL.md

```
---
name: <skill-name>
description: <description>
---

## Procedure

1. Read the procedure file: `<path>`
2. [If one heading] Find the section under the heading `<heading>` and follow it.
   [If whole file] Follow the full procedure in the file.
3. Do the procedure. Adapt it to the current context.
```

### Notes

- If the procedure file does not exist, tell the user, and ask if they want to continue.
- If a skill with that name exists, do not overwrite it. Ask the user what to do.

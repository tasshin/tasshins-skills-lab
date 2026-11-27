---
name: make-software
description: Make a software project with the user in small feedback loops, where the user decides and agents propose, build and prove. Use when starting a new app, tool or site, or when the next step on a project in progress is not clear. For games, also use make-a-video-game; for redesigning existing screens, use screen-by-screen-redesign.
---

# Make software

How a person and their AI agents make software: in small loops, where the person decides and agents propose, build and prove. Each project's repo keeps its own specifics (build, tests, deploy, pitfalls) in `AGENTS.md` or `CLAUDE.md`.

## 0. The heart of it: small feedback loops

Everything below serves one idea: short OODA loops (observe, orient, decide, act).

- **Start small.** The first loop is the smallest thing the user can react to.
- **One step at a time, in logical order.** Each step builds on the last one.
- **Change direction as early as possible.** Every loop ends with the user's reaction, and that reaction picks the next step.
- **Nothing too far in advance, especially early on.** Plan a step or two ahead, no more. Add tools, docs and process only when a loop needs them.

## 1. Start

- Write a few bullets of intent in the user's words: what the software is, who uses it, and what the first version must let them do.
- Add one line on what the user wants to learn from it, if anything.
- Pick a stack the user can read. A language they already know beats a popular one they don't.
- Set up git, a private remote, and an issue tracker with the first loop's question. Then start the first loop.
- Later, when it comes up: licensing, before the first third-party code or asset.

## 2. The loop (every time)

1. **One question.** What are we finding out? (One feature, one flow, or one screen.)
2. **Propose the smallest thing that answers it**: a tiny prototype, or phone and desktop mockups on the design canvas.
3. **The user decides.** Revise until they say yes. Their cuts are design input, and "change nothing" is a valid answer.
4. **Build** only what they approved.
5. **Check it as a user would**: start where a user starts and make sure they reach the outcome, on every platform that matters (for example, phone and desktop). Run the repo's tests.
6. **Log and commit**: one line in `docs/decisions.md`, one commit.
7. **Pause and orient.** What did we learn? The user picks the next question from that, not from an old plan.

When a loop is about rethinking screens, use the `screen-by-screen-redesign` skill for that loop. It also holds the UI norms (pictures before words, the yellow rule, different phone and desktop layouts, good defaults instead of forms).

## 3. Norms

- Simpler beats more. Subtle beats loud.
- For screens and UI, follow the norms in `screen-by-screen-redesign`.

## 4. Working with the user

- Don't overbuild. No features, settings or screens they didn't ask for.
- At a real fork, ask one multiple-choice question (with AskUserQuestion, if available), recommended option first. Otherwise decide and say what you decided.
- Learn and honor the user's shorthands. Examples: "one step at a time" (do one step, then pause), "propose before enacting", "ask first", "enact" (build it).
- Queue their passing notes right away as issues. Don't start the big ones unasked.
- Push or deploy only when they say so, then try the change where it shipped. (The repo's `AGENTS.md` has the release steps.)

## 5. Handoff (between agents or sessions)

When more than one agent works on the project, give each a lead role. The user decides. One setup that works: Claude leads plans and mockups, Codex leads building and images, and either can build or review.

Put the handoff on the issue. If the other agent can't open the repo, paste it in.

```
Branch and commit   <where the work is>
Issue               <id>
Plan and artifacts  <repo paths or accessible links>
Verification        <what was checked and what still needs checking>
Next action         <what to do, and how to tell it's done>
Open questions      <anything the user still has to decide>
```

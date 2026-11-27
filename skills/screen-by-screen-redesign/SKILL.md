---
name: "screen-by-screen-redesign"
description: "Redesign an app or game UI one screen at a time: phone + desktop mockups on a design canvas, approval, build, verify with screenshots, log the decision."
---

# Screen-by-screen redesign

A loop for redesigning an existing interface with the user: mock up one screen, get their yes, build it, prove it works, log it, move on. Use it for any project with several screens to rethink. For making a whole project in small loops, see `make-software` (and `make-a-video-game` for games); this skill is one kind of loop inside them.

## Before the first screen

1. **Find or write the plan doc** in the repo (e.g. `docs/redesign-remaining.md`): the goal of the pass, the norms below, the screens in order, a "Done" list, deferred decisions, and a queue for the user's passing notes. Also a `docs/decisions.md` log. Read both at the start of every session.
2. **Agree the norms** for the pass and write them in the plan. Defaults that worked:
   - Pictures before words. Short text, revealed on tap.
   - Phone and desktop get different layouts, not one squeezed layout.
   - Show the next decision, not every option. Prefer good defaults the player taps to change over setup forms.
   - **The yellow rule**: only the most obvious next action (1, at most 2–3) gets the accent/primary button. Everything else is quiet. Check every screen against it.
3. **Find the design canvas** (a Design artifact, a Figma file, or a single HTML page of mockups) and keep all mockups there, one titled row per screen with a short note beside it explaining the choices. Never start a new canvas.
4. **Make real assets**: render the project's actual sprites/icons to PNG (e.g. headless Chrome screenshots of the SVG symbols, transparent background) and upload them, so mockups show the real look.
5. **Branch first.** Commit per screen. Don't push until the user says so.

## The loop, per screen

1. **Look at today's version**: screenshot it on phone (390×844, mobile, 2x) and desktop (1280×800). Read the code that renders it. Name what's wrong in one or two lines.
2. **Mock up phone + desktop** on the canvas (more artboards only for distinct states, e.g. "mid-turn" vs "actions spent"). Re-read the canvas index before placing frames. Post links to each artboard and a short summary; ask what they'd change.
3. **Revise until the user says yes.** Small tweaks: update the mockup, then build in the same turn once they've approved.
4. **Build it.** Then verify, without being asked:
   - run the project's checks and rule tests; add tests for any rule change;
   - drive the real UI in a headless browser to that screen and screenshot phone + desktop;
   - check for page errors, overflow wider than the viewport, and how many primary buttons are visible;
   - fix and re-screenshot until it matches the mockup.
5. **Commit**, add a `decisions.md` line, move the screen to "Done" in the plan (with the commit), then offer the next screen's mockup.

## Working with the user in this loop

- **Don't overbuild.** Propose the smallest thing that meets the ask. Don't add features, recaps, settings or screens they didn't request. If they say "you're overcomplicating this", the right answer is usually "change nothing" or "remove it".
- **Don't fill gaps with assumptions.** At a real fork (a rule change, a default, an ambiguous request) ask one multiple-choice question (with AskUserQuestion, if available), recommended option first. Otherwise decide and say so.
- **One step at a time**: one step, then pause. When the user says "go on to next steps", batch the build steps but still stop at each mockup for approval.
- **The user's cuts are design input.** Some of the best outcomes come from the user removing things (a button, a map, a cover screen). Make the cut cleanly, update the mockup and the docs.
- **Queue passing notes** in the plan doc immediately (under the screen they belong to, or the queue), and commit, then carry on.
- Names and defaults in mockups are examples, not mandates; vary them so they don't read as fixed.
- Push or deploy only when asked.

## Pitfalls seen before (web UIs)

- New CSS class names colliding with existing ones (scope new rules under the screen's container).
- Generic rules like `.map svg { width: 100% }` overriding new picture sizes; raise specificity.
- Grid/flex children with fixed widths making phone layouts overflow; use `minmax(0, 1fr)` and `min-width: 0`.
- Overlays inside sticky/transformed parents getting trapped under fixed bars.
- Removing a DOM element but leaving its `addEventListener` call: startup crash. Grep for the id after deleting markup.
- Docs, help text and manuals that still describe the old behavior after a rule change; grep and fix them in the same commit.
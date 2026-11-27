---
name: make-a-video-game
description: Make a video game with the user in small feedback loops, where the user decides and agents propose, build and prove. Use when starting a new game, or when the next step on a game in progress is not clear. Builds on make-software; for redesigning a game's screens, use screen-by-screen-redesign.
---

# Make a video game

A game is a software project. Follow the `make-software` skill for the loops, the start, working with the user, and handoffs. This skill adds what is different for games.

## Start

- In the intent bullets, say what the player does in the first minute, and what makes it fun.
- Licensing comes up early for games. Settle it before the first third-party art, sound, music or font.

## The loop

- **Mechanics in order.** One mechanic per loop, each building on the last: for example, movement, then attacking, then powers. Do not add a mechanic before the one it depends on feels right.
- **Prototype the feel.** The smallest thing the user can react to is often a gray-box scene with one mechanic, not art.
- **Check it by playing.** Start where a player starts and play until you reach the outcome, on phone and desktop. Look for soft-locks, unreachable states, and controls that do not work on touch. Then run the repo's tests.
- **Rules need tests.** When a game rule changes, add or update a test for it, and update the help text and any in-game manual in the same commit.

## Norms

- Show the next decision, not every option. Good defaults the player taps to change, not setup forms.
- For screens and UI, follow the norms in `screen-by-screen-redesign`.

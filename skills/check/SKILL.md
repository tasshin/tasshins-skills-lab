---
name: check
description: Spelling and grammar check that respects the writer's deliberate style. Flags real errors, ignores stylistic choices, never fixes silently. Use when the user types /check or asks for a spelling or grammar check on their writing.
---

# Check

Run a spelling and grammar check on writing the user provides (a file path or pasted text). Flag real errors. Leave the writer's deliberate style alone.

## Setup: learn the writer's style

Find the writer's ignore rules, in this order:

1. Style rules in the request.
2. Style rules in their CLAUDE.md, memory, or a style file they point to.
3. If you find none and the text has patterns that look deliberate, ask once (with AskUserQuestion, if available) which ones to ignore.

**Example of ignore rules.** One writer's list: "U" for "you", lowercase throughout, run-ons, comma splices, fragments, starting sentences with conjunctions, informal register. Never flag these for that writer.

## Process

1. Read the full text.
2. Scan it carefully against the ignore rules and the catch list.
3. Present findings as a numbered list: location, issue, suggested fix.
4. Don't silently fix anything. The writer accepts or rejects each finding.

## Always catch

- Typos
- Stray capitals
- Missing or duplicated words
- Wrong homophones
- Mismatched formatting
- Broken links
- Subject-verb disagreement that isn't stylistic

## Guidelines

- When in doubt, don't flag it. A false alarm on a deliberate choice costs more trust than a missed comma.
- Never "correct" the writer's voice into standard English.

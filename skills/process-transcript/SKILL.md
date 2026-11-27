---
name: process-transcript
description: Clean up a voice memo transcript for use in writing. Fix errors, add structure, cut filler.
---

Clean up a transcript for written use. The user will provide or point to a transcript file.

## Process

### 1. Read the transcript and identify issues

Scan for:
- **Transcription errors**: misheard words, garbled proper nouns, wrong homophones, missing capitalization. Automatic transcripts (for example, Otter.ai) especially garble proper nouns and produce run-on punctuation.
- **Structure**: natural paragraph breaks (topic shifts, new arguments, new examples)
- **Filler**: "kind of," "sort of," "like," "you know," "I guess," "I don't know" — verbal hedges that don't carry meaning in writing
- **Circular passages**: same point made 2-3 times in slightly different wording
- **Voice memo framing**: opening/closing addressed to a specific listener

### 2. One upfront check

Ask these together in one check (with AskUserQuestion, if available; otherwise one message):
- **Confirm garbled proper nouns**: list every name/term you suspect is wrong and your best guess. Don't silently "fix" names.
- **Tone**: lightly edited (keep spoken feel), blog-ready (structured and polished, still their voice), or essay-polished (significant rewriting)
- **Framing**: keep, cut, or rework voice-memo opening/closing for a general audience

### 3. Full first pass

Do everything at once: fix transcription errors, add paragraph breaks, cut filler, tighten circular passages, handle framing per user's preference. Write the cleaned version directly to the file.

### 4. Present the result

Show the user the final version and summarize what changed (categories and rough counts). They can ask for adjustments from here.

## Principles

- **User's exact words**: This is their voice. Keep their phrasing for substantive content. Only cut filler and redundancy.
- **Preserve proper nouns**: Always confirm garbled names before fixing. Never guess silently.
- **Don't over-polish**: Match the tone the user asked for. Blog-ready still sounds like talking, just without the ums.
- **One check, then trust**: The single upfront check covers what matters. After that, make a confident first pass. Don't ask permission for each edit.

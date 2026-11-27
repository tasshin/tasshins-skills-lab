---
name: walk-and-dictate
description: Send a section of a draft to a note the writer can open on their phone, so they can dictate into it while walking, then pull it back into the draft. Use when the writer says walk and dictate, send to my phone, send to Notes, or pull back a note.
---

# Walk and dictate

Send one section of a draft to the writer's phone. They walk and dictate into it. Then pull it back, clean it up, and put it back where it lives.

## Choose the channel

Use what the writer already uses on their phone. Ask once (with AskUserQuestion, if available) if you do not know, and remember the answer if you can. Any of these work:

- **A file in a synced folder** (default): a Markdown or text file in iCloud Drive, Google Drive, Dropbox, or a synced notes vault (for example, Obsidian). Works on any operating system with any editor.
- **A cloud document**: a Google Doc, Notion page, or similar, through a connector or API if you have one.
- **Apple Notes** (macOS only): through `osascript`. See the commands below.

Use one folder for all dictation notes (for example, `Dictation`), or one folder per kind of writing if the writer prefers.

## Send

1. The writer names the section to draft.
2. Make a note in the channel: the section title as its heading, the existing content below, nothing else.
3. Tell the writer to make sure the note is on their phone before they leave. Sync can be slow or unreliable.

## Return

1. Read the note back.
2. Clean it up for its target:
   - Remove markup that the channel added (for example, HTML from Apple Notes).
   - Fix obvious dictation errors. Ask about proper nouns that look garbled. Do not guess silently.
   - Reformat for the target: for example, links in the target format and shorter paragraphs for a blog; prose as it is for fiction.
3. Replace the original section with the revised version, wherever it lives.
4. The writer reviews it there.

For a long or messy dictation, use the `process-transcript` skill for step 2.

## Apple Notes commands (macOS)

```sh
# create
osascript -e 'tell application "Notes" to make new note at folder "FOLDER" with properties {name:"NAME", body:"HTML"}'
# read
osascript -e 'tell application "Notes" to get body of (first note in folder "FOLDER" whose name starts with "PREFIX")'
# strip HTML
osascript -e '...' | sed 's/<[^>]*>//g' | sed 's/&quot;/"/g; s/&amp;/\&/g'
```

## Principles

- Use the writer's exact words. Only fix clear dictation errors.
- Keep the writer's style rules (for example, from their CLAUDE.md). Never "correct" a deliberate choice.

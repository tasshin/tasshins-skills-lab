# tasshins-skills-lab

Agent skills I use. Most of them started as SOPs in my own notes. Treat them as experiments.

> **Potentially untested.** I use these skills in my own work, in versions that are tied to my notes and my style. The versions here are generalized for other people, and they have not been tested in this form. Expect rough edges, and don't rely on any of them without checking the results yourself.

## Skills

### Writing

| Skill | What it does |
|---|---|
| [writing-with-questions](skills/writing-with-questions/SKILL.md) | Removes the blank page. Asks one question at a time, compiles the answers in your exact words, and removes the questions. What remains is the first draft. From Mr. Pastille at St. John's College; see [Writing with Questions](https://tasshin.com/blog/writing-with-questions/). |
| [writing-moves](skills/writing-moves/SKILL.md) | Six named moves for writing with an AI: Mine, Organize, Triage, Diagnose, Tighten, Witness. Creative authority stays with the writer. |
| [check](skills/check/SKILL.md) | A spelling and grammar check that flags real errors and leaves your deliberate style alone. |
| [process-transcript](skills/process-transcript/SKILL.md) | Cleans up a voice-memo transcript for writing, after one upfront check on names, tone and framing. |
| [walk-and-dictate](skills/walk-and-dictate/SKILL.md) | Sends a section of a draft to your phone, so you can dictate into it while walking, then pulls it back into the draft. |
| [review](skills/review/SKILL.md) | Writes a review of a film, book or other work through iterative questions, in your own words. |
| [story](skills/story/SKILL.md) | Co-creates an immersive piece (story, trance script, parable, dialogue) to help you internalize a concept: a strong state, a vivid story, and 1–3 suggestions at its peaks. |
| [story-illustration](skills/story-illustration/SKILL.md) | Illustrates a story: chooses the scenes, agrees on a style, makes consistent images, and places them in the file. |

### Reading and learning

| Skill | What it does |
|---|---|
| [reading-guidance](skills/reading-guidance/SKILL.md) | Helps you choose what to read right now, by what is calling to you and the immediacy test. From [tasshin can read as a treat](https://tasshin.com/blog/tasshin-can-read-as-a-treat/). |
| [preread](skills/preread/SKILL.md) | Warms you up to start a new book: activation questions and a spoiler-free brief that ends with a "first page bridge". |
| [ps](skills/ps/SKILL.md) | Progressive summarization (after [Tiago Forte](https://fortelabs.com/blog/progressive-summarization-a-practical-technique-for-designing-discoverable-notes/)): turns a text into a page with sparse bold, highlights inside the bold, summaries, and a view toggle. |
| [skill-tree](skills/skill-tree/SKILL.md) | Makes a milestone-based roadmap for learning a domain, from Foundation to Mastery. |

### Reflection

| Skill | What it does |
|---|---|
| [reflection](skills/reflection/SKILL.md) | "Here's what I see." Says what is happening, what is changing and what connects. A mirror. |
| [question](skills/question/SKILL.md) | "Here's what I'm curious about." Asks one good question that draws out what you know but haven't said. |
| [compliment](skills/compliment/SKILL.md) | "Here's what I appreciate." Gives a specific, calibrated compliment that could only be about you. |

### Making software

| Skill | What it does |
|---|---|
| [make-software](skills/make-software/SKILL.md) | Makes a software project in small OODA loops, where you decide and agents propose, build and prove. |
| [make-a-video-game](skills/make-a-video-game/SKILL.md) | The game layer on make-software: mechanics in order, prototype the feel, check it by playing. |
| [screen-by-screen-redesign](skills/screen-by-screen-redesign/SKILL.md) | Redesigns an app or game one screen at a time: phone and desktop mockups, approval, build, verify with screenshots, log the decision. |
| [atomic-commits](skills/atomic-commits/SKILL.md) | Proposes atomic commits for all uncommitted changes in a repo, and makes them after you approve. Never pushes. |
| [commit-sweep](skills/commit-sweep/SKILL.md) | The same, across many repos at once, in one numbered plan. |

### Making skills

| Skill | What it does |
|---|---|
| [layerize](skills/layerize/SKILL.md) | Makes a layered skill: a thin skill that reads a procedure file (or one heading in it) at runtime, so the procedure has one source of truth in your own notes. |
| [ingest](skills/ingest/SKILL.md) | Brings reference material (a file, URL or text) into a repo, in the right place and format, with source attribution. |

## Install

### Claude Code plugin

```
/plugin marketplace add tasshin/tasshins-skills-lab
/plugin install tasshins-skills-lab@tasshins-skills-lab
```

### Codex

Codex discovers project skills in `.agents/skills/` at the root of your project and personal skills in `~/.agents/skills/`. For example, from this checkout you can install `check` for use across projects.

```sh
mkdir -p "$HOME/.agents/skills"
cp -R skills/check "$HOME/.agents/skills/"
```

For a project-only install, use that project's `.agents/skills/` as the destination in both commands. Codex also supports symlinks to individual skill folders if you want an install to follow changes in this checkout. [Codex skill docs](https://learn.chatgpt.com/docs/build-skills)

Try this in a new Codex chat. Select `check` from the skill picker when mentioning it.

> Use $check to proofread “i left teh book on the train.” Keep the deliberate lowercase and list any corrections.

You should see `teh` flagged as `the` and the lowercase `i` left alone.

### Other agents

For other agents, copy a folder from `skills/` into your agent's skills directory.

### Companion skills

When installing individual folders, include the companions for the workflows you plan to use.

- `make-a-video-game` uses `make-software` for its build loop. Both use `screen-by-screen-redesign` for UI work.
- `writing-moves` points to `check` for proofreading, `writing-with-questions` for starting a draft, and `walk-and-dictate` for dictation. `writing-with-questions` points to `review` for reviews, and `walk-and-dictate` uses `process-transcript` for long or messy dictation.
- `reading-guidance` helps you pick a book, then offers `preread` to help you start it. `story` uses `story-illustration` if you want to illustrate the finished piece.

## Validate front matter

Before sharing the pack, run `ruby scripts/check-skills.rb`. It checks that every skill folder has a `SKILL.md` with valid YAML front matter, a name matching the folder, and a nonempty description.

## Thanks

The structure of this repo is modeled on [qings-skills-lab](https://github.com/yanqingcheng/qings-skills-lab) by Yanqing Cheng.

## Licence

MIT. See [LICENSE](LICENSE).

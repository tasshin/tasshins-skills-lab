---
name: "ps"
description: "Progressive summarization: turn a text into an HTML page with sparse bold, nested highlights, summaries, and a view toggle. Use when the user types /ps or asks to progressively summarize a text."
---

# /ps — Progressive Summarization

Turn a source text (pasted, attached, or linked) into an HTML page with layered emphasis, so it can be read at three depths. Based on Tiago Forte's [progressive summarization](https://fortelabs.com/blog/progressive-summarization-a-practical-technique-for-designing-discoverable-notes/).

## 1. Get the source
- Read the full source. Read attached files completely; WebFetch URLs (or ask the user to attach the file if a site can't be reached).
- If nothing is provided with /ps, ask what to summarize.
- Note the source's structure: titles, chapters, sections, numbered subsections, tables, lists, figure links.

## 2. Choose the mode (decide silently, then name it in one line when delivering)
- **Full-text mode** — for public-domain or freely republishable text: laws, statutes, regulations, court opinions, government documents, pre-1929 works, or the user's own writing. The page presents the full original text, preserving its structure.
- **Notes mode** — for anything copyrighted: articles, blog posts, newsletters, transcripts, interviews, book excerpts, papers. Do NOT reproduce the text. Instead write condensed section-by-section notes in your own words (roughly 15–25% of the source length, shorter for very long sources), following the source's structure. At most one short direct quote (under 15 words) in the whole page. Each section links back to the matching section of the original (use anchor links when the source has them). Say at the top that these are notes, and link to the original.

## 3. Apply emphasis (the ratios are the whole point)
- **Bold**: the important passages — at most ~10% of the body words (the original text in full-text mode, the notes in notes mode). Err sparse (5–8% is fine).
- **Highlight**: the most important of the bolded passages — 10–20% of the bolded words.
- Every highlight sits INSIDE bolded text. Nothing is highlighted that isn't bolded.
- Bold whole meaningful phrases or clauses, not scattered single words. Highlights should read as the 'if you remember nothing else' core.
- Verify with a script: count body words (excluding summaries and headings), bolded words, highlighted words; confirm bold ≤ 10% of total, highlights 10–20% of bold, and highlights ⊂ bold. Adjust and recheck before publishing.

## 4. Add summary layers
- A 'Read nothing else' box at top: a few plain-English sentences on what the text is and what matters most.
- Brief plain-English summary at the top of each chapter/major section (and each section if the text is long or dense).
- Summaries are in neutral language and clearly visually distinct from the body.

## 5. Build the page
- Write one self-contained HTML file (no external dependencies).
- If an Artifact tool is available (Claude.ai, Claude Code), load its design skill first (for example `artifact-design`), then publish the file as an artifact. Otherwise, save the file locally and give the user its path.
- Three-view toggle: Full (bold + highlights shown in context) / Bold + highlights only / Highlights only. In condensed views, keep section headings and summaries visible and show elisions (…) where text was skipped.
- For long texts: collapsible sidebar table of contents linking to each chapter/section.
- Render tables, lists, and figure links faithfully.
- Readable typography, light/dark mode, works at phone width.

## 6. Deliver
- One line: what it covers, which mode, plus the actual measured ratios (e.g. 'bold 6% of text, highlights 12% of bold').
- Offer one natural next step only if there's a real one.
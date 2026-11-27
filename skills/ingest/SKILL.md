---
name: ingest
description: Ingest reference material (a file, a URL, or inline text) into the current repository, in the right place and format, with source attribution. Use when the user asks to ingest, import, or file reference material into a project.
---

Ingest external reference material into the current repository. The project's structure and conventions decide where it goes, how it is formatted, and how it might connect to existing content.

## Input

The user gives one or more of:

- A file path (for example, `~/Downloads/some-doc.pdf`)
- A URL (for provenance and source attribution)
- Inline text

If the user gives only a URL, fetch the content from the URL. If they give a file and a URL, the file is the content and the URL is the source.

## Steps

1. **Read the source material.**
   - **Local file:** read it directly.
   - **URL only:** extract clean content without summarizing it. If the [`summarize`](https://summarize.sh) CLI is available, use `summarize "<url>" --extract --format md`. It handles web pages, PDFs, YouTube transcripts, and more. Otherwise, use your web fetch tool.
   - **File and URL:** read the local file for content. Record the URL as the source.
   - Understand what the material is about.

2. **Learn the project's context.**
   - Read `CLAUDE.md` or `AGENTS.md` in the repo root to learn the project's structure and conventions.
   - Survey the repo's folders (the top level and the relevant subfolders) to learn where reference material lives.

3. **Choose the place and the format.**
   - Choose the right location in the repo (for example, `context/`, `references/`, or wherever the project keeps reference material).
   - Choose the right format. Convert to the project's preferred format if needed. For example, to convert Markdown to org-mode, use `pandoc -f markdown -t org` for accurate headings, links and lists, then clean up the output.
   - Add metadata at the top: title, source URL (if given), date added, and a one-line description.

4. **Write the file** in the chosen location.

5. **Suggest how to integrate it.**
   - Comment briefly on the material: what is valuable, and what is relevant to the user's situation or the project's goals.
   - Suggest specific cross-references or updates to other files in the repo.
   - Do NOT act on these suggestions without the user's approval.

## Rules

- Use the project's preferred file format (check CLAUDE.md and the existing files).
- Keep the source material's content faithful. Do not summarize or paraphrase it.
- Always include source attribution (URL, author, date) in the file's metadata when available.
- If the repo has no clear place for reference material, propose a location and ask before you create new folders.

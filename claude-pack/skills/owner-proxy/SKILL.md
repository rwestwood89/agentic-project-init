---
name: owner-proxy
description: Get a critical review of a draft the way the owner would give it, before the owner sees it. Use on a deck, explainer, memo or report section the owner will judge, especially after a rewrite, or when asked to "review it like I would", "what would I say about this", or for a proxy or owner-style review.
---

The owner reads drafts fast and stops at the first slide whose point they can't find. Their comments are short and blunt: "What is the point of this slide?", "where did this come from?", "how is this measured?". This skill runs a fresh reviewer that reads the draft through the owner's recorded comments and asks those questions first, so the owner's first read is spent on the decisions, not on finding the argument.

It is a filter, not a substitute. It cannot know what the owner wants beyond what they have written down, and it never decides the argument. `argument-first` is how you write; this is how you check what you wrote. The fact-check and visual reviews are separate jobs.

## What you give the reviewer

A fresh agent each time, never a fork and never one that has seen this conversation. Its brief is paths, plus two sentences in the owner's own words:

- **The draft.** For a deck, the slide text with speaker notes, and the rendered slide images. It judges what renders.
- **What the piece is for.** Who reads it and what they decide, quoted from the owner where possible.
- **The owner's record for this work.** The owner-words file, the concept or outline the owner reviewed, and their comments on earlier drafts. Comments in a `.pptx` live in `ppt/comments/*.xml`; extract them to a text file and pass that.
- **The shared correction corpus.** `~/owner-feedback/examples.md` (the owner's real corrections, rejected and replacement lines) and `~/.claude/rules/working-voice.md`.
- **Its instructions:** `{base_directory}/reviewer.md`.

Do not give it your summary, your view of what is wrong, or the sources behind the facts. A reviewer handed your conclusion tends to return it confirmed, and checking facts is the fact-check reviewer's job.

## What you do with what comes back

You own the quality of the artifact. The review is evidence, and a clean review grants nothing.

- **Fix what is yours:** an unclear point, a missing lead-in, an idea used before it is explained, a sentence that breaks the voice.
- **Never rewrite the owner's words to satisfy the reviewer.** Where a finding touches the owner's framing, positions or decisions, bring it to the owner as a question with the evidence.
- **Re-check before you act.** A finding that cites no recorded comment is the reviewer's opinion; weigh it as one.
- **After a large rewrite, run a fresh reviewer** rather than asking the same one to look again.

When the owner later corrects something the proxy missed, that correction is the most valuable thing this skill produces. Record it verbatim, with the line it replaced, in `~/owner-feedback/examples.md`, so the next review asks that question too.

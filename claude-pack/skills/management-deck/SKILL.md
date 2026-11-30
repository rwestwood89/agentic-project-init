---
name: management-deck
description: Build a PowerPoint deck the owner presents to executives, in the look of a reference deck, with clear messages, readable figures, speaker notes and sections. Use when the owner asks for a deck, slides, a presentation or a .pptx for management, or to turn an outline into slides, "like" an existing deck.
---

The owner presents this deck to executives who decide from it. They read each slide once, and the owner talks over it. A deck that looks like the company's other decks and lands one message per slide does its job; one that is correct but hard to read on a projector does not.

What the deck argues comes first, and belongs to `argument-first`: write and fix the title spine before building slides. Library mechanics (python-pptx, pptxgenjs, validation) are in the `pptx` skill. Reviews before handover are `independent-review` and, when the owner will judge it, `owner-proxy`. This skill is the part in between: turning an agreed argument into a deck that looks and reads right.

## What done looks like

- **It looks like the reference deck.** The owner names a deck to match; use its masters, layouts, theme, fonts and footer rather than imitating them. For Rondo work the usual reference is the G0 TDR deck (`~/Downloads/xrhb-controls-g0-tdr.pptx` when the owner points to it).
- **It has the shape of a management deck.** A short summary up front (the problem, the issues, the decisions, the plan), then parts with divider slides, then backup. PowerPoint sections match those parts. A section tracker on each content slide, as in the reference, shows where the reader is, and each slide shows its number.
- **One message per slide, and the slides read as one argument.** The title is the takeaway, each slide ends on the line that leads into the next, and nothing appears on a main slide that the slide doesn't explain. Detail goes to backup; each backup slide says which main slide it supports.
- **Speaker notes carry the rest.** How to read the figure, the method, the caveats, the sources: what the owner needs to say but the slide doesn't need to show.
- **Every figure reads when projected.** Charts are drawn at the size they take on the slide, so their text is real slide-size text, roughly 11 pt or more. Panel titles are short; the slide carries the message.
- **Every cross-reference is right.** "Slide 16" points at slide 16 after the last reorder.
- **It has been looked at.** Every slide rendered by PowerPoint itself and inspected before anyone else sees it.

## Techniques

Use what fits. `techniques.md` has the mechanics and the traps that cost time before.

- **Build the deck from a script in the repo, next to the work.** Every fix becomes a rebuild rather than a hand edit, numbers stay tied to their sources, and the owner's later corrections land in one place.
- **Start from the reference deck's file.** Open it, drop its slides, keep its layouts, and fill named layouts. Replace its PowerPoint sections with the deck's own.
- **Generate slide numbers in cross-references from the slide order**, never type them.
- **Redraw figures for the slide** rather than shrinking figures made for a page. Use one colour per series across the whole deck.
- **Render in PowerPoint and look at every slide**, as images or a contact sheet. Another renderer can differ, and the reviewers judge the renders you give them.
- **Never overwrite a deck the owner may have open or has commented on.** Write the next draft under a new name. The owner's comments on a returned draft are in the file; read them (`ppt/comments/*.xml`).

The charge-taper deck is a worked example: builder `~/echo-workspace/.project/active/charge-taper-decomposition/tools/ct_build_deck.py`, figures `tools/ct_slide_figs.py`.

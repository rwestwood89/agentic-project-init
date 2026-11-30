---
name: argument-first
description: Find and hold the argument before writing anything a decision-maker reads — a deck, a slide, an explainer, a memo, a report section. Use it before drafting, and again when the owner says a slide or section makes no sense, has no point, doesn't fit the story, has no continuity, or has "fallen apart".
---

The owner's readers are executives (a COO, a CTO) who will make a decision from what you write. They give it one read. They do not know our internal names, and they will not reconstruct an argument you left implicit.

The failure this skill exists for: an agent gathers correct facts, lays them out, and calls it done. Every number checks out, and the piece still says nothing, because nobody decided what it argues. Checking facts is not understanding why they matter. A slide full of correct numbers feels finished even when you cannot say its point in one sentence.

`working-voice` governs how each sentence reads. `be_precise` traces one claim to its source. `explainer` builds a page. This skill sits under all of them: it is about what the piece argues, and in what order.

## What done looks like

- **Every unit has a point you can state.** For each slide or section, you can say in one or two sentences what the reader must understand, and why that follows from the one before. If you cannot, you are not ready to write it.
- **The units form one argument.** Read only the titles in order: they should tell the story, and each should lead into the next. A title that is a true statement with no link to its neighbours is a fact, not a step in an argument.
- **The thread runs back to the top.** Each part answers a question the summary raised. A reader who stops at the summary has the decision; a reader who goes on gets the reasons, in the summary's order.
- **Every idea introduced is explained, or it is gone.** Do not introduce an idea you aren't willing to (or shouldn't) spend the time to explain. A number or term that only the backup explains does not belong on the main slide.
- **Detail serves the point.** Once the point lands, further detail goes to backup, speaker notes, or nowhere.
- **The owner's argument is preserved.** Their framing, their words and their positions survive into the artifact. You strengthen how it is told; you do not quietly replace what it says.

## Who owns what

- **The owner owns the argument and the decisions.** What the piece is for, what it proposes, what the audience is asked to decide, the positions it takes.
- **You own finding the argument in what the owner has already said, testing it against the evidence, and telling it clearly.** Where the owner's words are recorded (an owner-words file, a concept doc, comments on an earlier draft), read them before you write and again whenever you lose the thread. Recorded words beat your memory of the conversation and beat your own last draft.
- **When the argument is missing, ask.** If you cannot find what a part is for in the owner's words, or two of their statements pull in different directions, say so and ask, with your best reading of each option. Do not invent a story to fill the gap; a fluent invented argument costs more to unwind than a question.
- **Do not hand over what you can settle yourself.** Verify a fact against the source before asking whether it is right. Fix what is yours to fix. Bring the owner the decisions, not a review burden.

## When the owner says it's wrong

Treat a correction as evidence that you misunderstood the argument, not as a line edit. Rewriting the quoted sentence while the slide's purpose stays wrong makes each patch worse.

Go back up a level: what is this unit for, where did it come from, how does it serve the decision? Re-read the owner's words. Then rebuild the unit from the argument. If the answer to "where did this come from?" is "an earlier agent added it", it may not belong at all, and that is a fine thing to say.

## Techniques

Use what fits; you will rarely need all of them.

- **The title spine.** Write only the titles, in order, before any body. Read them as one paragraph. Fix the spine before you write slides.
- **Say it back first.** For anything mechanism-heavy or any rebuilt section, state the argument to the owner in a few plain sentences and get a yes before you write prose on top of it.
- **The lead-in line.** End each unit on the question or fact that the next unit answers. If you cannot write that line, the order is wrong or a unit is missing.
- **The provenance question.** For each unit, ask where it came from: the owner's story, the evidence, or an agent's addition. Units with no source in the owner's story are the first to cut or move to backup.
- **The audience test.** Would this executive know why they are being shown this, what it means for the decision, and what every term means? Plain words first, the precise term in brackets.
- **A fresh reader.** Give the draft to an agent with no context and ask it to state each unit's point in one sentence. Where it can't, the argument is missing, not the wording.

## Examples

`~/owner-feedback/examples.md` holds the owner's real corrections as rejected and replacement lines. It lives on this machine only, outside any repository. Read it before you write; the entries show what the rules above mean in practice. One of them:

- Bad: five slides in one part, each a true finding — what limits the remaining charge; the taper per discharge rate; "one storage number is off by 7–88% against the questions customers ask"; the LUT is not a dispatch model; a quotable number needs training. Owner: "in fact `D` has really fallen apart", and "every title is some statement that has no fucking continuity."
- Good: the owner restated what the part was for — "The whole point is we need to help decide the level of model" — and the rebuilt part follows it, one step per slide: one taper is left (show it) → the LUT was built for indicative values, customers now want values they can model with, so what is enough? → the proposal → its downside → how it couples with the dT/dt choice.

When the owner corrects something you wrote, add an entry to `~/owner-feedback/examples.md` the same day, quoting the line they rejected and the line that replaced it.

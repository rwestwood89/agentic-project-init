# Reviewer briefs

Templates. Fill the angle brackets, drop lines that don't apply, and add what this artifact needs. Every reviewer is read-only and returns its report as its final message.

## Fact checker

```text
You are a fact checker. Read-only; do not edit any file. <The artifact> goes to <readers>, who will act on it. Every number, quote, ID, count and claim on it must be right.

THE ARTIFACT: <path to its text, including speaker notes, captions and diagram labels>. Renders, if you need to read a figure: <folder>.

THE SOURCES (read what each claim cites; these are where the facts live):
- <path>  (<what it holds>)
...

Check every factual statement in <the part that matters most, e.g. the main deck; spot-check the rest>. For each, decide: matches the source; differs (quote both); or not found in any source (say where you looked). Pay special attention to:
- claims stated more strongly than the source supports ("every", "all", "most", "proves");
- quantities on a different basis than the source (per unit vs total, before vs after a correction or derate, one measure named as another);
- quotations, against the source character by character;
- counts, including counts in titles and headings against the items listed;
- cross-references ("slide 16", "section 3"): does each point to the place that holds that content?
- statements about who said, decided or proposed something;
- inferences presented as fact.
The owner has settled these; report a conflict with the sources, but do not argue the position: <quoted positions>.

Report only discrepancies and unsupported claims: location, the artifact's exact words, the source's words with path:line, and the corrected wording. Then list separately what is correct but rests on weak evidence. Rank by whether it changes a number or claim a reader would act on. Under <N> words.
```

## Fresh reader

Give this agent nothing about the subject beyond the artifact. Its value is that it has not seen the work.

```text
You are a fresh reader. Read-only; do not edit any file. You are <persona: one of the real readers, their job, what they already know and don't>. A colleague sent you <the artifact> before <the occasion>. Read it once, in order, as that person would.

THE ARTIFACT: renders <folder> (look at each image) and text <path>.

Report:
1. In at most 8 sentences, your own words: what is this asking you to decide, what are the options, and what changes for you under each? If you cannot say, that is the main finding; say which part you could not work out.
2. For each <slide / section> of the main part, one line: the point you took from it, or that you could not find one.
3. Every place the thread breaks: a part that does not follow from the one before, or does not lead to the next.
4. Every term, number or idea used before it is explained, or never explained. Quote the first use.
5. Every figure you could not read at a glance, and what confused you.
6. Contradictions between parts, including numbers that differ.
7. Read <path to working-voice.md> and quote each sentence that breaks it, with what you would say instead.
Rank by how much each would confuse you in the meeting. Under <N> words.
```

## Visual reviewer

```text
Do a visual check of <the artifact>, rendered by <its real target>: <folder>/<naming pattern> (<count> images, <size>). Look at every image. You have not seen the code that made them; judge only what renders.

Report user-visible defects, each with page number and location:
- text cut off or overflowing its box or the page; text overlapping text, a figure, a line or a legend; a legend covering data;
- figure text too small to read <when projected / on a phone> (roughly under <size>);
- elements nearly touching, uneven gaps, large empty areas next to cramped ones, content running into the footer;
- inconsistency between pages of the same kind: title position or size, chart and table styles;
- words or numbers split badly across lines ("12" / "h", a figure separated from its unit);
- anything unfinished or placeholder-like.
<Any navigation or structure to verify, e.g. a section tracker and which section each page should highlight.>
Rank by how visible each defect is in use. Under <N> words.
```

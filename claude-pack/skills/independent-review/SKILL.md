---
name: independent-review
description: Have independent reviewers check a finished artifact before the owner sees it — a deck, a page, a memo, a report. Separate fresh agents check facts against the sources, read it as the real audience, and inspect every rendered page or slide. Use before handing over anything the owner will share or decide from, or when asked to "seek independent review", "get it reviewed", "fact-check it" or "check the visuals".
---

You have read your own artifact too many times to see it. You see what you meant, not what renders, and you believe the numbers because you put them there. Reviewers who have not seen the conversation catch what you can't. Each gets one job, because a reviewer asked to do everything does each part badly, and the jobs find different problems.

`owner-proxy` predicts the owner's own reaction; run it alongside these when the owner will judge the work. `explainer-orchestrated` is the full pipeline for an HTML explainer and carries its own page-reviewer briefs; this skill is for any artifact, and its briefs generalise those.

## The reviewers

Pick the ones that apply. Their briefs are in `briefs.md`.

- **Fact checker.** Every number, quote, ID, count, cross-reference and "the source says" against the sources, and every claim stated more strongly than its source supports. Give it the sources, not your summary of them.
- **Fresh reader.** One of the real readers, as a persona who does not know the subject. Can they say what the artifact asks them to decide, and where do they get lost? Give it the artifact only.
- **Visual reviewer.** Every rendered page or slide as an image: overflow, overlaps, unreadable figure text, inconsistency between pages of the same kind. Give it the renders only.

Run them at the same time, each as a fresh agent that has not seen this conversation. Do not merge them into one.

## Before you send it

Render the artifact in its real target and look at every page yourself: PowerPoint for a `.pptx`, a browser for HTML. A preview in another tool can differ, and reviewers judge the renders you give them. Fix what you can already see; reviewer time is better spent on what you can't.

Tell each reviewer what the owner has settled and must not be challenged: their positions, their framing, their decisions, quoted. Without that, reviewers spend findings arguing with the owner.

Give each reviewer paths, not conclusions. A reviewer handed your view tends to return it confirmed.

## When the findings come back

You own the result. A review is evidence, and a clean review grants nothing.

- **Check each finding against the source before you act on it.** Some will be wrong.
- **Structure findings mean rebuild, not patch.** If a reviewer could not say what a part is for, or the top and the end disagree, rebuild that part from its argument (`argument-first`). Patching sentences on a wrong structure does not converge.
- **Fix every instance, not only the one quoted.**
- **Never rewrite the owner's words or reverse their positions to satisfy a reviewer.** Where a finding touches them, bring it to the owner as a question with the evidence.
- **Render again and look after the fixes.** Fixes break layout.
- **After a large change, send a fresh round** rather than asking the same agents to look again.

When you hand over, say what the reviewers found that you did not change and why, and what is left for the owner to decide.

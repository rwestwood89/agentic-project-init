# Spec: Proxy feedback cases

**Status:** Draft
**Owner:** Reid W
**Created:** 2026-11-19
**Complexity:** LOW–MEDIUM
**Branch:** none yet

## Problem

The owner has started building an owner-proxy reviewer (`claude-pack/skills/owner-proxy/`). It is a fresh subagent that reads a draft the way the owner would and reports what the owner would say before they say it, grounded in the owner's recorded comments. It came out of a session where the owner judged the agent's work "really high quality" and asked how to "bottle" it. The owner split the answer into independent pieces instead of one large skill: an understanding skill (`argument-first`), an example store of real corrections, the owner-proxy reviewer, an independent review harness, and deck construction.

The proxy was backtested the same day on a real case: an earlier draft of a management deck that the owner had commented on, with the comments stripped and held out of the reviewer's brief. The first run caught one of the owner's four reactions in part. After one change it caught two, and it still missed two that were gaps against the owner's own recorded brief for those slides. The owner chose to make one more change and stop tuning, because four comments on one deck is too small a sample: tuning to it would overfit. The next improvement needs more cases.

So the owner wants a feedback mechanism they can invoke from any conversation, in their words:

- **[OWNER-VERBATIM]** "Tag a conversation to be used as a test case"
- **[OWNER-VERBATIM]** "Provide a rating 1-10"
- **[OWNER-VERBATIM]** "That way we can build a dataset for improving the proxy over time"

The desired end state: while working, the owner marks the current conversation as a test case with a 1–10 rating in one short invocation. Over weeks this builds a set of cases that can be replayed against the proxy, as the backtest above was, to measure whether a change to the proxy helps or hurts.

What the backtest needed from a case `[EXAMPLE]` — the working instance of what a replayable case holds, not a required file layout:

- the draft as the owner saw it, before their reactions (for a deck: the file with comments stripped, rendered to images);
- the owner's verbatim reactions and what each was about (for a deck: comments anchored to slides);
- the owner's record for the work as of that moment (their own words and the brief they gave), not a later version;
- what the piece was for, in the owner's words.

## Success Criteria

- [ ] From a conversation in any project, the owner records a case with one short invocation carrying a 1–10 rating and an optional note, and a self-contained case appears in the cases folder.
- [ ] A fresh agent can run the owner-proxy reviewer against a case using only that case's folder: no original project, no transcript, no conversation.
- [ ] In a replay, the reviewer's inputs never include the owner's reactions or rating; those stay available to whoever scores the run.
- [ ] No case content is written to any git-tracked location.

## Known Requirements

- **[NEED]** The owner can tag the current conversation to be used as a test case for the owner-proxy. (Owner, 2026-11-19, verbatim above.)
- **[NEED]** Each case carries the owner's 1–10 rating of the draft they were shown. This rating is required. When an owner-proxy review ran on that draft, the case can also carry a 1–10 rating of how useful that review was; this second rating is optional. (Owner confirmed option (c), 2026-11-19: "that's right".)
- **[NEED]** Tagging extracts a self-contained case package at the time of tagging, not a pointer to the conversation: the draft as the owner saw it, the owner's verbatim reactions and what each was about, the owner's record for the work as of then, what the piece was for in the owner's words, the rating or ratings, and the note. A transcript pointer may be kept alongside, as a bonus only. (Owner chose (b), 2026-11-19.)
- **[NEED]** Cases live in a new folder in the user's home directory that is not git-tracked. (Owner, 2026-11-19: "some new folder in the user home directory -- I don't want it git-tracked".)
- **[NEED]** The mechanism is for the owner-proxy only. (Owner, 2026-11-19: "proxy only. keep this a tight scope. if it works well we can expand later".)
- **[HARD]** Claude Code deletes transcripts after 30 days by default (`cleanupPeriodDays` is unset in `~/.claude/settings.json`; the oldest transcript on disk is 30 days old), and a long session's transcript is 50–60 MB. The case cannot depend on the transcript to be replayed.
- **[HARD]** This repository is public on GitHub (`rwestwood89/agentic-project-init`). The recording skill can live in `claude-pack/`, but neither the skill text nor anything it writes into this repository may carry work content.
- **[INFERRED]** The owner's reactions are captured verbatim, never summarized. The backtest scored the proxy against the owner's exact words, and a paraphrase would grade the proxy against the agent's reading instead of the owner's.
- **[INFERRED]** The draft and the owner's record are copied as of the moment of tagging. Both keep changing after the owner reacts, and a replay against the later version would leak the fix into the test.
- **[INFERRED]** Recording a case does not require that the owner-proxy ran on that draft. Most first cases will come from work done before the proxy existed.
- **[INFERRED]** A replay is only a test if the proxy has not already seen the case's answers. The proxy's own instructions and its correction corpus grow from the owner's corrections, and some of those corrections come from cases (today's draft-1 comments are quoted in `owner-proxy/reviewer.md`). Each case records which of the owner's reactions have also been written into the proxy's instructions or corpus, so a replay of that case can run without them. (Product-lens spec-F1, 2026-11-19.)
- **[INFERRED]** The invocation costs the owner one line. The agent does the extraction from the conversation and the files, and asks the owner only when it cannot tell which draft or which reactions the case is about.

## Non-Goals

- Out of scope: cases for other skills (argument-first, explainer, decks in general). The owner wants the proxy first and will expand if it works.
- Out of scope: an automated replay-and-score harness. Replaying a case is done by hand, as the first backtest was, until there are enough cases to make a harness worth building.
- Out of scope: changing the owner-proxy reviewer itself. This item builds the dataset; improving the proxy from it is later work.

## Open Questions / Deferred to design

- The folder's name and location under `~` (for example `~/proxy-cases/`), and the layout inside a case.
- Skill name and argument shape. Under ADR 0009 the capability is a directory skill (`claude-pack/skills/<name>/`, or a file inside `owner-proxy/`), not a command file. Working example `[EXAMPLE]`: `/proxy-case 6 "slides 8–10 lost me"`.
- How the agent identifies which draft and which reactions the case covers when a conversation holds several drafts. Likely: the most recent draft the owner reacted to, unless the owner names one; one case per invocation.
- How reactions given outside the conversation are captured, such as comments inside a `.pptx` (`ppt/comments/*.xml`), and how a deck is rendered for the snapshot.
- Whether today's draft-1 backtest material, now in a session scratchpad that will be cleared, becomes the first case.

## Related Artifacts

- **Reviewer being improved:** `claude-pack/skills/owner-proxy/` (`SKILL.md`, `reviewer.md`)
- **Sibling skill:** `claude-pack/skills/argument-first/SKILL.md`
- **Existing feedback conventions:** `.project/feedback/README.md` (pack-prompt corrections), `claude-pack/skills/_my_mental_model_v2/feedback/` (verbatim bad/good corpus read by a reviewer)
- **Pattern source:** `.project/concepts/agent-builder-skill.md` (main / review / feedback pattern)
- **Decision records:** `.project/adr/0009-directory-skills-pattern.md` (new capabilities ship as directory skills), `.project/adr/0012-mental-model-prompt-feedback-split-and-reviewer.md` (feedback stays attributed to the run and artifact it reviewed)
- **Product Lens:** `.project/active/proxy-feedback-cases/product-lens.md`
- **Design:** `.project/active/proxy-feedback-cases/design.md` (to be created)

# Backlog

## P0 - Critical / Active

### [EPIC-002] Migrate Commands from Artifacts ✅

**Priority:** P0
**Status:** Complete
**Estimate:** L (incremental)
**Category:** Command Migration

#### Problem

The `artifacts/agentic_codebase_template/.claude/commands/` directory contains battle-tested commands that need to be migrated into `claude-pack/commands/`. However:
- Some commands may need updates/improvements
- We want to review each one before migrating
- Some may overlap with existing commands (e.g., `project-manage.md`)

#### Commands to Migrate

| Command | Size | Notes |
|---------|------|-------|
| `spec.md` | 8KB | Core workflow command - **MIGRATED** |
| `design.md` | 11KB | Core workflow command - **MIGRATED** |
| `implement.md` | 5KB | Core workflow command - **MIGRATED** (BL-001 integrated) |
| `research.md` | 5KB | Investigation workflow - **MIGRATED** |
| `code-review.md` | 14KB | Quality workflow - **MIGRATED** |
| `code-quality.md` | 6KB | Quality workflow - **MIGRATED** |
| `quick-edit.md` | 3KB | Lightweight workflow - **MIGRATED** |
| `git-manage.md` | 18KB | Advanced workflow - **MIGRATED** |
| `my-plan.md` | 10KB | Planning workflow - **MIGRATED** (renamed to `plan.md`) |
| `project-manage.md` | 12KB | Compare with existing - **KEPT EXISTING** |

#### Migration Strategy

For each command:
1. **Review** - Read and understand what it does
2. **Compare** - Check if we have an existing version
3. **Decide** - Keep as-is, modify, merge, or skip
4. **Migrate** - Copy to `claude-pack/commands/` with any improvements
5. **Test** - Verify it works through symlink

#### Sub-items (migrate incrementally)

- [x] **EPIC-002.1**: Migrate `spec.md` - Core workflow, review for improvements
- [x] **EPIC-002.2**: Migrate `design.md` - Core workflow, integrate BL-004 ideas
      - *Init reqs: Optional project docs (structure, patterns, commands); inline metadata approach*
- [x] **EPIC-002.3**: Migrate `implement.md` - Core workflow, integrate BL-001 improvements
      - *Init reqs: CLAUDE.md for env/test commands; plan.md + design.md + spec.md; optional CURRENT_WORK.md*
- [x] **EPIC-002.4**: Migrate `research.md` - Investigation workflow
      - *Init reqs: `.project/research/` directory; optional project docs in CLAUDE.md*
- [x] **EPIC-002.5**: Migrate `quick-edit.md` - Lightweight edits
      - *Init reqs: None new - uses existing `.project/active/{feature}/` structure*
- [x] **EPIC-002.6**: Migrate `code-review.md` - Quality workflow
      - *Init reqs: `.project/reports/` for ad-hoc reviews; uses existing active structure*
- [x] **EPIC-002.7**: Migrate `code-quality.md` - Quality checks
      - *Init reqs: CLAUDE.md with test/lint/format commands; uses existing active structure*
- [x] **EPIC-002.8**: Migrate `my-plan.md` - Planning workflow (renamed to `plan.md`)
      - *Init reqs: Requires spec.md + design.md in active dir; CLAUDE.md for env/test commands*
- [x] **EPIC-002.9**: Review `git-manage.md` - Large, kept as single command (worktree workflow)
      - *Init reqs: `.claude/settings.local.json` for worktree permissions; CLAUDE.md for env setup*
- [x] **EPIC-002.10**: Compare `project-manage.md` - Kept existing claude-pack version (already better)
      - *Init reqs: CURRENT_WORK.md, EPIC_GUIDE.md, CHANGELOG.md; uses all .project/ dirs*
- [x] **EPIC-002.11**: Update project initialization with accrued requirements
      - Added `claude-pack/claude-md-checklist.md` - guidance for CLAUDE.md content
      - Added `project-pack/research/` and `project-pack/reports/` directories
      - Commands gracefully handle missing CLAUDE.md info (ask user, explore codebase)

#### Accrued Initialization Requirements

Use `{keyword}` pattern where possible to enable script-based customization.

| Requirement | Source | Type | Notes |
|-------------|--------|------|-------|
| `CLAUDE.md` | 002.3 | Required | Environment, test, and quality commands |
| `.project/active/{feature}/` | 002.1-3 | Required | Directory for active work items |
| `.project/backlog/BACKLOG.md` | 002.1-2 | Required | Backlog tracking |
| `.project/research/` | 002.1-2 | Required | Research artifacts |
| `.project/completed/` | 002.1 | Required | Archived completed work |
| `spec.md`, `design.md`, `plan.md` | 002.3 | Required | Per-feature documents in active dir |
| Project docs (structure, patterns, commands) | 002.2 | Optional | Referenced in CLAUDE.md if they exist |
| `CURRENT_WORK.md` | 002.3 | Optional | Status tracking |
| `{feature-name}` | 002.1-3 | Pattern | Used in paths, should be kebab-case |
| `.project/research/` | 002.4 | Required | Research output directory |
| `{YYYYMMDD-HHMMSS}_{topic}.md` | 002.4 | Pattern | Timestamped research filename |
| `.project/reports/` | 002.6 | Required | Ad-hoc review reports |
| `plan.md` | 002.8 | Required | Per-feature implementation plan |
| `CURRENT_WORK.md` | 002.10 | Optional | Active work tracking (root of .project/) |
| `EPIC_GUIDE.md` | 002.10 | Optional | Epic decomposition methodology |
| `CHANGELOG.md` | 002.10 | Optional | In .project/completed/ |

*Migration complete. See EPIC-002.11 for consolidated requirements.*

#### Notes
- Do incrementally - one command at a time with review
- Some commands may fold into each other
- BL-001 and BL-004 improvements can be applied during migration

---

## P1 - Writing for a human reader

### [VOICE-001] Spread the reader-first explanation across the other artifacts

**Priority:** P1
**Status:** Not started
**Estimate:** M
**Category:** Rules and prompts

#### Problem

Agents here write prose a person cannot read on one pass. The failure repeats in every kind of output: the artifact, the rules meant to guide the artifact, and the artifacts written to improve those rules. Four fresh reviewers checked the mental-model skill against `claude-pack/rules/working-voice.md` on 2026-09-03 and found the same patterns in all of them, including inside the feedback file whose own entries name those patterns.

The cause sits under the rules rather than in them. An agent pays nothing to read a dense sentence, so packing meaning into fewer words feels to it like better work, and nothing warns it. Rules about shape do not fix this, because the agent breaks them while holding them.

`design_synthesis.md` and `visualize.md` now open with an explanation of how a person actually reads, why the agent cannot feel the cost, and a test that can fail: take a sentence away from its context and say what it means in different words.

#### Work

- Decide where the explanation belongs so it is written once. Candidates: `claude-pack/rules/working-voice.md` as a new opening section, or a short rule file the other rules point at.
- Put it in front of every agent that writes prose a person reads. The `_my_*` commands that produce specs, designs, plans, research, reviews, and handoffs all qualify.
- Add the take-it-out-of-context test to the places that already have a pre-delivery check, so the check can fail rather than only counting shapes.
- Sweep `SKILL.md` for the mental-model skill. The 2026-09-03 review found roughly forty instances across pre-existing text, most of them "X, not Y" constructions and steps that act as their own subject ("Step 9 records it").
- Re-run a fresh reviewer against `working-voice.md` after each pass. The writing agent cannot check its own work here, which is the whole point.

#### Acceptance Criteria

- [ ] The explanation lives in exactly one place, and every prose-writing command reaches it.
- [ ] A fresh reviewer, given only `working-voice.md` and a sampled artifact, finds no instance of the named patterns.
- [ ] The pre-delivery checks include a test a writer can fail, not only shape counts.

#### Notes

Evidence from 2026-09-03 sits in the session transcript and in `.project/active/mental-model-reviewer/`. The owner's framing: value does not mean packing the most information into the fewest words. Make it intelligible first.

## P1 - Agent Knowledge Homes

### [KNOWLEDGE-HOMES] Agent Knowledge Homes

**Priority:** P1
**Status:** Draft
**Estimate:** 2.5-4 days (3 items)
**Category:** Rules and prompts

Retire the pack's hidden memory and transcript machinery, give execution facts a single tracked home that ships write-only as a deliberate test, and reshape session bookkeeping so `CURRENT_WORK.md` holds only current state while recent history reaches the agent through a bounded read. Removes four references that misdirect every session, deletes a subsystem that 1M context windows made obsolete, and produces the evidence needed to decide whether an agent-learning loop is worth building at all.

The register ships with instructions and no reader on purpose. Its contents are the deliverable: emptiness, junk, and four good facts are all valid results, and each answers whether a read path is worth building. This is the first slice of `EPIC-003`, which stays open for the loop itself.

**Epic:** `.project/backlog/epic_knowledge_homes.md`
**Concept:** `.project/concepts/agent-knowledge-and-enforcement.md`

**Items**:
- [ ] Item 1: Retire dead pack content (1-1.5 days) — delete the memory and transcript subsystem, `example-rules.md`, and every reference to them; the four hidden feedback entries are dispositioned in place rather than migrated, two of them as direct pack edits (`.project/active/retire-hidden-memories/spec.md`, *Why nothing migrates*)
- [ ] Item 2: Execution register, write-only (0.5-1 day) — the register, its density bar and format, seeding in `project-pack/`, the write beat at `close`, and removal of the `Lessons Learned` field (depends on 1)
- [ ] Item 3: Session bookkeeping (1-1.5 days) — `wrap_up`'s final shape, `CURRENT_WORK.md` cut to current state, bounded history read at boot (depends on 1, 2)

**Sequencing note:** `AOP-005` runs after this epic, per owner call 2026-09-09. This epic leaves the pack with zero hooks, which is the clean slate AOP-005 starts from.

---

## Completed / Archived

### ~~[EPIC-001] Project Initialization Strategy~~ ✅

**Status:** Simplified & Completed (2025-12-30)
**Outcome:** Instead of building complex auto-detection, simplified to:
- Check for CLAUDE.md, suggest `/init` if missing
- Added merge strategy for existing `.project/`
- Moved `project-pack/` to top level

**Archived to:** `.project/completed/20251230_epic_init_strategy.md`

---

## ~~P0 - Critical / Active~~

### ~~[WORKFLOW-V2] Workflow v2 Redesign~~ ✅

**Priority:** P0
**Status:** Complete (2026-07-01)
**Estimate:** 6-8 days (9 work items)
**Category:** Workflow Redesign

Pipeline redesign: new bridge command (epic_plan), certification step (audit), archive command (close), consolidated pre-PR gate, Required Reading traceability from concepts through implementation.

**Items**:
- [x] Item 1: Epic Template Foundation (0.5 days)
- [x] Item 2: `/_my_epic_plan` command (1-1.5 days) — depends on 1
- [x] Item 3: Pipeline Required Reading (1 day) — depends on 1
- [x] Item 4: `/_my_audit` certification (1-1.5 days)
- [x] Item 5: `/_my_close` command (0.5-1 day)
- [x] Item 6: `/_my_pre_pr` command (0.5-1 day)
- [x] Item 7: `/_my_status` command (0.5 days)
- [x] Item 8: `/_my_design_review` rename (0.5 days)
- [x] Item 9: Cleanup + Codex rebuild (0.5 days) — depends on 2-8

**Archived to:** `.project/completed/20260701_epic_workflow_v2.md`

---

## P0 - Mental Alignment Skill v2

### [MENTAL-ALIGN-V2] Mental Alignment Skill v2

**Priority:** P0
**Status:** Draft
**Estimate:** 4-5.5 days (5 items)
**Category:** Skill Implementation

Replace the failed single-agent `/_my_mental_model` command with a two-agent, one-pause skill directory. Three diagnosed structural failures in v1 (thinking unnamed, reasoning dropped, shape mandatory) are repaired by splitting synthesis and render into two agents separated by a mandatory human pause, with context policy classified from the request and two-tier feedback.

**Epic:** `.project/backlog/epic_mental_alignment_skill.md`

**Items**:
- [ ] Item 1: Codex Resume Spike (0.5 days) — determine if Codex can resume a spawned agent
- [ ] Item 2: Directory-Skill Build Pattern (1-1.5 days) — wire Claude skill → Codex skill pipeline for directory skills with siblings
- [ ] Item 3: V1 Retirement (0.5-1 day) — delete command + builder, remove build wiring, update docs/tests (depends on 2)
- [ ] Item 4: Coordinator + Synthesis Step (1-1.5 days) — classification, spawn, synthesis markdown, mandatory pause (depends on 2, 3)
- [ ] Item 5: Render + Switch + Feedback (1-1.5 days) — render paths, comparison, feedback tiers + promotion (depends on 4, 1)

---

## P0 - Anchor on the Point

These five tickets address one root failure: agents lose the purpose of the work and produce
artifacts anchored on mechanics instead of outcomes. They are discrete strategies but need to be
considered together and prioritized as a group.

**Root cause (observed):** The agent reads for actions, not intent. Every "understand the point"
instruction in the pipeline can be satisfied by extraction or skipped silently. The concept doc —
the source of truth — already mixes outcomes with solution architecture, so even faithful
extraction propagates design vocabulary into problem space. The pipeline has 26 point-anchoring
mechanisms; zero produce a checkable artifact whose wrongness is visible without human review.

**Reference:** `.project/research/20260818-151200_anchor-on-the-point-inventory.md`

---

### [AOP-001] Keep the concept stage outcome-pure

**Priority:** P0
**Status:** Backlog
**Estimate:** M
**Category:** Command Improvement
**Affected File:** `claude-pack/commands/_my_concept.md`

#### Problem

The concept doc is the source of truth for what the work is and why. But the current
`/_my_concept` command allows — and the agent gravitates toward — mixing outcomes with solution
architecture. Terms like "stage contract," "attributed chain," and "content-addressable artifacts"
leak into the problem space, and every downstream document inherits them. By the time the
orchestrator reads the concept, it's thinking in stages and artifacts instead of "the user wants
to tweak a setting and refit."

The concept doc for the staged-fitting pipeline captures "iterate on hyperparameters" strongly,
"fit other xRHB configs" as intent only, and "iterate on model forms" weakly — despite all three
being stated in the concept conversation.

#### Strategy

Groom `/_my_concept` to enforce outcome/behavior language and reject solution architecture:

- **No terms that don't exist before this work.** If the concept introduces vocabulary (stages,
  artifacts, chains, contracts), it's doing design, not capturing the problem.
- **Problem framed as cost.** What can't the user do today, and what does it cost them?
- **Success framed as capability.** What does the user do differently after?
- **Strategy at the "what, not how" altitude.** "Replace the scattered fitting process with a
  clean pipeline" — not "four explicit configurable steps with content-addressed artifacts."

Build a set of product-anchoring documents (including PDRs) that can be used for outcome
grounding, free of design and code biases.

#### Acceptance Criteria

- [ ] `/_my_concept` has explicit guidance rejecting solution-architecture language
- [ ] The concept template separates problem/cost from strategy, with strategy constrained to
      "what, not how"
- [ ] Product-anchoring document set identified and referenced (concept, PDRs, epic problem
      statements)
- [ ] Test: re-run the staged-fitting concept through the revised command; all three outcome
      dimensions (model iteration, hyperparameter iteration, multi-config fitting) captured at
      equal strength

---

### [AOP-002] PDRs as live anchors during execution

**Priority:** P0
**Status:** Backlog
**Estimate:** S
**Category:** Workflow Improvement
**Depends On:** AOP-001 (product-anchoring doc set)

#### Problem

PDRs (Product Design Records) are currently written after implementation as anchoring for future
work. But the execution process — spec, design, implementation — is where the point gets lost.
A PDR written at the start of an activity, with status tracking, would serve as an outcome anchor
*within* the pipeline, not just after it.

#### Strategy

- Add status field to PDRs: `draft` | `in-progress` | `completed`
- PDR written at activity start, referencing the spec or epic it supports
- Pipeline commands can read the PDR for outcome grounding (the "what does done look like for
  the user" framing) without touching design docs or code
- Status tracks whether the capability has been implemented, addressing the "we want to do it
  but it hasn't been built" ambiguity

#### Acceptance Criteria

- [ ] PDR template includes status field with defined values
- [ ] PDR creation integrated into pipeline entry (concept or spec stage)
- [ ] At least one pipeline command (design, implement) references the PDR for outcome grounding
- [ ] PDR updates to `completed` as part of `/_my_close`

---

### [AOP-003] Carve out infected language from prompts

**Priority:** P0
**Status:** Backlog
**Estimate:** L
**Category:** Prompt Improvement

#### Problem

Pipeline command prompts use compressed, jargon-heavy language that agents pattern-match and
propagate. "Attributed chain," "stage contract," "conservatism as configuration" — these terms
become the agent's working vocabulary, and once the vocabulary is set, the agent writes about
mechanisms instead of outcomes. The human review checkpoints become expensive because the
reviewer has to decode the jargon to verify the point.

#### Strategy

Go through all prompts and rewrite in simplified technical English. Add voice guides where needed.

#### Open question (noted by owner)

This is a genuine tension. 99% of the markdown is consumed by another AI, so compressed
language is token-efficient for agent-to-agent communication. But if we permit it, the remaining
human checkpoints become painfully expensive. And it is hard to get Claude to code-switch between
compressed-for-agents and plain-for-humans — it tends to write everything in whatever register it
last read.

Two approaches to test:
- **Full plain English everywhere.** Longer prompts, but human-readable at every checkpoint.
  Agents may produce clearer output because their input is clearer.
- **Plain English for outcome-facing sections only.** Allow compressed language in mechanism
  sections (design internals, implementation details) but enforce plain language in problem
  statements, success criteria, and "The Point" sections.

#### Acceptance Criteria

- [ ] Audit of all `_my_*` commands for jargon-heavy language
- [ ] At least the outcome-facing sections rewritten in plain technical English
- [ ] Decision documented: full plain English vs. outcome-sections-only
- [ ] Voice guide updated or extended if needed

---

### [AOP-004] Fix test quality — real behaviors, not existence proofs

**Priority:** P1
**Status:** Backlog
**Estimate:** L
**Category:** Quality Improvement

#### Problem

Tests generated by agents are currently useless:
- ~95% prove a thing exists (class instantiates, method returns something, file is present)
- Almost none test real edge cases or end-to-end behaviors
- The test suite gives false confidence — green check marks on tests that don't verify anything
  meaningful

This connects to the anchoring problem: an agent that doesn't understand the *point* of the code
writes tests that check structure, not behavior, because structure is extractable and behavior
requires understanding.

#### Strategy

TBD — needs its own research/concept pass. Possible directions:
- Test prompts that require stating the behavior under test before writing the assertion
- Example-based guidance: "a good test for a fitting pipeline checks that changing a
  hyperparameter produces a different fit, not that the pipeline object has a `fit` method"
- Spec-derived test requirements: success criteria in the spec map to test cases

#### Acceptance Criteria

- [ ] Concrete strategy defined (needs research)
- [ ] At least `/_my_implement` updated with test-quality guidance
- [ ] Measurable: ratio of behavior-testing vs. existence-testing assertions improves in a
      real project

---

### [AOP-005] Force contemplation on outcomes — comprehension pump

**Priority:** P0
**Status:** Backlog — sequenced after `KNOWLEDGE-HOMES` (owner call, 2026-09-09)
**Estimate:** M
**Category:** Hook / Enforcement Mechanism

**Scope note (2026-09-09).** This item owns the hook-plus-subagent mechanism for the pack. The fifth thread of `.project/concepts/agent-knowledge-and-enforcement.md` — converting always-on rules into automatic checks — is the same mechanism aimed at a different target, and is tracked here rather than duplicated. Whichever spike runs first answers the other's open question. `KNOWLEDGE-HOMES` removes every hook from the pack, so this item starts from zero hooks and no working precedent for a hook that injects text or spawns a subagent.

#### Problem

The pipeline has 26 "understand the point" instructions. All 14 instruction-type mechanisms can
be silently skipped. All 5 template slots can be filled by extraction. The 4 product-lens gates
catch contradiction but not absence. Zero mechanisms produce a transfer task — a question whose
answer requires synthesis, not extraction.

The core asymmetry: the agent does 100% of steps that produce an auditable artifact and ~0% of
steps that are "read and understand." Norms get skimmed; steps that must produce checkable
output get done.

#### Strategy

Convert "understand the point" into steps that emit something checkable, using two approaches:

**Exhibit A: Comprehension-pump hook (directed self-reflection)**

A Stop hook that blocks the agent with three directed transfer questions before allowing
completion at high-leverage moments (orchestrator orientation, handoff writing, deliverable
writing). Each question forces a different kind of synthesis:

1. "What problem existed before this work — what couldn't the user do?"
2. "What does the user do differently after? What capability do they gain?"
3. "How does the strategy solve that specific problem? Why this approach?"

The hook is three static strings, no LLM critic. Value: forces three re-derivation passes.
Limitation: the agent can still produce three plausible-sounding wrong answers — but it's
harder than producing one, and the output is visible.

Full design and implementation options documented in:
`.project/research/20260818-151200_anchor-on-the-point-inventory.md` (Hook Implementation section)

**Exhibit B: Multi-turn outcome anchoring before execution**

A prompting pattern that anchors the agent on outcomes before it reads any design docs or code.
The agent reads ONLY the concept doc and product-anchoring materials, then answers directed
questions about the problem and strategy. Only after this anchoring step does it proceed to
read design/implementation docs.

Tested manually with promising results: the agent produced nuanced, graded analysis of outcome
capture strength ("captured strongly," "captured as intent only," "captured weakest") when
restricted to the concept doc and asked transfer questions. Unclear if the pattern holds without
human follow-up questions — needs testing.

Example prompt pattern (tested on staged-fitting-pipeline):
```
Read ONLY the concept doc. In 5 sentences or less, cover:
- What is the problem we are solving
- What are the fundamental design patterns that must hold
- What does that mean for the design of [specific item]

Do NOT read any documents I did not directly reference.
```

#### Open design questions

1. Can the Stop hook's three-pass pattern produce the same depth as human-directed questioning,
   or does it flatten to extraction without follow-up?
2. Should the outcome-anchoring step be a separate command (`/_my_orient`) or integrated into
   existing commands?
3. How to prevent the agent from reading design/code docs during the anchoring step — instruction
   ("do NOT read") vs. structural (subagent with restricted tool access)?

#### Acceptance Criteria

- [ ] At least one approach (hook or multi-turn) prototyped and tested on a real work item
- [ ] Test result documented: did the agent's understanding improve measurably vs. baseline?
- [ ] If successful, integrated into at least the three high-leverage points (orchestrator
      orientation, handoff, deliverable writing)
- [ ] The agent's comprehension output is visible (not just internally processed)

---

### [AOP-006] Design review questions must be grounded in end-product terms

**Priority:** P0
**Status:** Backlog
**Estimate:** M
**Category:** Command Improvement
**Affected Files:** `claude-pack/commands/_my_design_review.md`, `claude-pack/commands/_my_ask_me.md`

#### Problem

The design review almost always produces a coded list of items marked "needs owner review" —
items the reviewer couldn't resolve on its own. The owner then has to invoke `/_my_ask_me` to
work through them, and even then the questions are painful to answer because they aren't stated
in end-product terms. The reviewer asks about plumbing decisions (backwards-compat shims,
allowlist strategies, gate flavors) dressed up as design dilemmas, when most of them either
dissolve on grounding or take five seconds once phrased as "here's what changes about the
artifact/model you actually ship."

Observed pattern from a real session: four "owner review" items, three dissolved the moment
the owner forced grounding (a backwards-compat question was an established pattern, an
allowlist question was already decided, a gates question was two flavors of something unwanted),
and the one real decision (capacity check timing) took five seconds.

The root cause: the reviewer formulates questions in the design's internal vocabulary instead
of translating them to what changes about the thing the user ships. If the reviewer can't
phrase it that way, it's the reviewer's homework, not the owner's question.

#### Strategy

Two changes, reinforcing each other:

1. **Design review: translate before escalating.** Before marking anything "needs owner review,"
   the reviewer must restate it as "here's what changes about the artifacts/model you actually
   ship." If it can't be restated that way, the reviewer resolves it — it's a design-internal
   decision, not an owner decision. Items that survive this filter go to the owner already
   grounded.

2. **`/_my_ask_me`: enforce the same grounding.** When `/_my_ask_me` receives items from a
   design review, it should refuse to present a question it can't phrase in end-product terms.
   The agent does the translation work, not the owner.

#### Acceptance Criteria

- [ ] `/_my_design_review` includes explicit guidance: restate every escalation as what changes
      about the shipped product before marking it for owner review
- [ ] Items that can't be restated in end-product terms are resolved by the reviewer, not
      escalated
- [ ] `/_my_ask_me` enforces the same grounding when processing review items — no
      plumbing-vocabulary questions reach the owner
- [ ] Test: re-run a design review that previously produced 3+ "owner review" items; count
      should drop and survivors should be answerable in one sentence

---

## P1 - High Priority

### [BL-001] Improve `/implement` command code scrutiny

**Priority:** P1
**Status:** Backlog
**Estimate:** M
**Category:** Command Improvement
**Affected File:** `.claude/commands/implement.md`

#### Problem
The `/implement` command is blindly following the plan without adequately scrutinizing or thinking through the code as it progresses. This leads to:
- Mechanical code generation without critical analysis
- Missing edge cases or issues that would be caught with deeper thought
- Lack of adaptation when implementation reveals plan flaws
- Not fully understanding the design rationale before coding

#### Proposed Solution
Add prompting to the `/implement` command that enforces understanding before action.

**Draft language to test:**
```
NOTE: I do not want you to blindly implement the code in the plan. make sure you thoroughly read the `design.md` and supporting documents to FULLY understand how things are supposed to work, and the rationale behind the design. Furthermore, you should read `spec.md` in full to ensure you understand the outcomes and expectations.

If you need to perform codebase searches to help your understanding up front, use `Task` tool with `subagent_type=Explore`.
```

#### Acceptance Criteria
- [ ] Agent reads and understands `design.md` before implementing
- [ ] Agent reads and understands `spec.md` for expected outcomes
- [ ] Agent uses Explore subagent when needing codebase context
- [ ] Agent demonstrates understanding of *why* not just *what*
- [ ] Implementation quality improves (fewer bugs, better edge case handling)

#### Notes
- Key insight: Force reading of design rationale, not just implementation steps
- Explore subagent can front-load understanding before coding begins
- May need additional prompts for mid-implementation reflection
- **Can be applied during EPIC-002.3 migration**

### [BL-002] Create git history subagent

**Priority:** P1
**Status:** Backlog
**Estimate:** M
**Category:** New Agent
**Affected Files:** `.claude/agents/git-history.md`, possibly `.claude/skills/git-*.md`

#### Problem
When exploring a codebase for relevant code, agents often need to investigate git history (blame, log, diff between commits) but this is verbose and context-heavy.

#### Proposed Solution
Create a dedicated `git-history` subagent with question-response interface:
```
Q: "When was function X last modified and why?"
A: {commit, author, date, message, diff_snippet}
```

### [BL-003] Create codebase-search subagent

**Priority:** P1
**Status:** Backlog
**Estimate:** M
**Category:** New Agent
**Affected Files:** `.claude/agents/codebase-search.md`

#### Problem
When exploring a codebase, agents return too much raw content and miss relevant files due to incomplete searching.

#### Proposed Solution
Create a `codebase-search` subagent that returns structured pointers, not raw code dumps.

### [BL-004] Update `/spec` and `/design` to enforce codebase discovery

**Priority:** P1
**Status:** Backlog
**Estimate:** S
**Category:** Command Improvement
**Depends On:** BL-003 (codebase-search subagent)

#### Problem
Specs and designs are created without adequate exploration of existing code.

#### Proposed Solution
Add prompting to enforce codebase discovery before finalizing specs/designs.
- **Can be applied during EPIC-002.1 and EPIC-002.2 migration**

---

### [BL-009] Secret scan before anything gets committed

**Priority:** P1
**Status:** Backlog
**Estimate:** S
**Category:** New Agent / Safety
**Affected Files:** `claude-pack/agents/secret-scan.md` (or `claude-pack/scripts/`), `CLAUDE.md`,
`claude-pack/commands/_my_pre_pr.md`

#### Problem
Agents write files into `.project/` constantly — research notes, synthesis docs, generated HTML, status
reports. Any of them can quote a line from a config or an env file while illustrating a point, and once that
lands in a commit the token is in git history. Nothing currently looks.

#### Proposed Solution
A secret-scan agent (or script it can drive) with three call sites:

1. **Automatic on new or modified files under `.project/`** — scan before they are committed.
2. **`CLAUDE.md` instruction** — run it before any commit.
3. **`/_my_pre_pr`** — run it over the diff going into the PR, not just `.project/`.

Tight patterns only: credential-shaped assignments, tokens, private-key material. The point is zero false
positives, because a noisy scan gets ignored.

#### Notes
- Raised 2026-08-20 while deciding checks for `/_my_mental_model`. That command's generated HTML is low risk
  on its own, so the value is the general case, not that one skill.

### [BL-010] Codex setup leaves removed managed skill directories installed

**Priority:** P1
**Status:** Backlog
**Estimate:** S
**Category:** Tooling / Setup
**Affected Files:** `scripts/setup-codex.sh`, `scripts/test_codex_orchestrator_pack.sh`

#### Problem

`setup-codex.sh` mirrors files inside every skill directory that still exists in `dist/codex/skills/`,
but it never visits a previously managed top-level skill directory after that skill disappears from
the distribution. Re-running setup therefore leaves the removed skill installed under
`~/.agents/skills/`.

Observed 2026-08-30: `dist/codex/skills/example-skill/` is absent, but
`~/.agents/skills/example-skill/SKILL.md` remains from an earlier managed install. A setup rerun
reported zero removals and left that directory in place.

#### Proposed Solution

After installing current skills, inspect top-level directories under `~/.agents/skills/`. Remove a
directory when it is absent from `dist/codex/skills/` and its `SKILL.md` identifies it as a managed
generated skill. Leave user-authored skill directories untouched.

#### Acceptance Criteria

- [ ] Re-running `setup-codex.sh` removes a managed top-level skill directory that is absent from
      `dist/codex/skills/`
- [ ] User-authored skill directories are left untouched
- [ ] `--dry-run` reports the removal without changing the installed directory
- [ ] `scripts/test_codex_orchestrator_pack.sh` installs a managed fixture skill, removes it from
      the fixture distribution, reruns setup, and asserts the installed directory is gone

### [BL-011] Per-project Codex install

**Priority:** P1
**Status:** Implemented (2026-10-18)
**Estimate:** M
**Category:** Tooling / Setup
**Affected Files:** `scripts/init-project.sh`, `scripts/uninstall-project.sh`, `scripts/setup-codex.sh`, `scripts/lib/codex-install.py` (shared install engine), `scripts/build-codex-pack.sh` (script paths), `scripts/test_init_project.sh`, `scripts/test_codex_orchestrator_pack.sh`, `scripts/test_codex_project_install.py`, `scripts/test_codex_native_discovery.py`, `README.md`

#### Problem

`init-project.sh --include-claude` copies the pack into a project's `.claude/`, but Codex has no equivalent. The only Codex install is `setup-codex.sh`, and it is global: skills go to `~/.agents/skills/`, roles to `~/.codex/agents/`, and the rules to `~/.codex/AGENTS.md`. [OWNER] The owner wants the Codex pack installable into a single project, the way the Claude pack already is.

Observed 2026-10-18 in `~/src/agentic-mbse`: the project has a copied `.claude/` (marker `.claude/.agentic-pack-vendored`) and no global Claude install. So the `_my_*` workflow works in Claude Code and is absent in Codex. Running `setup-codex.sh` would fix that only by applying the pack's `AGENTS.md` rules to every Codex session on the machine.

#### Proposed Solution

[AGENT] Add an `--include-codex` option to `init-project.sh`, usable alone or with `--include-claude`. It installs `dist/codex/` into the project's Codex discovery paths:

- Skills: `dist/codex/skills/<name>/` → `.agents/skills/<name>/`, where Codex discovers repo-level skills.
- Roles: `dist/codex/agents/*.toml` → `.codex/agents/`, discovered natively. Current Codex no longer needs role registrations in `.codex/config.toml`; native discovery was verified with CLI 0.163.0 in a trusted project. Existing project configuration is left untouched.
- Rules: the `dist/codex/AGENTS.md` content goes into the project's `AGENTS.md` as a managed block between begin/end markers, the same way `setup-codex.sh` manages `~/.codex/AGENTS.md`. Owner text outside the block is preserved.
- Scripts: `dist/codex/scripts/*` → a project path. The generated skills hardcode `$HOME/.codex/scripts/` (for example `dist/codex/skills/my-orchestrate/SKILL.md:82`, `dist/codex/skills/my-audit/SKILL.md:46`), so either the build emits a path that works in both install modes or the installer rewrites it.
- A marker such as `.codex/.agentic-pack-vendored`, so reruns upgrade in place and `uninstall-project.sh` removes only managed files.

Reuse `setup-codex.sh`'s ownership rules (managed-file detection, skipping user-authored skill directories, `--dry-run`, `--force`) instead of writing a second set. The implementation shares ownership, rendering, upgrades, and uninstall through `scripts/lib/codex-install.py`, called by both shell entry points. BL-010's removal fix should land in that shared code.

Precedent: agentic-mbse already does a per-project Codex install with these paths (`src/agentic_mbse/cli/installation.py`: skills at `.agents/skills/`, roles at `.codex/agents/` registered in `.codex/config.toml`, instructions in `AGENTS.md`).

#### Resolved Design Decisions

- Init warns when it detects the global pack, and the README presents global and project installs as alternatives. No global content is changed by project installation.
- Symlinked destinations and redirected parents are preserved with diagnostics. An unsafe inventory destination fails before initialization. `.codex/config.toml` is never edited. Malformed rules markers fail before installing assets.

#### Acceptance Criteria

- [x] `init-project.sh --include-codex` in a fresh project installs every `dist/codex/skills/*` directory under `.agents/skills/`, every role under `.codex/agents/` with native Codex discovery (no `.codex/config.toml` edits), and the rules block in `AGENTS.md`
- [x] Nothing is written under `~/.codex/` or `~/.agents/`
- [x] Generated skills that call pack scripts work in a project install with no global install present
- [x] A rerun after a pack update replaces managed files, removes managed skills that left the distribution, and leaves user-authored skills and owner text in `AGENTS.md` and `.codex/config.toml` untouched
- [x] `--dry-run` reports every change and writes nothing
- [x] `uninstall-project.sh` removes the managed Codex files and the `AGENTS.md` block, and keeps everything else
- [x] `scripts/test_init_project.sh` covers install, upgrade, and uninstall with `--include-codex`
- [x] README documents the option next to `--include-claude`


#### Implementation and Validation

- Generated distribution paths use explicit tokens rendered for the selected scope. Project skill references resolve relative to their installed skill directory, so moved checkouts remain usable without the source pack or global setup.
- The installed inventory tracks successful ownership; removed generated skills are also detected for pre-inventory global installs (BL-010). Skill directories remain complete managed bundles; owner-authored entry points and replaced helper scripts are preserved.
- `init-project.sh --force` keeps its template-update semantics and does not overwrite owner-authored Codex collisions. `--no-track --include-codex` is supported. Combined Claude/Codex installation is covered.
- Verification: initializer suite including ten isolated lifecycle tests, Codex pack regression suite, documentation checks, Claude global setup suite, and `git diff --check`. The optional native discovery smoke test captures tool definitions through a local mock endpoint; no real model is contacted and no agent is spawned.

---

### [BL-012] ADR density bar: an entry records a commitment the owner made

**Priority:** P1
**Status:** Open
**Estimate:** S
**Category:** Project pack / Registers
**Affected Files:** `project-pack/adr/README.md` (and its installed copies)

#### Problem

The density bar in `project-pack/adr/README.md` says: "An entry exists only if, without it, a future agent would plausibly **re-derive the wrong thing** or **relitigate the decision**." Agents read that as "write down what a later agent might get wrong", not "record what the owner decided". On 2026-10-24 in personal-os (which carries this README), one ADR was drafted, cut, filed, re-proposed with a restriction the owner never decided ("only through a lookup"), deleted and filed again. [OWNER] The owner corrected the framing twice: "an ADR documents DECISIONS which will impact future designs", and "A COMMITMENT TO FUTURE ARCHITECTURE DECISIONS. THAT IS THE WHOLE FUCKING POINT OF AN ADR. DECISION. RECORD."

#### Proposed Solution

Replace the bar with the wording personal-os adopted on 2026-10-25 (personal-os commit 98b3add, branch `item/2026-10-24-redo-the-useful-parts-of-the-rejected-2026-10-24`), with "Reid" as "the owner":

> An entry records an architecture decision the owner committed to, so it isn't argued again and later designs respect it.
>
> - Name the commitment in the first sentence.
> - Every "only", "never" and invariant in it is something the owner decided. Nothing broader.
> - Leave out how it is built and anything the code already shows.

Keep the examples and the rest of the README. Check the other register READMEs (`product/`, `execution/`) for the same "what a future agent would get wrong" framing.

## P2 - Medium Priority

### [BL-005] Document workflow types and command mappings

**Priority:** P2
**Status:** Backlog
**Estimate:** M
**Category:** Documentation

When to use full epic workflow vs quick edits, decision trees, BKMs.

### [BL-006] Workflow management helper scripts

**Priority:** P2
**Status:** Backlog
**Estimate:** M
**Category:** Tooling

Git worktree helpers, project artifact management scripts.

### [BL-007] Document "no replacement for design" principles

**Priority:** P2
**Status:** Backlog
**Estimate:** S
**Category:** Documentation

Core principles about AI amplifying vs replacing design thinking.

### [BL-008] Create `get_good_prompt` command/agent

**Priority:** P2
**Status:** Backlog
**Estimate:** M
**Category:** New Command/Agent

Compose prompts from proven BKM phrase book.

---

## P3 - Low Priority

*(empty)*

---

## Ideas / Future Considerations

### [EPIC-003] Skills as Continual Learning Mechanism

**Priority:** P2 (Experimental)
**Status:** Backlog
**Estimate:** L (iterative experimentation)
**Category:** Learning & Improvement
**Reference:** `artifacts/skills-as-continual-learning.txt`

#### Problem

Currently, insights gained during coding sessions are lost when the session ends. Each new session starts fresh without knowledge of:
- What approaches worked or failed previously
- Edge cases discovered during implementation
- Configuration patterns that proved successful
- Mistakes that should be avoided

As described in the reference video: "One of the problems with this is the agent never actually learns on its own."

#### Proposed Solution

Leverage Claude Code skills as a **persistent learning mechanism** where the model can read AND write to skill files, enabling:

1. **Learning Loops** - Query skill registry before tasks; update skills after sessions
2. **Failure Documentation** - Capture what went wrong so future sessions can avoid it
3. **Success Patterns** - Record working configurations and approaches
4. **Retrospectives** - End-of-session review that extracts and persists learnings

Key insight from Robert Nishihara (Anyscale CEO): "Knowledge stored outside the model's weights is interpretable, correctable, and data efficient."

#### Research Items

- [ ] **EPIC-003.1**: Study existing skills structure in `claude-pack/skills/`
- [ ] **EPIC-003.2**: Design a "learnable skill" template with sections for successes/failures
- [ ] **EPIC-003.3**: Create `/retrospective` command to trigger end-of-session learning capture
- [ ] **EPIC-003.4**: Test learning loop with a single pilot skill (e.g., debugging or code review)
- [ ] **EPIC-003.5**: Evaluate: Does accumulated learning actually improve outcomes?

#### Implementation Ideas

1. **Skill Structure Additions:**
   - `## Known Failures` - approaches that don't work, with context
   - `## Working Patterns` - proven configurations and approaches
   - `## Experiments Log` - timestamped learnings from sessions

2. **Triggers:**
   - `/retrospective` slash command for manual learning capture
   - Hook-based automatic capture at session end
   - PR-based updates for shared skill registries

3. **Progressive Disclosure:**
   - Skill descriptions stay in main context (token efficient)
   - Full skill content + learnings loaded only when invoked

#### Success Criteria

- [ ] At least one skill demonstrates measurable improvement over 5+ sessions
- [ ] Failure documentation prevents repeat mistakes
- [ ] Learning capture doesn't add significant overhead to workflow
- [ ] Learnings are interpretable and editable by humans

#### Risks

| Risk | Impact | Mitigation |
|------|--------|------------|
| Skill files grow too large | Med | Periodic summarization/pruning |
| Learnings become stale | Med | Timestamp entries, periodic review |
| Noise overwhelms signal | High | Structured templates, quality gates |

#### Notes

- Start small with one skill, validate before scaling
- ~~Consider integration with existing `/capture` and `/memorize` commands~~ — both commands are deleted by `KNOWLEDGE-HOMES` Item 1
- May inform future improvements to command prompts themselves
- **First slice is `KNOWLEDGE-HOMES`** (owner call, 2026-09-09). That epic ships the write half — a tracked, write-only register for execution facts — and this epic stays open for the loop itself. Whether the loop is worth building is decided by what agents actually write into that register, so treat its contents as this epic's entry evidence rather than starting from the design ideas below.

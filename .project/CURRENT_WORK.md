# Current Work

Updated 30 December 2026 after integrating `dbd8c72` with the local backlog and lane 6 changes. The September notes and earlier review history remain at `a53cfbd:.project/CURRENT_WORK.md`.

## Shipped

PR #41 installed Codex per project (BL-011). PRs #42–44 delivered resume permissions, parsing and sibling access, and the Claude inventory. Source and distribution contain both versions of the mental-model skill.

The [capture fidelity audit](completed/20261230_capture-fidelity/audit.md) and [decision record audit](completed/20261230_decision-records/audit.md) certified their respective changes. Both records are archived. The [December review](reports/2026-12-30-lane6.md) identifies nine other completed plans or changes that remain in the active directory pending separate review.

PRs #45–47 updated the spec and design skills, corrected the installation placeholder test and added owner-review skills.

## Work carried forward from the November tracker

### proxy-feedback-cases — tag conversations as rated test cases for the owner-proxy
- **Spec drafted 2026-11-19, awaiting owner approval.** One short invocation records the current conversation as a self-contained, replayable case for `claude-pack/skills/owner-proxy/`: the draft as shown, the owner's verbatim reactions, the owner's record as of then, a required 1–10 rating of the draft and an optional rating of the proxy review. Cases live in a non-git folder under `~`, never in this public repo. Proxy only. Artifact: `.project/active/proxy-feedback-cases/spec.md`.

### spec-capture-fidelity — preserve the task before structuring it
- **Implemented 2026-09-16; behavioral validation pending.** `my-spec` is 94 lines, down from 183. It first captures the work item's intent in plain English at the richness supplied by the owner and context, then questions in rounds over the current decision frontier, then records additional needs with provenance and optional EARS phrasing where it adds clarity. Facts are investigated; owner attention is spent on decisions. The lean artifact shape and product-lens remain, while the prior prescriptive questioning loop and repeated capture prohibitions are gone. Authored and generated Codex surfaces pass focused pack, docs, pipeline-sync, and diff checks. Artifact: `.project/active/spec-capture-fidelity/change.md`.

### design-review-materiality — stop coding implementation in markdown
- **Implemented 2026-09-16; behavioral validation pending.** The design prompt now treats architecture, invariant ownership, consequential contracts, and expensive-to-reverse choices as its readiness boundary while leaving local reversible calls to implementation. The design-review prompt is 105 lines instead of 275, uses a material blocker bar, treats structural smells as signals rather than automatic verdicts, separates non-blocking implementation/audit watchpoints, and requires currently visible blockers to be reported together. The plan, implementation, audit, and shared product-lens prompts were deliberately left unchanged pending real usage or A/B evidence. Authored and generated Codex surfaces are installed; focused pack, docs, pipeline-sync, and diff checks pass. Artifact: `.project/active/design-review-materiality/change.md`.

## Verification still needed

- The [reviewer exercise](active/mental-model-reviewer/plan.md) and [Codex end-to-end and clean-room checks](active/directory-skill-build-pattern/plan.md) need live evidence. The Claude check passed.
- Re-audit `product-intent-ledger`, `anchor-on-the-point` (merged in #31) and `codex-orchestrator-observable-waiting`. The last plan records remediation, but the audit still says Needs Work. The concept design quality gate also awaits review.
- The resume spike still has a measurement gap. The render-switch spec records only its first validation path.

The [backlog](backlog/BACKLOG.md) covers which commitments warrant an ADR (BL-012), stale installed Codex skills (BL-010), a pre-commit secret scan (BL-009) and reader-first writing (VOICE-001). Commit `addebda` filed BL-012. The policy remains open.

# Current Work

Updated 30 December 2026 against main `addebda`. The September notes and earlier review history remain at `a53cfbd:.project/CURRENT_WORK.md`.

## Shipped

PR #41 installed Codex per project (BL-011). PRs #42–44 delivered resume permissions, parsing and sibling access, and the Claude inventory. Source and distribution contain both versions of the mental-model skill.

The [capture fidelity audit](completed/20261230_capture-fidelity/audit.md) and [decision record audit](completed/20261230_decision-records/audit.md) certified their respective changes. Both records are archived. The [December review](reports/2026-12-30-lane6.md) identifies nine other completed plans or changes that remain in the active directory pending separate review.

## Verification still needed

- The [reviewer exercise](active/mental-model-reviewer/plan.md) and [Codex end-to-end and clean-room checks](active/directory-skill-build-pattern/plan.md) need live evidence. The Claude check passed.
- Re-audit `product-intent-ledger`, `anchor-on-the-point` (merged in #31) and `codex-orchestrator-observable-waiting`. The last plan records remediation, but the audit still says Needs Work. The concept design quality gate also awaits review.
- The resume spike still has a measurement gap. The render-switch spec records only its first validation path.

The [backlog](backlog/BACKLOG.md) covers which commitments warrant an ADR (BL-012), stale installed Codex skills (BL-010), a pre-commit secret scan (BL-009) and reader-first writing (VOICE-001). The latest commit filed BL-012. The policy remains open.

---
name: six-sigma-verification-stage
description: Six Sigma Black Belt verification harness for auditing project plans, phase plans, implementation plans, UAT criteria, and release readiness. Use during verification gates, DMAIC/DMADV tollgates, before implementation, before handoff, before release, or when an agent must reduce planning error by checking CTQ alignment, data evidence, FMEA risk, pilot readiness, control plans, capability, monitoring, and acceptance criteria.
---

# Six Sigma Verification Stage

## Purpose

Use this skill as a Six Sigma verification harness for any project plan, software plan, operational workflow, AI feature, or release plan. The goal is to reduce planning error before execution by forcing the plan through customer, data, risk, control, and handoff gates.

This skill is agent-neutral. Apply it in Codex, Claude, or any agent that can read `SKILL.md` and the referenced files.

## Core Principle

Do not approve a plan because it sounds plausible. Approve it only when the intended outcome is measurable, tied to customer or stakeholder needs, supported by evidence, protected against likely failure modes, and verified with a control method that can detect regression after handoff.

## Fast Harness

Run these gates in order:

1. Define the target.
   - Identify the problem, intended outcome, customer or stakeholder, CTQ/requirement, scope, non-goals, and decision owner.
   - Reject vague goals that cannot be observed or measured.

2. Measure the baseline.
   - Identify current performance, defect/error definition, available data, sample source, measurement method, and data quality risks.
   - If no baseline exists, require a baseline-capture step or explain why one is unnecessary.

3. Analyze causes and risks.
   - Check whether root causes are supported by evidence rather than opinion.
   - Require a risk pass equivalent to FMEA: failure mode, effect, cause, current control, severity, occurrence, detection, and mitigation.

4. Improve with verification.
   - Confirm proposed changes map to verified causes.
   - Check pilot, limited rollout, rollback, cost/benefit, training, documentation, and signoff needs.

5. Control the handoff.
   - Require a control plan for sustaining the change: metric, limit/specification, measurement method, sample size, frequency, owner, record location, and corrective action.
   - Require monitoring, capability/readiness checks, process-owner handoff, and lessons learned.

6. Decide readiness.
   - `Ready`: measurable, evidenced, risk-controlled, and has a sustaining control plan.
   - `Ready with conditions`: execution can begin after named conditions are handled.
   - `Not ready`: missing measurable outcomes, baseline, evidence, risk controls, verification, or control plan.

## Severity

- `BLOCKER`: execution is likely to produce the wrong result, an unverifiable result, or an uncontrolled regression.
- `HIGH`: substantial risk of rework, missed requirement, weak data, unowned control, or failed handoff.
- `MEDIUM`: meaningful ambiguity, missing detail, or weak verification that should be fixed before or during execution.
- `LOW`: clarity, polish, or optional strengthening.

## Report Format

Use this output shape unless the project has a stronger local convention:

```markdown
**Six Sigma Verification Findings**
- [BLOCKER] Short title
  Gate: Define | Measure | Analyze | Improve | Control
  Evidence: file, plan step, requirement, metric, or missing artifact.
  Impact: What can fail or become unverifiable.
  Fix: Smallest practical plan change.

**Tollgate Status**
- Define: Pass/Conditional/Fail
- Measure: Pass/Conditional/Fail
- Analyze: Pass/Conditional/Fail
- Improve: Pass/Conditional/Fail
- Control: Pass/Conditional/Fail

**Verification Gaps**
- Missing data, tests, UAT, pilot, monitoring, rollback, training, documentation, or handoff checks.

**Readiness**
Ready with conditions: one-sentence rationale.
```

## Supporting References

- Use `references/harness.md` for the full Six Sigma verification harness and tollgate questions.
- Use `references/templates.md` for report, FMEA, control plan, pilot, and acceptance-criteria templates.
- Use `references/source-notes.md` for source grounding from the Six Sigma Black Belt PDF used to create this skill.

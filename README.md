# Six-Sigma-Skill

Reusable agent skill for Six Sigma-style verification gates.

The included skill, `six-sigma-verification-stage`, helps Codex, Claude, and other `SKILL.md`-compatible agents audit plans before implementation or handoff. It turns Six Sigma Black Belt concepts into a practical verification harness: Define, Measure, Analyze, Improve, and Control gates with CTQ alignment, evidence checks, FMEA-style risk review, pilot readiness, control plans, and readiness verdicts.

## Install

### Codex

Copy the skill folder into your personal Codex skills directory:

```powershell
powershell -ExecutionPolicy Bypass -File ./install.ps1 -Target codex
```

### Claude

Copy the same skill folder into your personal Claude skills directory:

```powershell
powershell -ExecutionPolicy Bypass -File ./install.ps1 -Target claude
```

### Manual

Copy:

```text
skills/six-sigma-verification-stage
```

to one of these locations:

```text
~/.codex/skills/six-sigma-verification-stage
~/.claude/skills/six-sigma-verification-stage
<project>/.claude/skills/six-sigma-verification-stage
```

## Use

Invoke directly:

```text
$six-sigma-verification-stage
```

or in Claude Code:

```text
/six-sigma-verification-stage
```

Example prompt:

```text
Use $six-sigma-verification-stage to audit this phase plan before implementation.
```

## What It Checks

- Whether the plan defines the right customer/stakeholder outcome.
- Whether success is measurable and has a baseline.
- Whether root causes and risks are evidence-backed.
- Whether the improvement path includes pilot, rollback, training, documentation, and signoff when needed.
- Whether a control plan exists to sustain the improvement after handoff.

## Source

This skill was created from a local review of `SSO-Book-Complete-LSS-BB.pdf`, the June 2018 Six Sigma Black Belt eBook from The Council for Six Sigma Certification. The repository does not include the PDF; it paraphrases the method into an agent verification workflow.

## License

MIT. See `LICENSE`.

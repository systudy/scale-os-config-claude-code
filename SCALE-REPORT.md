# SCALE Generation Report

- Project: 全能型架构
- Agent: claude-code
- Support Level: full
- Stack: python

## Must Run
- `bash scripts/validate-config.sh`
- `bash scripts/tests/run.sh`
- `bash scripts/gates/all.sh --dry-run`
- `bash scripts/workflow/verify.sh default`

## Unsupported Or Degraded
- none

## Quality Governance
- Contract: `.scale/quality-contract.json`
- Skill Registry: `.scale/skills-registry.json`
- Template: `docs/workflow/templates/mini-prd.md`
- Template: `docs/workflow/templates/task-summary.md`
- Template: `docs/workflow/templates/vibe-prompts.md`
- Template: `docs/workflow/templates/resource-governance.md`
- Template: `docs/standards/ENGINEERING_RULES.md`
- Rule: Rules in agent docs are advisory unless backed by commands, gates, templates, or explicit evidence requirements.

## Honest Delivery
- Do not claim tests passed unless the command was actually run and exited 0.
- Dry-run does not prove quality gates passed.
- Skipped or missing tools must be listed as unverified items.
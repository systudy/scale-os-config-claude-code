#!/usr/bin/env bash
set -euo pipefail

# G2: Planning gate — verifies that a plan document exists with required sections

# Skip if no source code and no active task: nothing to plan yet
SRC_COUNT=$(find . -name '*.py' -o -name '*.ts' -o -name '*.tsx' -o -name '*.go' -o -name '*.java' -o -name '*.rs' 2>/dev/null | grep -v node_modules | grep -v '.agent/' | wc -l || true)
if [ "$SRC_COUNT" -eq 0 ] && [ ! -f ".scale/task-summary.md" ]; then
  echo "[SKIP] G2 Planning: no source code and no active task — nothing to plan"
  exit 0
fi

PLAN_FILE=".scale/plan.md"

if [ ! -f "$PLAN_FILE" ]; then
  echo "[FAIL] G2: Plan document missing at $PLAN_FILE"
  echo "  Create a plan.md with: Impact Analysis, Verification Strategy, Rollback Plan"
  exit 1
fi

# Check for key plan sections
missing_sections=()

if ! grep -qi 'impact\|影响' "$PLAN_FILE"; then
  missing_sections+=("Impact Analysis / 影响分析")
fi

if ! grep -qi 'verif\|验证\|test' "$PLAN_FILE"; then
  missing_sections+=("Verification Strategy / 验证策略")
fi

if [ ${#missing_sections[@]} -gt 0 ]; then
  echo "[FAIL] G2: Plan exists but missing required sections:"
  for section in "${missing_sections[@]}"; do
    echo "  - $section"
  done
  exit 1
fi

echo "[PASS] G2: Plan document verified with required sections"
exit 0

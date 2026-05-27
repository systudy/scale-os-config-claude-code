#!/usr/bin/env bash
set -euo pipefail

# G1: Exploration gate — verifies that exploration evidence exists

# Skip if no source code and no active task: nothing to explore yet
SRC_COUNT=$(find . -name '*.py' -o -name '*.ts' -o -name '*.tsx' -o -name '*.go' -o -name '*.java' -o -name '*.rs' 2>/dev/null | grep -v node_modules | grep -v '.agent/' | wc -l || true)
if [ "$SRC_COUNT" -eq 0 ] && [ ! -f ".scale/plan.md" ] && [ ! -f ".scale/task-summary.md" ]; then
  echo "[SKIP] G1 Exploration: no source code and no active task — nothing to explore"
  exit 0
fi

EVIDENCE_DIR=".scale/evidence"
EXPLORE_FILE=".scale/explore.md"

# Check for exploration evidence in standard locations
found_evidence=0

if [ -f "$EXPLORE_FILE" ]; then
  # Verify explore.md has meaningful content (not just a header)
  content=$(grep -v '^#' "$EXPLORE_FILE" | grep -v '^$' | wc -l)
  if [ "$content" -gt 3 ]; then
    echo "[PASS] G1: Exploration evidence found in $EXPLORE_FILE"
    found_evidence=1
  fi
fi

if [ -d "$EVIDENCE_DIR" ]; then
  file_count=$(find "$EVIDENCE_DIR" -type f -name '*.md' 2>/dev/null | wc -l)
  if [ "$file_count" -gt 0 ]; then
    echo "[PASS] G1: Exploration evidence found in $EVIDENCE_DIR ($file_count files)"
    found_evidence=1
  fi
fi

# Allow Agent to mark G1 verified explicitly
if [ -f ".scale/g1-verified" ]; then
  echo "[PASS] G1: Exploration manually verified"
  found_evidence=1
fi

if [ "$found_evidence" -eq 0 ]; then
  echo "[FAIL] G1: No exploration evidence found. Create .scale/explore.md or .scale/g1-verified"
  echo "  Expected: file reads, command outputs, or test evidence from code exploration"
  exit 1
fi

exit 0

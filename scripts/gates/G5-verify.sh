#!/usr/bin/env bash
set -euo pipefail

# Check if there are any test files
TEST_COUNT=$(find . -name 'test_*.py' -o -name '*_test.py' -o -name '*_test.go' -o -name '*.test.ts' -o -name '*.test.tsx' -o -name '*.test.js' -o -name '*.spec.ts' -o -name '*.spec.tsx' 2>/dev/null | grep -v node_modules | grep -v '.agent/' | wc -l || true)
if [ "$TEST_COUNT" -eq 0 ]; then
  echo "[SKIP] G5 Test verification: no test files found"
  exit 0
fi

source "scripts/lib/project-config.sh"
cmd="$(command_for_gate "test")"

if [ -z "$cmd" ] || [ "$cmd" = "N/A" ]; then
  echo "[SKIP] G5 Test verification: no configured command"
  exit 0
fi

# Skip echo placeholder commands (e.g. 'echo "[TYPECHECK] 不适用"')
if [[ "$cmd" == echo*"["*"]"* ]]; then
  echo "[SKIP] G5 Test verification: placeholder command (not applicable for this stack)"
  exit 0
fi

echo "[RUN] G5 Test verification: $cmd"
bash -lc "$cmd"

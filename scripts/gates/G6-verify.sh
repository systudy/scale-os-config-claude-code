#!/usr/bin/env bash
set -euo pipefail

# Check if there are any source files to typecheck
SRC_COUNT=$(find . -name '*.py' -o -name '*.ts' -o -name '*.tsx' 2>/dev/null | grep -v node_modules | grep -v '.agent/' | wc -l || true)
if [ "$SRC_COUNT" -eq 0 ]; then
  echo "[SKIP] G6 Type verification: no type-checkable source files found"
  exit 0
fi

source "scripts/lib/project-config.sh"
cmd="$(command_for_gate "typecheck")"

if [ -z "$cmd" ] || [ "$cmd" = "N/A" ]; then
  echo "[SKIP] G6 Type verification: no configured command"
  exit 0
fi

# Skip echo placeholder commands (e.g. 'echo "[TYPECHECK] 不适用"')
if [[ "$cmd" == echo*"["*"]"* ]]; then
  echo "[SKIP] G6 Type verification: placeholder command (not applicable for this stack)"
  exit 0
fi

echo "[RUN] G6 Type verification: $cmd"
bash -lc "$cmd"

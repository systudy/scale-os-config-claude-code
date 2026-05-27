#!/usr/bin/env bash
set -euo pipefail

# Check if there's actually code to build
HAS_CODE=0
for pattern in "setup.py" "pyproject.toml" "Cargo.toml" "go.mod" "package.json" "pom.xml" "*.csproj"; do
  if compgen -G "$pattern" > /dev/null 2>&1; then HAS_CODE=1; break; fi
done
if [ "$HAS_CODE" -eq 0 ]; then
  echo "[SKIP] G0 Build verification: no buildable source (no setup.py/pyproject.toml/Cargo.toml/package.json etc.)"
  exit 0
fi

source "scripts/lib/project-config.sh"
cmd="$(command_for_gate "build")"

if [ -z "$cmd" ] || [ "$cmd" = "N/A" ]; then
  echo "[SKIP] G0 Build verification: no configured command"
  exit 0
fi

# Skip echo placeholder commands (e.g. 'echo "[TYPECHECK] 不适用"')
if [[ "$cmd" == echo*"["*"]"* ]]; then
  echo "[SKIP] G0 Build verification: placeholder command (not applicable for this stack)"
  exit 0
fi

echo "[RUN] G0 Build verification: $cmd"
bash -lc "$cmd"

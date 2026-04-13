#!/bin/bash
# validate-repo.sh - Validate OpenHAB config repository structure
# Usage: ./validate-repo.sh <repo-path>

set -e

REPO_PATH="${1:?Repository path required}"

echo "[*] Validating OpenHAB repository: $REPO_PATH"

# Check required directories
REQUIRED_DIRS=("conf/items" "conf/rules" "conf/things" "scripts")
for dir in "${REQUIRED_DIRS[@]}"; do
  if [ ! -d "$REPO_PATH/$dir" ]; then
    echo "[WARN] Missing directory: $dir"
  else
    echo "[OK] Found: $dir"
  fi
done

# Removed legacy check for local repo deploy.sh

if [ -f "$SKILL_DIR/references/rules-standards.md" ]; then
  echo "[OK] rules-standards.md found"
else
  echo "[WARN] rules-standards.md not found in skill references"
fi

# Check for .git
if [ -d "$REPO_PATH/.git" ]; then
  echo "[OK] Git repository initialized"
else
  echo "[ERROR] Not a git repository"
  exit 1
fi

echo "[OK] Repository validation complete"

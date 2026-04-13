#!/bin/bash
# deploy-wrapper.sh - Execute deploy.sh on remote OpenHAB server
# Usage: ./deploy-wrapper.sh <ssh-config-host> <repo-path> [commit-message]

set -e

SSH_HOST="${1:?SSH host required (e.g., openhab)}"
REPO_PATH="${2:?Repository path required (e.g., /home/openclaw/workspace/openhab-conf)}"
COMMIT_MSG="${3:-Update OpenHAB configuration}"

echo "[*] Deploying to $SSH_HOST:$REPO_PATH"
echo "[*] Commit message: $COMMIT_MSG"

# Execute deploy script on remote server
ssh -F ~/.ssh/config "$SSH_HOST" bash -c "
  set -e
  cd '$REPO_PATH' || exit 1
  
  # Verify deploy.sh exists
  if [ ! -f ./scripts/deploy.sh ]; then
    echo '[ERROR] deploy.sh not found at $REPO_PATH/scripts/deploy.sh'
    exit 1
  fi
  
  # Run deployment
  ./scripts/deploy.sh '$COMMIT_MSG'
  echo '[OK] Deployment completed'
" || {
  echo "[ERROR] Remote deployment failed"
  exit 1
}

echo "[OK] Deploy wrapper completed successfully"

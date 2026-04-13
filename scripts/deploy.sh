#!/bin/bash
# deploy.sh - Commit, push, and refresh OpenHAB config remotely
# Usage: ./deploy.sh "Commit message"

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
source "$SCRIPT_DIR/load-config.sh" > /dev/null

COMMIT_MSG="${1:-Update OpenHAB configuration}"

echo "🏠 Deploying OpenHAB config..."

if [ -z "$REPO_PATH" ] || [ ! -d "$REPO_PATH" ]; then
    echo "[ERROR] REPO_PATH is missing or invalid: $REPO_PATH"
    exit 1
fi

cd "$REPO_PATH"

echo "📝 Committing changes..."
git add -A
git commit -m "$COMMIT_MSG" || echo "No changes to commit locally"

echo "🚀 Pushing to remote repository..."
git push origin main || git push origin master

echo "⚡ Refreshing OpenHAB configuration via SSH ($SSH_HOST)..."

# Build SSH command
SSH_CMD="ssh -F ~/.ssh/config"
if [ -n "$SSH_KEY" ] && [ "$SSH_KEY" != "null" ]; then
    KEY_EXPANDED="${SSH_KEY/#\~/$HOME}"
    SSH_CMD="ssh -i $KEY_EXPANDED -F ~/.ssh/config"
fi

if [ -n "$SSH_USER" ] && [ "$SSH_USER" != "null" ]; then
    SSH_TARGET="$SSH_USER@$SSH_HOST"
else
    SSH_TARGET="$SSH_HOST"
fi

if [ -n "$DEPLOY_SCRIPT" ] && [ "$DEPLOY_SCRIPT" != "null" ]; then
    $SSH_CMD "$SSH_TARGET" "sudo $DEPLOY_SCRIPT"
else
    echo "[WARN] No deployment script configured, skipping remote execution."
fi

if [ -n "$LOG_PATH" ] && [ "$LOG_PATH" != "null" ]; then
    echo "👀 Watching logs for 10 seconds to verify deployment..."
    timeout 10 $SSH_CMD "$SSH_TARGET" "tail -f $LOG_PATH" || true
fi

echo "✅ Deployment complete"

#!/bin/bash
# load-config.sh - Load OpenHAB config from openhab-config.json
# Usage: source ./scripts/load-config.sh

CONFIG_FILE="${CONFIG_FILE:-openhab-config.json}"

# Try multiple paths to find the config file
if [ ! -f "$CONFIG_FILE" ]; then
  if [ -f "../openhab-config.json" ]; then
    CONFIG_FILE="../openhab-config.json"
  elif [ -f "../../openhab-config.json" ]; then
    CONFIG_FILE="../../openhab-config.json"
  elif [ -f "$HOME/.openclaw/workspace/agents/homie/openhab-config.json" ]; then
    CONFIG_FILE="$HOME/.openclaw/workspace/agents/homie/openhab-config.json"
  fi
fi

if [ ! -f "$CONFIG_FILE" ]; then
  echo "[ERROR] openhab-config.json not found. Please copy from template."
  exit 1
fi

if ! command -v jq &> /dev/null; then
  echo "[ERROR] jq is required but not installed."
  exit 1
fi

export REPO_URL=$(jq -r '.repo.url // empty' "$CONFIG_FILE")
export REPO_PATH=$(jq -r '.repo.localPath // empty' "$CONFIG_FILE")

export SSH_HOST=$(jq -r '.ssh.host // empty' "$CONFIG_FILE")
export SSH_USER=$(jq -r '.ssh.user // empty' "$CONFIG_FILE")
export SSH_KEY=$(jq -r '.ssh.keyPath // empty' "$CONFIG_FILE")
export SERVER_PATH=$(jq -r '.ssh.serverPath // empty' "$CONFIG_FILE")

export DEPLOY_SCRIPT=$(jq -r '.deployment.script // empty' "$CONFIG_FILE")
export LOG_PATH=$(jq -r '.deployment.logPath // empty' "$CONFIG_FILE")

export OPENHAB_URL=$(jq -r '.openhab.url // empty' "$CONFIG_FILE")
export OPENHAB_TOKEN=$(jq -r '.openhab.token // empty' "$CONFIG_FILE")

echo "[OK] Loaded config from $CONFIG_FILE"

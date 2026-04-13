#!/bin/bash
# refresh-openhab-config.sh
# Usage: sh /home/openhab-agent/refresh-openhab-config.sh
# updates config from remote git repo


set -e

export GIT_SSH_COMMAND="ssh -i /home/openhab-agent/.ssh/openhab-agent"

cd /etc/openhab
git pull origin main
echo "Config refreshed successfully at $(date)"

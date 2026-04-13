# Setup Guide - OpenHAB Config Manager Skill

## One-Time Configuration

Before using this skill, create `openhab-config.json` in your workspace root by copying and editing the template:

```bash
cp openhab-config.json.template openhab-config.json
```

Then edit `openhab-config.json` with your environment-specific details.

You must also check out the official OpenHAB reference documentation to your workspace for the agent to reference:
```bash
git clone https://github.com/openhab/openhab-docs.git
git clone https://github.com/openhab/openhab-js.git
```

## Configuration Fields

### Repository Configuration

- **repo.url**: Your private GitHub/GitLab repo URL
  - Example: `https://github.com/yourusername/openhab-conf.git`
- **repo.localPath**: Where the skill will clone the repo
  - Example: `/home/user/.openclaw/workspace/agents/homie/openhab-conf`

### SSH Configuration

- **ssh.host**: SSH alias from `~/.ssh/config` (see `references/ssh-setup.md`)
  - Example: `openhab`
- **ssh.user**: SSH user on OpenHAB server
  - Example: `openhab-agent`
- **ssh.keyPath**: Path to SSH private key
  - Example: `~/.ssh/openhab-agent`
- **ssh.serverPath**: Where OpenHAB configs live on the server
  - Example: `/home/openhab-agent/openhab-conf`

### Deployment Script

- **deployment.script**: Full path to deployment script on OpenHAB server
  - Example: `/home/openhab-agent/refresh-openhab-config.sh`
- **deployment.logPath**: OpenHAB log file location (for verification)
  - Example: `/var/log/openhab/openhab.log`

### OpenHAB REST API

- **openhab.url**: REST API endpoint
  - Example: `http://10.10.99.10:8080`
- **openhab.token**: Optional API token (if authentication required)
  - Example: `oh.openclaw.YOUR_TOKEN_HERE`

## Verification

After creating `openhab-config.json`, verify setup:

```bash
# Test SSH connection
ssh openhab "echo 'SSH OK'"

# Test REST API
openhab-rest-cli --url http://your-openhab:8080 items list

# Test repo access
git clone --depth 1 https://github.com/yourusername/openhab-conf.git test-repo
rm -rf test-repo
```

## Security Notes

- Keep `openhab-config.json` out of version control (add to `.gitignore`)
- API tokens should never be committed to Git
- SSH key permissions: `chmod 600 ~/.ssh/openhab-agent`
- Rotate tokens regularly

## After Setup

The skill will:
1. Read `openhab-config.json` automatically
2. Deploy via SSH using your config
3. Verify with OpenHAB REST API
4. Handle all environment-specific details transparently

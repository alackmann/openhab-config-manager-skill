# OpenHAB Config Manager Workflow

## Setup (One-Time)

1. **Provide Configuration:**
   - Private OpenHAB config repo URL (GitHub, GitLab, etc.)
   - SSH host alias (from `~/.ssh/config`)
   - OpenHAB server path (e.g., `/home/openhab/openhab-conf`)
   - OpenHAB REST API base URL (e.g., `http://localhost:8080`)

2. **Skill Initialization:**
   - Clones repo locally
   - Validates directory structure (items, rules, things, scripts)
   - Caches `rules-standards.md` for editing guidance
   - Tests SSH connectivity and deploy.sh availability

## Edit → Deploy → Verify Cycle

### Step 1: Edit Config Files

Edit files in the cloned repo following `./references/rules-standards.md` in the skill folder:

- **Items** (`conf/items/*.items`) - Define sensors, switches, lights
- **Rules** (`conf/rules/*.rules`) - Automation logic in OpenHAB DSL or JavaScript
- **Things** (`conf/things/*.things`) - Device bindings and channels

Example: Add a new rule:

```javascript
// conf/rules/kitchen_automation.js
rules.JSRule({
  name: "Kitchen motion sensor lights",
  triggers: [triggers.ItemStateChangeTrigger("Kitchen_Motion", "ON")],
  execute: (context) => {
    items.getItem("Kitchen_Light").sendCommand("ON");
  }
});
```

### Step 2: Deploy

Run deployment script (executes on OpenHAB server via SSH):

```bash
./scripts/deploy.sh "Add kitchen motion automation"
```

**What happens:**
1. Git commits changes locally
2. Pushes to origin (GitHub, GitLab, etc.)
3. SSH into OpenHAB server
4. Runs server-side `deploy.sh` (pulls latest, reloads configs)
5. Returns deployment status

### Step 3: Verify

Query OpenHAB state via REST API (using `openhab-rest-cli`) to confirm changes took effect:

```bash
# Check item state
openhab-rest-cli --url http://localhost:8080 items state Kitchen_Light

# List all items
openhab-rest-cli --url http://localhost:8080 items list

# Check rule status
openhab-rest-cli --url http://localhost:8080 rules list

# Run a rule manually
openhab-rest-cli --url http://localhost:8080 rules run kitchen_automation
```

Use the OpenHAB REST API reference (see `references/openhab-rest-api.md`) for all available commands.

## Git Workflow

- All changes are committed with descriptive messages
- Commits are pushed to the remote repo
- Server-side deploy script pulls latest changes
- No direct manual commits needed

## Error Handling

- **SSH connection fails**: Check SSH config, key permissions, server availability
- **deploy.sh not found**: Repo structure may be invalid; run validation
- **Config syntax errors**: Check OpenHAB logs on server: `ssh host tail -f /var/log/openhab/openhab.log`
- **Items/rules not reloading**: Verify `deploy.sh` includes reload commands for the affected bundle

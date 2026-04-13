# OpenHAB Config Manager Skill

A Claude Code skill for managing [OpenHAB](https://www.openhab.org/) home automation configurations through a structured git workflow: edit local configs, deploy to a remote OpenHAB server via SSH, and verify changes via the REST API.

## What It Does

- Clones and manages a private OpenHAB config repository (items, rules, things, sitemaps)
- Deploys changes over SSH and triggers a remote config refresh
- Tails OpenHAB logs to confirm the refresh succeeded
- Queries live item and rule state via [`openhab-rest-cli`](https://www.npmjs.com/package/openhab-rest-cli)
- Reusable across multiple homeowners/teams — each user supplies their own repo and server details

## Requirements

- Claude Code (or another agent harness that loads `SKILL.md`)
- Node.js (for `openhab-rest-cli`, installed automatically by the skill metadata)
- SSH access to the OpenHAB server with a key configured in `~/.ssh/config`
- A private git repo containing your OpenHAB `conf/` tree

## Setup

1. Install the skill into your Claude Code skills directory.
2. Copy the config template:
   ```bash
   cp openhab-config.json.template openhab-config.json
   ```
3. Edit `openhab-config.json` with your repo URL, SSH host, server paths, and OpenHAB REST endpoint/token.
4. See [references/setup-guide.md](references/setup-guide.md) for full details.

## Workflow

The skill follows an **Edit → Approve → Deploy → Verify** loop:

1. Edit files under `conf/items`, `conf/rules`, `conf/automation/js`, `conf/things`, `conf/sitemaps`
2. Present a diff and wait for explicit user approval
3. Commit locally and run [scripts/deploy.sh](scripts/deploy.sh) to push and refresh the remote
4. Parse the tailed logs and optionally query the REST API to confirm state

See [SKILL.md](SKILL.md) and [references/workflow.md](references/workflow.md) for the complete flow.

## Repository Layout

- [SKILL.md](SKILL.md) — Skill manifest and workflow instructions loaded by the agent
- [openhab-config.json.template](openhab-config.json.template) — Per-user configuration template
- [scripts/](scripts/) — Deployment, config loading, repo validation, and remote refresh scripts
- [references/](references/) — Setup guide, rules standards, REST API cheat sheet, SSH setup, workflow

## License

MIT — see [LICENSE](LICENSE).

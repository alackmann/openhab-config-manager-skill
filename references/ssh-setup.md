# OpenHAB SSH Setup (Generic Template)

For users sharing this skill: customize the following values in your `~/.ssh/config` or provide them directly.

## SSH Configuration Template

Create or update your `~/.ssh/config`:

```
Host openhab
    HostName <your-openhab-server-ip-or-domain>
    User <your-ssh-user>
    Port 22
    IdentityFile ~/.ssh/<your-key-name>
    StrictHostKeyChecking no
```

Example:
```
Host openhab
    HostName 192.168.1.1
    User openhab-agent
    Port 22
    IdentityFile ~/.ssh/openhab-agent
```

## SSH Key Setup

Generate SSH key if not present:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/openhab-agent -C "openhab-deploy"
```

Copy public key to OpenHAB server:

```bash
ssh-copy-id -i ~/.ssh/openhab-agent.pub -p 22 openhab-agent@<server-ip>
```

## Common Remote Commands

Once SSH is configured, run commands via the `openhab` alias:

### Deploy Config Changes
```bash
ssh openhab "sudo /path/to/deploy-script.sh"
```

### Check OpenHAB Status
```bash
ssh openhab "sudo systemctl status openhab"
```

### Restart OpenHAB
```bash
ssh openhab "sudo systemctl restart openhab"
```

### View Logs
```bash
ssh openhab "sudo tail -f /var/log/openhab/openhab.log"
```

### Check Config Syntax
```bash
ssh openhab "grep -i error /var/log/openhab/openhab.log | tail -20"
```

## Passwordless Sudo (Optional but Recommended)

On OpenHAB server, allow sudo without password for deploy scripts:

```bash
sudo visudo
# Add: openhab-agent ALL=(ALL) NOPASSWD: /path/to/deploy-script.sh
```

## Troubleshooting

- **"Permission denied (publickey)"**: Verify SSH key is on server (`~/.ssh/authorized_keys`)
- **"Connection refused"**: Check SSH service running (`systemctl status ssh` on server)
- **"Sudo: no password"**: Configure passwordless sudo as above, or provide password via SSH

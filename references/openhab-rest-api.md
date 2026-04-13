# OpenHAB REST API via openhab-rest-cli

Use the `openhab-rest-cli` npm package for simplified querying and control.

## Installation

```bash
npm install -g openhab-rest-cli
```

## Configuration

Set server URL and optionally an API token:

```bash
# Via command-line options
openhab-rest-cli --url http://localhost:8080 items list

# Via config file (~/.openhab-cli.json)
{
  "url": "http://localhost:8080",
  "token": "your-optional-api-token"
}
```

## Items

### List all items
```bash
openhab-rest-cli --url http://localhost:8080 items list
openhab-rest-cli --url http://localhost:8080 items list --json
```

### Get item state
```bash
openhab-rest-cli --url http://localhost:8080 items state Kitchen_Light
```

### Get full item details
```bash
openhab-rest-cli --url http://localhost:8080 items get Kitchen_Light
```

### Send command to item
```bash
openhab-rest-cli --url http://localhost:8080 items command Kitchen_Light ON
```

### Update item state (without triggering rules)
```bash
openhab-rest-cli --url http://localhost:8080 items update Kitchen_Light ON
```

## Rules

### List all rules
```bash
openhab-rest-cli --url http://localhost:8080 rules list
```

### Get rule details
```bash
openhab-rest-cli --url http://localhost:8080 rules get kitchen_automation
```

### Run a rule
```bash
openhab-rest-cli --url http://localhost:8080 rules run kitchen_automation
```

## Fallback: curl Commands

If `openhab-rest-cli` is unavailable, use curl directly:

### List items (curl)
```bash
curl http://localhost:8080/rest/items
```

### Get item state (curl)
```bash
curl http://localhost:8080/rest/items/{itemName}
```

### Send command (curl)
```bash
curl -X POST -H "Content-Type: text/plain" \
  -d "ON" \
  http://localhost:8080/rest/items/{itemName}/command
```

### List rules (curl)
```bash
curl http://localhost:8080/rest/rules
```

### Run rule (curl)
```bash
curl -X POST http://localhost:8080/rest/rules/{ruleUID}/runtrigger
```

## Debugging

### Check OpenHAB version
```bash
curl http://localhost:8080/rest/
```

### Check server connectivity
```bash
openhab-rest-cli --url http://localhost:8080 items list
```

If connection fails, verify:
- Server URL is correct (including port)
- OpenHAB is running
- Network/firewall allows access
- API token is valid (if required)

### SSH remote queries
Query OpenHAB on a remote server via SSH:

```bash
ssh openhab-host "openhab-rest-cli --url http://localhost:8080 items list"
```

### Server logs
```bash
ssh openhab-host "tail -f /var/log/openhab/openhab.log | grep -i error"
```

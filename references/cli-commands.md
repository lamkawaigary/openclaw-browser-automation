# CLI Commands Reference

Complete list of OpenClaw browser automation commands.

## Status & Discovery

```bash
# Check if browser is running and available
openclaw browser status

# Output example:
# openclaw: running (1 tabs) [default]
#   port: 18800, color: #FF4500
# user: stopped [existing-session]
#   transport: chrome-mcp, color: #00AA00

# List all available profiles
openclaw browser profiles

# List all open tabs
openclaw browser tabs

# Check plugin readiness
openclaw browser doctor
```

## Navigation

```bash
# Navigate current tab
openclaw browser navigate "https://example.com"

# Navigate specific tab (by tabId)
openclaw browser navigate t18 "https://example.com"

# Open new tab with label
openclaw browser open "https://example.com" --label=work

# Close tab
openclaw browser close t3
```

## Page Interaction

```bash
# Get page snapshot (default tab)
openclaw browser snapshot

# Get snapshot with URLs for links
openclaw browser snapshot --urls=true

# Get snapshot for specific tab
openclaw browser snapshot t18

# Click element
openclaw browser click e5

# Type text
openclaw browser type e10 "hello world"

# Press key
openclaw browser press Enter

# Fill form with JSON
openclaw browser fill --fields '[{"ref":"e5","value":"Ada"}]'

# Wait for text
openclaw browser wait --text "Success"

# Wait for specific duration (ms)
openclaw browser wait --duration 2000
```

## Debugging

```bash
# Recent console logs
openclaw browser console

# Page errors
openclaw browser errors

# All cookies
openclaw browser cookies

# Cookies for domain
openclaw browser cookies --domain=example.com

# Arm dialog handler (next alert/confirm/prompt)
openclaw browser dialog --accept
openclaw browser dialog --dismiss

# Arm file upload
openclaw browser upload
```

## Session Management

```bash
# Start browser with specific profile
openclaw browser start --profile=user

# Stop browser
openclaw browser stop

# Start default profile
openclaw browser start
```

## Tab Selection (CLI)

```bash
# Select tab by number (CLI helper only, not for browser tool)
openclaw browser tab select 2

# Use with navigate
openclaw browser tab select 2 && openclaw browser navigate "https://url.com"
```

## Error Recovery

```bash
# Get current URL
openclaw browser url

# Navigate to about:blank to reset
openclaw browser navigate about:blank

# Restart browser
openclaw browser stop && sleep 1 && openclaw browser start
```

## Common Workflows

### Navigate and wait for content
```bash
openclaw browser navigate "https://example.com"
sleep 2
openclaw browser snapshot
```

### Click link by text
```bash
openclaw browser snapshot | grep "Continue"
openclaw browser click e12
```

### Fill login form
```bash
openclaw browser type e5 "user@example.com"
openclaw browser type e8 "password"
openclaw browser click e10  # submit button
```
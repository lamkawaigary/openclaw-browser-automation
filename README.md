# OpenCabs Browser Automation

Documentation for the OpenClaw browser automation skill used in testing OpenCabs passenger features.

## Overview

This skill package provides browser automation capabilities via OpenClaw CLI, enabling AI agents to control Chrome/Chromium for web testing, form submission, login flows, and UI verification.

## Quick Start

```bash
# Check browser status
openclaw browser status

# Navigate and test
openclaw browser navigate "https://opencabs.web.app"
sleep 2
openclaw browser snapshot
```

## Project Structure

```
opencabs-browser-automation/
├── SKILL.md                    # Main skill file (triggers browser automation tasks)
├── scripts/
│   └── test-opencabs.sh        # Bash test script for OpenCabs flows
└── references/
    ├── cli-commands.md         # Complete CLI command reference
    └── usage-patterns.md      # Common patterns (forms, login, tabs, recovery)
```

## For AI Agents

When asked to perform browser automation tasks, read `SKILL.md` first. It contains the complete operating loop and core commands. For detailed patterns (login, multi-step forms, error recovery), consult the reference files.

## For Developers

To test OpenCabs manually using CLI:

```bash
# 1. Start browser
openclaw browser start

# 2. Navigate to app
openclaw browser navigate "https://opencabs.web.app"

# 3. Run tests with the script
bash scripts/test-opencabs.sh

# 4. Check console for errors
openclaw browser console
```

## Key Concepts

### Ref System
Elements in page snapshot have `ref` attributes (e.g., `ref=e5`). Use these to target clicks and form inputs.

### Operating Loop
```
navigate → snapshot → click/type → wait → snapshot → repeat
```

### Tab Management
List tabs before opening new ones. Reuse existing tabs by label. Close duplicates.

### Stale Refs
Refs reset after page changes. Always snapshot before clicking after navigation or state changes.

## Skills Available

- `browser-automation` - Main skill for browser control
- `openclaw-browser-automation` - This expanded package with full documentation
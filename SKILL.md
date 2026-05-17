---
name: openclaw-browser-automation
description: Control Chrome/Chromium browser via OpenClaw CLI for web automation, testing, and scraping. Use when you need to navigate pages, fill forms, click elements, capture snapshots, manage tabs, handle dialogs, or debug JavaScript. Commands: browser status/profiles/tabs/doctor, browser navigate/snapshot/click/type/fill/press/wait, browser evaluate/console/errors/cookies, browser open/close. Triggers: any browser automation task, web UI testing, form submission flows, login testing, multi-tab management, capturing page state.
---

# OpenClaw Browser Automation

Control Chrome/Chromium via OpenClaw CLI for web automation. This skill covers the complete operating loop, CLI commands, ref handling, tab management, and recovery patterns.

## Quick Start

```bash
# Check browser status
openclaw browser status

# Navigate to URL
openclaw browser navigate "https://example.com"

# Get page snapshot (read before clicking)
openclaw browser snapshot

# Click element by ref
openclaw browser click e5

# Type into textbox
openclaw browser type e10 "hello world"

# Submit form (press Enter)
openclaw browser press Enter
```

## Operating Loop

**Every interaction follows this sequence:**

1. **Navigate** to target URL
2. **Snapshot** to see current page state
3. **Act** (click/type/fill) using refs from snapshot
4. **Wait** for navigation or state change
5. **Snapshot** again to verify result

```
navigate → snapshot → click/type → wait → snapshot → repeat
```

**Never click without a fresh snapshot first.** Refs become stale after page changes.

## Core Commands

### Navigation

```bash
openclaw browser navigate "https://url.com"
openclaw browser navigate t18 "https://url.com"  # specific tab
```

### Reading Page State

```bash
openclaw browser snapshot              # default tab
openclaw browser snapshot t18           # specific tab
openclaw browser snapshot --target-id=t18  # alternative syntax
```

Output example:
```
- generic [ref=e1]:
  - button [ref=e2] [cursor=pointer]:
  - link "Next" [ref=e3] [cursor=pointer]:
    - generic [ref=e4]: Next
```

### Acting on Elements

```bash
openclaw browser click e5              # click element ref e5
openclaw browser type e10 "text"       # type into textbox
openclaw browser press Enter           # press key on focused element
openclaw browser fill --fields '[{"ref":"e5","value":"Ada"}]'
openclaw browser wait --text "Success"  # wait for text to appear
```

### Tabs

```bash
openclaw browser tabs                  # list all tabs
openclaw browser open "https://url.com" --label=work  # open new tab with label
openclaw browser close t3             # close tab by id
```

### Debugging

```bash
openclaw browser console              # recent console logs
openclaw browser errors               # page errors
openclaw browser cookies              # all cookies
openclaw browser cookies --domain=example.com  # filter by domain
openclaw browser doctor               # check plugin readiness
```

## Ref System

Every element in a snapshot has a `ref` attribute (e.g., `ref=e5`). Use these refs to target elements.

**Rules:**
- Refs are stable within one snapshot view
- After navigation, modal, or page change → snapshot again (refs reset)
- Use refs from the most recent snapshot only
- Numeric tab positions (e.g., "2") are CLI-only helpers, not for browser tool

**Finding refs:**
```bash
# Get full snapshot, then grep for text
openclaw browser snapshot | grep "登出"

# Snapshot with URLs for link-heavy pages
openclaw browser snapshot --urls=true
```

## Tab Management

**Always list tabs before creating new ones** to avoid duplicates:

```bash
openclaw browser tabs
```

If suitable tab exists, reuse it by label or tabId:
```bash
openclaw browser snapshot task  # by label
openclaw browser snapshot t5    # by tabId
```

If no suitable tab:
```bash
openclaw browser open "https://url.com" --label=task
```

To close duplicates:
```bash
openclaw browser close t3
```

## Stale Ref Recovery

When a ref fails:

1. **Snapshot again** on same targetId to get current refs
2. **Find current visible control** matching your intent
3. **Retry once** with new ref
4. **Report blocker** if UI moved to unexpected state

```
Error: Element "e5" not found or not visible
→ Snapshot again → find new ref → retry once → report if stuck
```

## Profiles

```bash
openclaw browser profiles             # show available profiles
openclaw browser start --profile=user  # start user session (existing cookies)
openclaw browser stop                # stop browser
```

- `openclaw` (default): Isolated automation profile
- `user`: Existing browser session with real cookies/logins

## Complete Command Reference

See [references/cli-commands.md](references/cli-commands.md) for full command list with examples.

## Advanced Patterns

See [references/usage-patterns.md](references/usage-patterns.md) for:
- Multi-step form flows
- Login automation (Google OAuth, email/password)
- Handling alerts and dialogs
- Waiting for page state
- Evaluating JavaScript
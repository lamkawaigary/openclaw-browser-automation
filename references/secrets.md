# Browser Automation Secrets & Tips

Lessons learned from real-world browser automation sessions with OpenClaw.

## The Golden Rule

**Snapshot before EVERY action after page change.**

A page change = navigation, modal, dialog, form submit, expand/collapse, tab switch.

Every other rule is a subset of this one.

## Why Refs Go Stale

After any of these events, refs reset to new values:
- `navigate` to a new URL
- `click` that triggers navigation or modal
- `type` that causes input change or autocomplete
- `press` Enter or Tab
- Page JavaScript that adds/removes elements

**Fix: Always snapshot again before clicking.**

## The 3-Second Rule

After form submit or navigation, wait at least 3 seconds before snapshot.

Modern web apps (React, Firebase, etc.) render asynchronously. A 1-second wait misses the updated state.

```bash
openclaw browser click e70  # submit
sleep 3
openclaw browser snapshot    # NOW you see the result
```

## Grep Is Your Friend

Find element refs by text content:

```bash
openclaw browser snapshot | grep "Submit"
# Output: button "Submit" [ref=e70]
openclaw browser click e70
```

## Tab IDs Are NOT Stable

The `t18` style tab IDs change between calls. Always use:
- Labels: `--label=work`
- Or reuse tabId from the most recent `tabs` call

```bash
openclaw browser tabs
# Output shows: mytab (t5), work (t7)
# Use "work" or "t7", not just "7"
```

## Profile Selection Matters

- `user` profile = existing browser with real cookies (Google login, etc.)
- Default profile = isolated, clean browser

```bash
# Use user profile when you need real login state
openclaw browser start --profile=user

# Use default for clean testing
openclaw browser start
```

## Dialog/Alert Handling

If you expect an alert/confirm/prompt, arm it BEFORE triggering:

```bash
# Arm to accept dialogs
openclaw browser dialog --accept

# Then trigger action that might show dialog
openclaw browser click e50  # might trigger alert
# Alert auto-accepted
```

## Console Errors Don't Always Matter

`openclaw browser console | grep Error` might show minor React warnings or deprecation notices. Focus on functional failures, not aesthetic console noise.

## Typing into Input Fields

```bash
# Click to focus first
openclaw browser click e18

# THEN type
openclaw browser type e18 "search query"

# If text doesn't clear between runs, use fill
openclaw browser fill --fields '[{"ref":"e18","value":"new text"}]'
```

## The exec + browser Pattern

For JavaScript that browser tool can't handle, use shell:

```bash
# Execute in shell (not in browser)
node -e "some code"

# Use browser only for visual verification
openclaw browser snapshot
```

## When Nothing Works - Fresh Start

```bash
# 1. Check browser is running
openclaw browser status

# 2. Navigate to about:blank (reset state)
openclaw browser navigate about:blank

# 3. Re-navigate to target
openclaw browser navigate "https://app.com"

# 4. Snapshot from scratch
openclaw browser snapshot
```

## Timeout Behavior

Don't set `timeoutMs` on browser tool actions - let them run with default timeout. The browser tool handles retries internally.

## Snapshot Output Interpretation

```
- generic [ref=e3]:
  - button [ref=e4] [cursor=pointer]:
    - img [ref=e5]
  - button "John Doe" [ref=e7]:
```

- `generic` = div/span (non-interactive container)
- `button` = clickable element
- `link` = anchor tag
- `textbox` = input field
- `[cursor=pointer]` = visually indicates clickable
- Quoted text = visible label
- Nested = hierarchy (e.g., button contains img)

## Common Test Flow

```bash
# 1. Start fresh browser
openclaw browser start --profile=user

# 2. Navigate
openclaw browser navigate "https://example.com/form"
sleep 2

# 3. Snapshot to see form
openclaw browser snapshot

# 4. Fill each field (click first, then type)
openclaw browser click e18  # focus field
openclaw browser type e18 "John Doe"
sleep 0.3

openclaw browser click e21  # next field
openclaw browser type e21 "john@example.com"
sleep 0.3

# 5. Select options
openclaw browser click e29  # checkbox/radio
sleep 0.2

# 6. Submit
openclaw browser click e35  # submit button
sleep 4

# 7. Verify - should redirect or show success
openclaw browser snapshot
```

## Peekaboo CLI (macOS UI Automation)

For native macOS GUI automation (not browser):
```bash
peekaboo list  # show all UI elements
peekaboo click "Safari"  # click by name
peekaboo type "TextField" "hello"  # type into named field
```

See skill: `peekaboo` for macOS GUI control.

## Key Insight: Concurrency

Browser tool actions are sequential, not parallel. Don't chain two actions in one command expecting them to be sequential. Use `exec` with `&&` or use process sessions for background work.

## Recovery Checklist

When a test fails:
1. [ ] Browser running? (`browser status`)
2. [ ] Right URL? (`browser url`)
3. [ ] Fresh snapshot taken?
4. [ ] Waited 3 seconds after last action?
5. [ ] Ref from current snapshot, not old one?
6. [ ] Console errors? (`browser console`)

## Multi-Step Form Best Practices

1. **Field order**: Click field → wait 0.3s → type → wait 0.3s
2. **Avoid auto-complete interference**: If dropdown appears, click the right option before continuing
3. **Submit wait**: 4 seconds after submit, not 1
4. **Verify**: Check URL change or success message, not just assume it worked

## Handling Dynamic Web Apps

React/Vue/Angular apps change DOM without full page reload:
- After `click` triggers JS state change → wait 1s → snapshot
- After `type` triggers autocomplete → wait 0.5s → click selected option
- Modal open/close → snapshot before and after

## Login Automation Tips

### Google OAuth
1. Navigate to login page
2. Click Google sign-in button
3. Wait for Google popup/redirect
4. Select account (click by text or ref)
5. If password needed → type password → press Enter
6. If 2FA → wait for phone approve → snapshot after redirect

### Email/Password
```bash
openclaw browser type e5 "user@example.com"
openclaw browser type e8 "password"
openclaw browser click e10  # login button
sleep 3
openclaw browser snapshot  # verify logged in
```

## Files to Reference

- `SKILL.md` - main skill file with operating loop
- `references/cli-commands.md` - full CLI command list
- `references/usage-patterns.md` - common workflow patterns
- `scripts/test-examples.sh` - real test examples
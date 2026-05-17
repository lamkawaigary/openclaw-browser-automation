# Usage Patterns

## Multi-Step Form Flows

### Pattern: Fill form → Submit → Verify

```
1. Navigate to form page
2. Snapshot to see form structure
3. Type into each field (snapshot first if page changed)
4. Click submit button
5. Wait 2-4 seconds
6. Snapshot to verify result
```

```bash
# Example: Publishing a trip
openclaw browser navigate "https://opencabs.web.app/publish"
sleep 2
openclaw browser snapshot

# Fill origin
openclaw browser click e18  # focus textbox
openclaw browser type e18 "香港中環"
sleep 0.3

# Fill destination
openclaw browser click e21
openclaw browser type e21 "深圳南山"
sleep 0.3

# Select passengers
openclaw browser click e29  # 2人
sleep 0.3

# Add tags
openclaw browser click e64  # 跨境
sleep 0.3

# Submit
openclaw browser click e70  # 發佈行程
sleep 4
openclaw browser snapshot  # verify success
```

### Pattern: Wait for async state change

```bash
openclaw browser click e70  # trigger action
sleep 3  # wait for Firebase/fetch
openclaw browser snapshot  # check result
```

## Login Automation

### Pattern: Google OAuth Login

```
1. Navigate to login page
2. Click "使用 Google 登入" button
3. Google account chooser appears → click account
4. If password prompt → type password
5. If 2FA → wait for phone notification → approve
6. Wait for redirect back to app
7. Snapshot to verify logged in state
```

```bash
# Step 1: Login page
openclaw browser navigate "https://app.com/login"
sleep 2
openclaw browser snapshot

# Step 2: Click Google sign-in
openclaw browser click e21  # Google button ref
sleep 3
openclaw browser snapshot

# Step 3: Account chooser - click email
openclaw browser click e46  # lamkawaigary@gmail.com
sleep 3
openclaw browser snapshot

# Step 4: If password required
openclaw browser type e232 "password123"
openclaw browser click e252  # Next
sleep 2

# Step 5: If 2FA - user approves on phone
openclaw browser snapshot  # wait for redirect
```

### Pattern: Email/Password Login

```bash
openclaw browser type e5 "user@example.com"
openclaw browser type e8 "password"
openclaw browser click e10  # Login button
sleep 3
openclaw browser snapshot  # verify
```

## Handling Alerts & Dialogs

```bash
# Arm handler before triggering
openclaw browser dialog --accept  # or --dismiss

# Then trigger the action
openclaw browser click e50  # button that shows alert

# Alert auto-handled
```

## Tab Management

### Pattern: Open specific task tab

```bash
# Check existing tabs first
openclaw browser tabs

# If "task" label exists, reuse it
openclaw browser snapshot task

# If not, create new
openclaw browser open "https://task-url.com" --label=task
sleep 2
openclaw browser snapshot task
```

### Pattern: Fresh page without cache

```bash
# Navigate to about:blank first
openclaw browser navigate about:blank

# Then to target URL
openclaw browser navigate "https://app.com"
sleep 3
openclaw browser snapshot
```

## JavaScript Evaluation

Use `evaluate` for direct JS execution when no element-based command works:

```bash
# Clear local storage
openclaw browser navigate "https://app.com"
# Note: evaluate command not available in CLI, use navigate + navigate to logout
```

Instead use navigation patterns:

```bash
# Sign out by navigating to logout endpoint
openclaw browser navigate "https://app.com/logout"
sleep 2
openclaw browser snapshot

# Navigate to login
openclaw browser navigate "https://app.com/login"
sleep 1
openclaw browser snapshot
```

## Ref Handling

### Pattern: Fresh snapshot before each action

```bash
# Every time page might have changed → snapshot first
openclaw browser snapshot

# Find the ref you need
openclaw browser click e15

# After click, page changes → snapshot again before next action
openclaw browser snapshot

# Now find new ref for next action
openclaw browser click e28
```

### Pattern: Grep for element by text

```bash
# Find "登出" button
openclaw browser snapshot | grep "登出"

# Output shows ref
# - generic [ref=e76]: 登出

# Use that ref
openclaw browser click e76
```

### Pattern: Handle dynamic content

```bash
# Sometimes elements load after snapshot
openclaw browser snapshot

# If expected element missing, wait and snapshot again
sleep 2
openclaw browser snapshot

# Now element should be visible
openclaw browser click e45
```

## Waiting Patterns

```bash
# Wait for navigation after form submit
openclaw browser click e70  # submit
sleep 4  # allow time for redirect
openclaw browser snapshot

# Wait for list to populate
openclaw browser click e17  # filter button
sleep 3
openclaw browser snapshot

# Wait for expanded content
openclaw browser click e26  # expand button
sleep 1
openclaw browser snapshot
```

## Error Recovery

### Element not found

```bash
# Error: Element "e70" not found or not visible
openclaw browser snapshot  # get current state

# Find current ref for the action
openclaw browser click e71  # retry with updated ref
```

### Page blank after navigation

```bash
openclaw browser navigate "https://app.com/page"
sleep 3
openclaw browser snapshot

# If still blank, try refresh
openclaw browser navigate "https://app.com/page"
sleep 3
openclaw browser snapshot
```

## Snapshot Output Interpretation

```
- generic [ref=e3]:
  - button [ref=e4] [cursor=pointer]:
    - img [ref=e5]
  - button "G Gary Lam" [ref=e7] [cursor=pointer]:
    - generic [ref=e8]:
      - generic [ref=e9]: G
      - generic [ref=e10]: Gary Lam
```

- `[ref=e3]` - element reference, use in click/type commands
- `[cursor=pointer]` - clickable element
- `"G Gary Lam"` - button text
- Nested structure shows hierarchy

## Common Pitfalls

1. **Clicking without fresh snapshot** → ref stale → error
2. **Not waiting after submit** → page not ready → snapshot shows old state
3. **Assuming ref is stable across pages** → ref changes after navigation
4. **Not checking current URL** → action sent to wrong page
5. **Using numeric tab position** → use tabId like `t18` not just `18`
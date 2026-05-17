# Browser Automation Test Script

Test script demonstrating OpenClaw browser automation with a sample web app.

## Prerequisites

```bash
# Check browser is running
openclaw browser status

# Should show "running" with port info
```

## Test: Login Flow

```bash
# 1. Navigate to login page
openclaw browser navigate "https://example.com/login"
sleep 2

# 2. Get page state
openclaw browser snapshot

# 3. Fill email field (ref=e5)
openclaw browser click e5
openclaw browser type e5 "user@example.com"
sleep 0.3

# 4. Fill password (ref=e8)
openclaw browser click e8
openclaw browser type e8 "password123"
sleep 0.3

# 5. Submit (ref=e10)
openclaw browser click e10
sleep 4

# 6. Verify result
openclaw browser snapshot

# Should show dashboard or logged-in state
```

## Test: Form Submission

```bash
# Navigate to form page
openclaw browser navigate "https://example.com/form"
sleep 2

# Fill form fields
openclaw browser click e18
openclaw browser type e18 "John Doe"
sleep 0.3

openclaw browser click e21
openclaw browser type e21 "john@example.com"
sleep 0.3

# Select options
openclaw browser click e29  # checkbox or radio
sleep 0.2

# Submit
openclaw browser click e35
sleep 4

# Verify success
openclaw browser snapshot
```

## Test: Navigation and Tabs

```bash
# Open new tab
openclaw browser open "https://example.com/page2" --label=page2
sleep 2

# Switch between tabs
openclaw browser tabs
openclaw browser snapshot page2

# Do work in page2...
openclaw browser click e45
sleep 2

# Close tab when done
openclaw browser close page2
```

## Test: Profile Update

```bash
# Navigate to profile
openclaw browser navigate "https://example.com/profile"
sleep 2

# Update fields
openclaw browser type e25 "91234567"
sleep 0.3

# Submit
openclaw browser click e26
sleep 2

# Verify success message
openclaw browser snapshot

# Should show: ✅ Profile updated
```

## Test: Logout

```bash
# Navigate to home
openclaw browser navigate "https://example.com"
sleep 2

# Open menu (ref=e4)
openclaw browser click e4
sleep 1

# Find and click logout
openclaw browser snapshot
openclaw browser click e76
sleep 2

# Should be logged out
openclaw browser snapshot
```

## Debugging Commands

```bash
# Check console for errors
openclaw browser console

# Check for page errors
openclaw browser errors

# List tabs
openclaw browser tabs

# Get cookies
openclaw browser cookies

# Check browser health
openclaw browser doctor
```
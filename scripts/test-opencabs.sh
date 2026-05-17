# Browser Automation Test Script

Test script demonstrating OpenClaw browser automation for OpenCabs passenger flows.

## Prerequisites

```bash
# Check browser is running
openclaw browser status

# Should show "running" with port info
```

## Test: Publish a Trip

```bash
# 1. Navigate to publish page
openclaw browser navigate "https://opencabs.web.app/publish"
sleep 2

# 2. Get page state
openclaw browser snapshot

# 3. Fill origin field (ref=e18)
openclaw browser click e18
openclaw browser type e18 "香港西貢市中心"
sleep 0.3

# 4. Fill destination (ref=e21)
openclaw browser click e21
openclaw browser type e21 "深圳南山科技園"
sleep 0.3

# 5. Select passengers (ref=e29 = 2人)
openclaw browser click e29
sleep 0.3

# 6. Select tags (ref=e64 = 跨境)
openclaw browser click e64
sleep 0.3

# 7. Submit
openclaw browser click e70
sleep 4

# 8. Verify result
openclaw browser snapshot

# Should show new trip in 行里大廳
```

## Test: Browse My Trips

```bash
# Navigate to trips page
openclaw browser navigate "https://opencabs.web.app/trips"
sleep 2

# List active trips
openclaw browser snapshot

# Click to expand trip details (ref=e26)
openclaw browser click e26
sleep 1

# View details
openclaw browser snapshot
```

## Test: Profile Update

```bash
# Navigate to profile
openclaw browser navigate "https://opencabs.web.app/profile"
sleep 2

# Update phone
openclaw browser type e25 "91234567"
sleep 0.3

# Submit
openclaw browser click e26
sleep 2

# Verify success message
openclaw browser snapshot

# Should show: ✅ 資料已更新
```

## Test: Logout and Login

```bash
# Navigate to home
openclaw browser navigate "https://opencabs.web.app"
sleep 2

# Open menu (ref=e4)
openclaw browser click e4
sleep 1

# Find and click logout (ref=e76)
openclaw browser snapshot
openclaw browser click e76
sleep 2

# Should be logged out, click login button
openclaw browser click e77
sleep 1

# Login page should appear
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
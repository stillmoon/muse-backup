# Mika remote access setup

Goal ID: goal_c4a9e0b67234
Goal slug: mika-remote-access-setup

## Description
Enable Muse to call Mika on Moon's OnePlus Ace 3 Pro via a reverse SSH tunnel to the Oracle server, with Magpie as its model endpoint. Mika's MCP on port 8765 is reached through the tunnel so tasks can be dispatched remotely without exposing it directly to the public internet. Remote unlock fails on the OnePlus lock screen, so Moon agreed to build a Mika keyguard adaptation PR, starting with capturing the lock-screen interface data over an adb tunnel.

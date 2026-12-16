#!/bin/bash
# Connect or disconnect the work VPN.

# @raycast.schemaVersion 1
# @raycast.title Toggle VPN
# @raycast.mode silent
# @raycast.packageName Work

exec "$HOME/.local/bin/vpn" toggle

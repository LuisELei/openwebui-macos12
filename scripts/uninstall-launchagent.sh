#!/usr/bin/env bash
# Removes the LaunchAgent created by install-launchagent.sh.
set -euo pipefail

LABEL="com.openwebui.standalone"
PLIST="${HOME}/Library/LaunchAgents/${LABEL}.plist"

if [ -f "$PLIST" ]; then
  launchctl unload "$PLIST" 2>/dev/null || true
  rm -f "$PLIST"
  echo "LaunchAgent removed."
else
  echo "No LaunchAgent found at ${PLIST}. Nothing to do."
fi

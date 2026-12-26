#!/usr/bin/env bash
# Creates a LaunchAgent so the Open WebUI standalone server starts at login.
set -euo pipefail

LABEL="com.openwebui.standalone"
PLIST="${HOME}/Library/LaunchAgents/${LABEL}.plist"
SERVER="${HOME}/openwebui-standalone/bin/open-webui"
LOG="${HOME}/openwebui-8080.log"

if [ ! -x "$SERVER" ]; then
  echo "Server not found at ${SERVER}. Run ./install.sh first."
  exit 1
fi

mkdir -p "${HOME}/Library/LaunchAgents"

cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" 
"http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>${LABEL}</string>
  <key>ProgramArguments</key>
  <array>
    <string>${SERVER}</string>
    <string>serve</string>
    <string>--port</string>
    <string>8080</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
  <key>KeepAlive</key>
  <false/>
  <key>StandardOutPath</key>
  <string>${LOG}</string>
  <key>StandardErrorPath</key>
  <string>${LOG}</string>
</dict>
</plist>
EOF

launchctl unload "$PLIST" 2>/dev/null || true
launchctl load "$PLIST"
echo "LaunchAgent installed. Open WebUI will start at login on port 8080."

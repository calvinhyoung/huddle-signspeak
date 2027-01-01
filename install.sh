#!/bin/bash
# Downloads the Huddle SignSpeak test build and runs the installer inside it.
set -euo pipefail
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
echo "Downloading Huddle (159 MB)..."
curl -fL --progress-bar -o "$work/huddle.zip" https://github.com/calvinhyoung/huddle-signspeak/releases/download/v4/Huddle-SignSpeak-test-build.zip
ditto -x -k "$work/huddle.zip" "$work"
/bin/bash "$work/Huddle SignSpeak/install.sh"

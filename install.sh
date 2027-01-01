#!/bin/bash
# Downloads the Huddle SignSpeak test build and runs the installer inside it.
set -euo pipefail
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
echo "Downloading Huddle (159 MB)..."
curl -fL --proto '=https' --proto-redir '=https' --progress-bar -o "$work/huddle.zip" https://github.com/calvinhyoung/huddle-signspeak/releases/download/v5/Huddle-SignSpeak-test-build.zip
# Must match the zip above: change both together.
echo "c693d3a68d7d0d584d3bdb6b960731e2f24a5f607f55559eb562ef5586c0dc2e  $work/huddle.zip" | shasum -a 256 -c - >/dev/null || { echo "The download is damaged or changed. Nothing was installed. Please try again."; exit 1; }
ditto -x -k "$work/huddle.zip" "$work"
/bin/bash "$work/Huddle SignSpeak/install.sh"

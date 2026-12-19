#!/bin/sh
# Builds the skill zip for Claude on the web and the desktop app (Settings › Capabilities ›
# Skills › Upload), served at https://sprechbar.app/downloads/get-sprechbar.zip.
# The zip holds one folder, get-sprechbar/, with SKILL.md at its top.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out="$here/../../landing/public/downloads/get-sprechbar.zip"
mkdir -p "$(dirname "$out")"
rm -f "$out"
cd "$here/skills"
zip -qrX "$out" get-sprechbar -x '*.DS_Store'
echo "Wrote $out"

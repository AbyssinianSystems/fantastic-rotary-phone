#!/usr/bin/env bash
# Usage: scripts/check-archive.sh ARCHIVE VERSION FOLDER, unpacked in FOLDER.
set -euo pipefail
says=$("$3"/*/rotary-phone --version)
echo "$says"
[[ $says == "rotary-phone $2" ]]
grep -qF "## [$2]" "$3"/*/CHANGELOG.md

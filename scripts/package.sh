#!/usr/bin/env bash
# Usage: scripts/package.sh TAG. Prints the archive's path last.
set -euo pipefail
cd "$(dirname "$0")/.."
target=$(rustc -vV | sed -n 's/^host: //p')
cargo build --release --locked >&2
exe=rotary-phone
if [[ $target == *windows* ]]; then exe=rotary-phone.exe; fi
name="rotary-phone-$1-$target"
rm -rf target/dist
mkdir -p "target/dist/$name"
cp "target/release/$exe" LICENSE README.md CHANGELOG.md "target/dist/$name/"
cd target/dist
if [[ $target == *windows* ]]; then
  archive="$name.zip"
  powershell -NoProfile -Command "Compress-Archive -Path '$name' -DestinationPath '$archive'"
else
  archive="$name.tar.gz"
  tar czf "$archive" "$name"
fi
echo "target/dist/$archive"

#!/bin/bash
# Called by Build.sh release in a fresh staging directory.
set -euo pipefail
app="$1"
rid="$2"
dest="$3"
stage="$(dirname "$app")"
sign=(codesign --force --timestamp --options runtime --sign "$DEVELOPER_ID")
# Re-sign bundled .NET and native dependencies before sealing the main bundle.
find "$app/Contents/MacOS" -type f ! -path "$app/Contents/MacOS/CalendarTodo.Mac" -print0 > "$stage/files"
while IFS= read -r -d '' binary; do
  kind="$(file -b "$binary")"
  if [[ "$kind" == *Mach-O* ]]; then
    "${sign[@]}" "$binary"
  fi
done < "$stage/files"
"${sign[@]}" --entitlements "$(dirname "$0")/entitlements.plist" "$app"
codesign --verify --deep --strict "$app"
ditto -c -k --sequesterRsrc --keepParent "$app" "$stage/submission.zip"
xcrun notarytool submit "$stage/submission.zip" --keychain-profile "$NOTARY_PROFILE" \
  --wait --output-format json > "$stage/result.json"
cat "$stage/result.json"
python3 -c 'import json,sys; sys.exit(json.load(sys.stdin)["status"] != "Accepted")' < "$stage/result.json"
xcrun stapler staple "$app"
zip="CalendarTodo-macOS-$rid-1.5.0-preview.1-notarized.zip"
mkdir "$stage/final"
ditto -c -k --sequesterRsrc --keepParent "$app" "$stage/final/$zip"
ditto -x -k "$stage/final/$zip" "$stage/check"
check="$stage/check/CalendarTodo.app"
codesign --verify --deep --strict "$check"
xcrun stapler validate "$check"
spctl --assess --type execute --verbose=2 "$check"
(cd "$stage/final" && shasum -a 256 "$zip" > SHA256SUMS.txt)
target="$(mktemp -d "$dest/notarized-$rid.XXXXXXXX")"
mv "$stage/final/"* "$target/"
echo "Verified package: $target"

#!/usr/bin/env bash

set -euo pipefail

[[ ${APPLE_TEAM_ID:-} == UC9R3P8ZUU && ${APPLE_ID:-} == james@kof22.com ]] || {
  echo "Expected the Grogu publishing account and team" >&2
  exit 1
}

[[ $(/usr/sbin/scutil --get LocalHostName) == Grogu ]] || {
  echo "Publish only on Grogu" >&2
  exit 1
}
version="$(cat "$VERSION_FILE")"
appFile="$APP_NAME.app"
zipName="$APP_NAME-$version.zip"
: "${APPLE_NOTARY_PROFILE:?Use the protected Grogu notary profile}"

cd "$XCODE_BUILD_PATH"
codesign --verify --deep --strict "$appFile"
details=$(codesign -dv --verbose=4 "$appFile" 2>&1)
grep -Fxq 'TeamIdentifier=UC9R3P8ZUU' <<< "$details"
grep -Fxq 'Identifier=com.koftwentytwo.commandtabfree' <<< "$details"
grep -Fxq 'Authority=Developer ID Application: James Maes (UC9R3P8ZUU)' <<< "$details"
grep -Eq 'flags=.*runtime' <<< "$details"
# --deep verifies the seals but allows a different team on nested executables.
files=$(mktemp)
trap 'rm -f "$files"' EXIT
find "$appFile" -type f -print0 > "$files"
while IFS= read -r -d '' item; do
  kind=$(/usr/bin/file -bE "$item")
  [[ $kind == *Mach-O* ]] || continue
  signature=$(codesign -dv --verbose=4 "$item" 2>&1)
  grep -Fxq 'TeamIdentifier=UC9R3P8ZUU' <<< "$signature" || {
    echo "Unexpected signing team on $item" >&2
    exit 1
  }
done < "$files"
ditto -c -k --keepParent "$appFile" "$zipName"

# The protected job supplies an ephemeral profile for this team.
xcrun notarytool submit "$zipName" --keychain-profile "$APPLE_NOTARY_PROFILE" --wait --timeout 15m --output-format json |
  /usr/bin/python3 -I -c 'import json, sys; sys.exit(0 if json.load(sys.stdin)["status"] == "Accepted" else 1)'

# staple build
xcrun stapler staple "$appFile"
ditto -c -k --keepParent "$appFile" "$zipName"

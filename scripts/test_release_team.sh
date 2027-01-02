#!/usr/bin/env bash
# Exercise the pre-submission gate without keys, network, or a real archive.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export XCODE_BUILD_PATH="$tmp" APP_NAME=Fixture VERSION_FILE="$tmp/version"
export APPLE_ID=james@kof22.com APPLE_TEAM_ID=UC9R3P8ZUU APPLE_NOTARY_PROFILE=fixture
echo 1 > "$VERSION_FILE"
mkdir -p "$tmp/Fixture.app/Contents/Frameworks/With Space"
cp /usr/bin/true "$tmp/Fixture.app/Contents/Frameworks/With Space/Autoupdate"
cat > "$tmp/codesign" <<'STUB'
#!/usr/bin/env bash
[[ $1 != --verify ]] || exit 0
team=UC9R3P8ZUU
if [[ $* == *Autoupdate* ]]; then team=$HELPER_TEAM; fi
echo "TeamIdentifier=$team"
echo "Identifier=com.koftwentytwo.commandtabfree"
echo "Authority=Developer ID Application: James Maes ($team)"
echo 'CodeDirectory flags=0x10000(runtime)'
STUB
printf '#!/bin/bash\necho "unexpected packaging"\nexit 65\n' > "$tmp/ditto"
cp "$tmp/ditto" "$tmp/xcrun"
chmod +x "$tmp"/{codesign,ditto,xcrun}
export PATH="$tmp:$PATH"
run_case() {
  local result
  if result=$(HELPER_TEAM="$1" bash "$here/package_and_notarize_release.sh" 2>&1); then
    echo 'unexpected upload' >&2
    exit 1
  fi
  grep -F "$2" <<< "$result" || { echo "$result" >&2; exit 1; }
}
run_case 2X834TJ5MA 'Unexpected signing team'
run_case UC9R3P8ZUU 'unexpected packaging'

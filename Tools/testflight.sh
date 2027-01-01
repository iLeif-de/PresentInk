#!/bin/bash
# Archives the iPad app and the Mac app for TestFlight and, only with --upload, sends both to App Store Connect.
# Needs Config/Signing.local.xcconfig, an Apple ID in Xcode's account settings and both apps' entries in App Store Connect.
# --upload first runs the tests and raises the build number, and commits that number at the end.
# Usage: Tools/testflight.sh [--upload]
set -u
cd "$(dirname "$0")/.." || exit 1
case "${1:-}" in "" | --upload) ;; *) echo "Usage: Tools/testflight.sh [--upload]"; exit 2 ;; esac
[ -f Config/Signing.local.xcconfig ] || { echo "Config/Signing.local.xcconfig is missing"; exit 1; }
project=PresentInk.xcodeproj/project.pbxproj
out="${TMPDIR:-/tmp}/presentink-testflight"
mkdir -p "$out"

destination=export
if [ "${1:-}" = --upload ]; then
    destination=upload
    # So every uploaded build matches a commit.
    [ -z "$(git status --porcelain)" ] || { echo "Commit your changes first"; exit 1; }
    for package in PresentInkCore PresentInkLink; do
        swift test --package-path "Packages/$package" >"$out/test-$package.log" 2>&1 || { echo "$package: tests FAILED, nothing uploaded, see $out/test-$package.log"; exit 1; }
    done
    old=$(sed -nE 's/^.*CURRENT_PROJECT_VERSION = ([0-9]+);/\1/p' "$project" | sort -u)
    [[ "$old" =~ ^[0-9]+$ ]] || { echo "No single build number in the project"; exit 1; }
    build=$((old + 1))
    sed -i '' "s/CURRENT_PROJECT_VERSION = $old;/CURRENT_PROJECT_VERSION = $build;/" "$project"
fi

# Provisioning updates: Xcode creates missing profiles in the developer account.
archive() { # scheme platform
    xcodebuild -project PresentInk.xcodeproj -scheme "$1" -configuration Release -destination "generic/platform=$2" \
        -derivedDataPath "$out/dd-$1" -archivePath "$out/$1.xcarchive" -allowProvisioningUpdates -quiet archive >"$out/archive-$1.log" 2>&1 \
        && echo "$1: archived" && return
    echo "$1: archive FAILED"; grep 'error:' "$out/archive-$1.log" | cut -c1-300 | sort -u | head; return 1
}
archive PresentInkCompanion iOS & ipad=$!
archive PresentInkMac macOS & mac=$!
wait $ipad; status=$?
wait $mac || status=1
if [ $status != 0 ]; then
    [ $destination = upload ] && git checkout -q -- "$project"
    exit 1
fi

cat >"$out/options.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>method</key><string>app-store-connect</string>
<key>destination</key><string>$destination</string>
<key>signingStyle</key><string>automatic</string>
</dict></plist>
PLIST
for scheme in PresentInkCompanion PresentInkMac; do
    # Only the system's tools: packaging fails with "Copy failed" when Homebrew's rsync comes first.
    if PATH=/usr/bin:/bin:/usr/sbin:/sbin xcodebuild -exportArchive -archivePath "$out/$scheme.xcarchive" -exportPath "$out/export-$scheme" \
        -exportOptionsPlist "$out/options.plist" -allowProvisioningUpdates >"$out/$destination-$scheme.log" 2>&1; then
        echo "$scheme: $destination done"
    else
        status=1; echo "$scheme: $destination FAILED"; grep -i 'error' "$out/$destination-$scheme.log" | cut -c1-400 | sort -u | head
    fi
done
[ $destination = upload ] || { echo "Nothing uploaded. Packages: $out"; exit $status; }
# Kept even if one upload failed: Apple may already know the number.
git commit -qm "TestFlight build $build" -- "$project"
echo "Build $build"
exit $status

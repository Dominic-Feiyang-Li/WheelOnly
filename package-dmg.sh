#!/bin/bash
set -euo pipefail

project_directory="$(cd "$(dirname "$0")" && pwd)"
output="$project_directory/dist"
archive="$output/WheelOnly-macOS-universal.zip"
if [[ ! -f "$archive" ]]; then
    printf '%s\n' 'Run bash build.sh first to build the universal app.' >&2
    exit 1
fi

package_directory="$(mktemp -d "${TMPDIR:-/tmp}/wheelonly-dmg.XXXXXXXX")"
trap 'rm -rf "$package_directory"' EXIT
contents="$package_directory/contents"
mkdir "$contents"
ditto -x -k "$archive" "$contents"
codesign --verify --strict --all-architectures "$contents/WheelOnly.app"
ln -s /Applications "$contents/Applications"

image="$package_directory/WheelOnly.dmg"
hdiutil create -volname WheelOnly -fs HFS+ -format UDZO -srcfolder "$contents" "$image"
hdiutil verify "$image"
cp "$image" "$output/WheelOnly.dmg"
printf '%s\n' "$output/WheelOnly.dmg"

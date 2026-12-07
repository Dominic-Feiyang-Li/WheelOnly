#!/bin/bash
set -euo pipefail

project_directory="$(cd "$(dirname "$0")" && pwd)"
build_directory="$(mktemp -d "${TMPDIR:-/tmp}/wheelonly.XXXXXXXX")"
trap 'rm -rf "$build_directory"' EXIT

app="$build_directory/WheelOnly.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/zh-Hans.lproj"
cp "$project_directory/Info.plist" "$app/Contents/Info.plist"
plutil -lint "$app/Contents/Info.plist"
strings="zh-Hans.lproj/Localizable.strings"
cp "$project_directory/Resources/$strings" "$app/Contents/Resources/$strings"
plutil -lint "$app/Contents/Resources/$strings"

icon_source="$project_directory/Resources/WheelOnly.png"
iconset="$build_directory/WheelOnly.iconset"
mkdir "$iconset"
for size in 16 32 128 256 512; do
    retina_size=$((size * 2))
    sips -z "$size" "$size" "$icon_source" --out "$iconset/icon_${size}x${size}.png" >/dev/null
    sips -z "$retina_size" "$retina_size" "$icon_source" --out "$iconset/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns -o "$app/Contents/Resources/WheelOnly.icns" "$iconset"

sdk="$(xcrun --sdk macosx --show-sdk-path)"
for architecture in arm64 x86_64; do
    xcrun swiftc -Osize -warnings-as-errors \
        -sdk "$sdk" -target "$architecture-apple-macosx13.0" \
        -module-cache-path "$build_directory/module-cache" \
        "$project_directory/main.swift" "$project_directory/ScrollWheel.swift" \
        -o "$build_directory/WheelOnly-$architecture"
done

lipo -create "$build_directory/WheelOnly-arm64" "$build_directory/WheelOnly-x86_64" \
    -output "$app/Contents/MacOS/WheelOnly"
codesign --force --sign - "$app"
codesign --verify --strict "$app"

archive="$build_directory/WheelOnly-macOS-universal.zip"
ditto -c -k --keepParent --norsrc --noextattr "$app" "$archive"

output="$project_directory/dist"
mkdir -p "$output"
ditto --norsrc --noextattr "$app" "$output/WheelOnly.app"
codesign --verify "$output/WheelOnly.app"
cp "$archive" "$output/"
printf '%s\n' "$output/WheelOnly.app" "$output/WheelOnly-macOS-universal.zip"

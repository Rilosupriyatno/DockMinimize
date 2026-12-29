#!/bin/zsh
# Build DockMinimize.app. Tujuan default ~/Applications; bisa diganti lewat argumen pertama.
set -e
cd "$(dirname "$0")"
APP=${1:-~/Applications/DockMinimize.app}
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp AppIcon.icns "$APP/Contents/Resources/"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
for arch in arm64 x86_64; do
  swiftc -O -target "$arch-apple-macosx11.0" main.swift -o "$TMP/DockMinimize-$arch"
done
lipo -create "$TMP/DockMinimize-arm64" "$TMP/DockMinimize-x86_64" -output "$APP/Contents/MacOS/DockMinimize"
cat > "$APP/Contents/Info.plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleIdentifier</key><string>local.dockminimize</string>
  <key>CFBundleName</key><string>DockMinimize</string>
  <key>CFBundleExecutable</key><string>DockMinimize</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundleShortVersionString</key><string>1.1.0</string>
  <key>CFBundleVersion</key><string>2</string>
  <key>LSUIElement</key><true/>
</dict></plist>
EOF
codesign --force --sign - "$APP"
echo "Built: $APP"

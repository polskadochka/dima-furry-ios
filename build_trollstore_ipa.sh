#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
DERIVED="$ROOT/.build"
APP="$DERIVED/Build/Products/Release-iphoneos/DimaFurry.app"
OUT="$ROOT/DimaFurry_TrollStore.ipa"
command -v xcodebuild >/dev/null 2>&1 || { echo "Нужен macOS с Xcode" >&2; exit 1; }
xcodebuild -project "$ROOT/DimaFurry.xcodeproj" -target DimaFurry -configuration Release -sdk iphoneos -derivedDataPath "$DERIVED" CODE_SIGNING_ALLOWED=NO build
test -d "$APP"
STAGE="$ROOT/.ipa-stage"; rm -rf "$STAGE"; mkdir -p "$STAGE/Payload"
cp -R "$APP" "$STAGE/Payload/DimaFurry.app"
(cd "$STAGE" && /usr/bin/ditto -c -k --sequesterRsrc --keepParent Payload "$OUT")
rm -rf "$STAGE"; echo "Готово: $OUT"
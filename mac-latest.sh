#!/bin/sh
set -e

CATALOG="https://swscan.apple.com/content/catalogs/others/index-15-14-13-12-10.16-10.15-10.14-10.13-10.12-10.11-10.10-10.9-mountainlion-lion-snowleopard-leopard.merged-1.sucatalog"

echo "Fetching Apple software update catalog..."

plists=$(curl -s "$CATALOG" \
  | grep 'com_apple_MobileAsset_MacSoftwareUpdate.plist' \
  | grep -v 'integrityDataV1' \
  | sed 's/.*<string>//;s/<\/string>.*//' \
  | tr -d '\t ')

best_ver=""
best_build=""
best_url=""

for p in $plists; do
  meta=$(curl -s "$p")
  ver=$(echo "$meta"  | grep -A1 '>OSVersion<' | grep '<string>' | head -1 | sed 's/.*<string>//;s/<\/string>.*//' | tr -d '\t ')
  build=$(echo "$meta" | grep -A1 '>Build<'     | grep '<string>' | head -1 | sed 's/.*<string>//;s/<\/string>.*//' | tr -d '\t ')
  pkg=$(echo "$p" | sed 's/com_apple_MobileAsset_MacSoftwareUpdate\.plist/InstallAssistant.pkg/')

  [ -z "$ver" ] && continue
  echo "  Found: macOS $ver ($build)"

  if [ -z "$best_ver" ] || [ "$(printf '%s\n%s' "$best_ver" "$ver" | sort -V | tail -1)" = "$ver" ]; then
    best_ver="$ver"
    best_build="$build"
    best_url="$pkg"
  fi
done

[ -z "$best_url" ] && echo "No installer found." && exit 1

echo ""
echo "Latest: macOS $best_ver ($best_build)"
echo "$best_url"
echo ""
echo "Downloading InstallAssistant.pkg..."
curl -# -L -O "$best_url"
echo ""
echo "Done → ./InstallAssistant.pkg"

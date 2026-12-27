#!/bin/zsh
# 重新安裝帶有「相機 fallback hook」的自編 PlayTools，並鎖定（uchg）
# 防止 PlayCover.app 啟動時把它蓋回原廠版。
# 之後若要讓 PlayCover 正常更新 PlayTools（例如升級新版 PlayCover 時），先解鎖：
#   chflags -R nouchg ~/Library/Frameworks/PlayTools.framework
set -e

BUILT="$(dirname "$0")/build/Build/Products/Release-maccatalyst/PlayTools.framework"
DEST="$HOME/Library/Frameworks/PlayTools.framework"

if [[ ! -d "$BUILT" ]]; then
    echo "找不到建置產物，先執行："
    echo "  cd $(dirname "$0") && FASTLANE=1 xcodebuild -project PlayTools.xcodeproj -scheme PlayTools -configuration Release -destination 'generic/platform=macOS,variant=Mac Catalyst' -derivedDataPath build CODE_SIGNING_ALLOWED=NO"
    exit 1
fi

codesign -f -s - --deep "$BUILT"
[[ -d "$DEST" ]] && chflags -R nouchg "$DEST"
rm -rf "$DEST"
cp -R "$BUILT" "$DEST"
chflags -R uchg "$DEST"
echo "已安裝並鎖定 patch 版 PlayTools：$DEST"

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../client/flutter"
command -v flutter >/dev/null || { echo "Install Flutter SDK first."; exit 1; }
flutter create --platforms=ios .
flutter pub get
flutter build ios --release --no-codesign
echo "iOS build prepared without signing. Xcode signing and Apple entitlements are required."
echo "NOTE: UI shell only; native VPN tunnel is not implemented."

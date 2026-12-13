#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../client/flutter"
command -v flutter >/dev/null || { echo "Install Flutter SDK first."; exit 1; }
flutter create --platforms=macos .
flutter pub get
flutter build macos --release
echo "Output: build/macos/Build/Products/Release"
echo "NOTE: UI shell only; native VPN tunnel is not implemented."

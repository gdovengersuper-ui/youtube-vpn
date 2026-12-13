#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../client/flutter"
command -v flutter >/dev/null || { echo "Install Flutter SDK first."; exit 1; }
flutter create --platforms=linux .
flutter pub get
flutter build linux --release
echo "Output: build/linux/x64/release/bundle"
echo "NOTE: UI shell only; native VPN tunnel is not implemented."

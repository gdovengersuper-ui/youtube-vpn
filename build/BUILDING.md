# Build packages

These scripts generate platform build outputs **only after the required SDKs
are installed**. They do not turn the current UI shell into a functioning VPN.

## Windows
Install Flutter SDK and Visual Studio with the Desktop development with C++
workload. Run `build-windows.bat`.

## Android
Install Flutter SDK, Android Studio, Android SDK and Java. Run
`build-android.bat`. A release APK is produced by Flutter. For Play Store
distribution, configure your own signing key and app signing.

## Linux
Install Flutter and the Linux desktop build dependencies, then run
`./build-linux.sh`.

## macOS
On a Mac with Xcode and Flutter installed, run `./build-macos.sh`.

## iOS
On a Mac with Xcode, valid Apple developer provisioning and required
entitlements, run `./build-ios.sh`. The script uses `--no-codesign`; final
distribution requires signing.

## Why no .exe or .apk is included yet
This build environment does not have Flutter, Android SDK, Xcode, or the
Windows compiler toolchain installed. Also, the repository currently contains
a UI shell only. Native WireGuard tunnel integration has not been implemented.
Providing placeholder files with `.exe` or `.apk` extensions would be misleading
and would not install or connect to a VPN.

# Flutter UI shell

This is a cross-platform Flutter interface shell, not yet a VPN client.

Create platform folders with `flutter create .` from this directory, then run
`flutter run` on a supported development target.

A production client needs native WireGuard tunnel integration:
- Android: VpnService-based integration
- iOS: Network Extension / Packet Tunnel entitlement and provisioning
- Windows: WireGuardNT or a supported WireGuard service integration
- macOS: Network Extension or supported WireGuard integration
- Linux: WireGuard kernel/userspace interface and privileged service

Do not represent the UI's connect state as a real VPN connection until the
native tunnel reports a successful handshake and routes are installed.

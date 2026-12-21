# Violet

A Dopamine-inspired iOS environment interface and Windows companion.

**Status:** Development scaffold with local iOS device identification and safe Windows file inspection. No exploit or payload execution is included. Procursus is not installed by this scaffold.

## Projects
- `ios/Violet/` — SwiftUI app with dashboard, Terminal, Device and Settings tabs.
- `ios/Violet/Sources/Violet/DeviceInfoProvider.swift` — local model, hardware identifier, iOS version and build detection.
- `ios/Violet/Bootstrap/` — guarded Procursus provider contract; not an installer.
- `windows/VioletInjector/` — WPF companion and SHA-256 file metadata inspector.
- `.github/workflows/` — Windows publish and iOS Simulator build validation.

## Build
Open `ios/Violet/Package.swift` in Xcode 16+ (iOS 17+). The iOS workflow validates the package and attempts an iOS Simulator build on GitHub Actions.

Build Windows with:
```powershell
dotnet publish windows/VioletInjector/VioletInjector.csproj -c Release -r win-x64 --self-contained true
```

The Windows companion does not yet detect connected iPhones. USB support is a separate integration task.

Credits: Violet project and interface by David. Attribute exploit/bootstrap authors only after verifying their release.

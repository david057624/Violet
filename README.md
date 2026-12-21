# Violet

A Dopamine-inspired iOS jailbreak interface and Windows companion.

**Status:** UI and integration scaffolding. No exploit or payload execution is included. Procursus is not installed by this scaffold.

## Projects
- `ios/Violet/` — SwiftUI app with dashboard, Terminal, Device and Settings tabs.
- `ios/Violet/Bootstrap/` — guarded Procursus provider contract.
- `windows/VioletInjector/` — WPF companion and safe file metadata inspector.
- `docs/` — architecture and release integration notes.

## Build
Open `ios/Violet/Package.swift` in Xcode 16+ (iOS 17+). Build Windows with `dotnet publish windows/VioletInjector/VioletInjector.csproj -c Release -r win-x64 --self-contained true`.

Credits: Violet project and interface by David. Attribute exploit/bootstrap authors only after verifying their release.
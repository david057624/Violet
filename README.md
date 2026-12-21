# Violet

A Dopamine-inspired iOS environment interface and Windows companion.

**Status:** Development scaffold. The iOS app reads local device information and the Windows companion inspects file metadata. No exploit or payload execution is included. Procursus is not installed by this scaffold.

## Projects
- `ios/Violet/Violet.xcodeproj` — native Xcode iOS app project.
- `ios/Violet/Sources/Violet/` — SwiftUI interface and local device identification.
- `ios/Violet/Bootstrap/` — guarded Procursus provider contract; not an installer.
- `windows/VioletInjector/` — WPF companion and SHA-256 file metadata inspector.
- `.github/workflows/ios-build.yml` — builds an unsigned IPA on GitHub Actions.
- `.github/workflows/windows-build.yml` — Windows companion build.

## Get the IPA
Every push affecting `ios/**` or the iOS workflow starts **Build Violet IPA**. When the run succeeds, open the run under the repository's Actions tab and download the `Violet-unsigned-IPA` artifact.

The IPA is **unsigned**. It is a build artifact, not ready for direct installation. Re-sign it with your own Apple account using a supported sideloading tool such as SideStore or AltStore. No Apple signing certificate or private key is stored in this repository.

## Build locally
Open `ios/Violet/Violet.xcodeproj` in Xcode 16+ and select an iOS device destination. For a local unsigned build, use Release with code signing disabled.

Build Windows with:
```powershell
dotnet publish windows/VioletInjector/VioletInjector.csproj -c Release -r win-x64 --self-contained true
```

The Windows companion does not yet detect connected iPhones. USB support is a separate integration task.

Credits: Violet project and interface by David. Attribute exploit/bootstrap authors only after verifying their release.

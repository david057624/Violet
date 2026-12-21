// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "Violet", platforms: [.iOS(.v17)], products: [.executable(name: "Violet", targets: ["Violet"])], targets: [.executableTarget(name: "Violet", path: "Sources/Violet")])
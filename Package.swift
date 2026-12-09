// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Stella",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS("9.3")],
    products: [.library(name: "libstella", targets: ["libstella"])],
    targets: [
        .binaryTarget(
            name: "libstella",
            url: "https://github.com/Provenance-Emu/Core-Stella/releases/download/v0.1.5/libstella.xcframework.zip",
            checksum: "1fbfdab22e8b2e7756e6d20f165b120b16405d828d4693c315d41ad5f682fd39"
        )
    ]
)

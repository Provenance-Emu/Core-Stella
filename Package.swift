// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Stella",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS("9.3")],
    products: [.library(name: "libstella", targets: ["libstella"])],
    targets: [
        .binaryTarget(
            name: "libstella",
            url: "https://github.com/Provenance-Emu/Core-Stella/releases/download/v0.1.6/libstella.xcframework.zip",
            checksum: "377d291d69921d7663281e561282fc2ff49bb5fe4c341f9c24a1f4ddf760e43d"
        )
    ]
)

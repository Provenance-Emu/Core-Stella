// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Stella",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS("9.3")],
    products: [.library(name: "libstella", targets: ["libstella"])],
    targets: [
        .binaryTarget(
            name: "libstella",
            url: "https://github.com/Provenance-Emu/Core-Stella/releases/download/v0.1.7/libstella.xcframework.zip",
            checksum: "93886f849cee23e023d8e07868c4b3ebc956962839797f9e46a9ca02ebe37892"
        )
    ]
)

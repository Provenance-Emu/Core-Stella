// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Stella",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS("9.3")],
    products: [.library(name: "libstella", targets: ["libstella"])],
    targets: [
        .binaryTarget(
            name: "libstella",
            url: "https://github.com/Provenance-Emu/Core-Stella/releases/download/v0.1.1/libstella.xcframework.zip",
            checksum: "ebcaccdcba5dccecdedb98032f0a0cef451df04f13b094995ebe46d1816f77a5"
        )
    ]
)

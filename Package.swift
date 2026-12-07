// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Core-Stella",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .visionOS(.v1), .watchOS("9.3")],
    products: [.library(name: "libstella", targets: ["libstella"])],
    targets: [
        .binaryTarget(
            name: "libstella",
            url: "https://github.com/Provenance-Emu/Core-Stella/releases/download/v0.1.3/libstella.xcframework.zip",
            checksum: "3e12f87ef9dfde6f58ac3654fd861ff00a47f1fd15a36386e9191c4dd1bd7213"
        )
    ]
)

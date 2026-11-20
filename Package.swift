// swift-tools-version:6.0
import PackageDescription

// A Vulyk module. It is built only inside the Vulyk hub, which places this package
// next to vulyk-kit (../vulyk-kit). For standalone work clone vulyk-kit next to this repo.
let package = Package(
    name: "vulyk-demo",
    defaultLocalization: "uk",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "DemoApp", targets: ["DemoApp"]),
    ],
    dependencies: [
        .package(name: "vulyk-kit", path: "../vulyk-kit"),
    ],
    targets: [
        .target(
            name: "DemoApp",
            dependencies: [.product(name: "VulykKit", package: "vulyk-kit")],
            resources: [.process("Resources")]
        ),
        .testTarget(name: "DemoAppTests", dependencies: ["DemoApp"]),
    ]
)

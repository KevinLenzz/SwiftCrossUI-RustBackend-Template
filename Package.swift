// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "SwiftCrossUI-RustBackend-Template",
    dependencies: [
        .package(
            url: "https://github.com/moreSwift/swift-cross-ui",
            .upToNextMinor(from: "0.5.1")
        ),
    ],
    targets: [
        .systemLibrary(
            name: "CRustBridge",
            path: "Sources/CRustBridge"
        ),
        .executableTarget(
            name: "SwiftCrossUI-RustBackend-Template",
            dependencies: [
                "CRustBridge",
                .product(name: "SwiftCrossUI", package: "swift-cross-ui"),
                .product(name: "DefaultBackend", package: "swift-cross-ui"),
            ],
            swiftSettings: [
                .define("GTK4"),
            ],
            linkerSettings: [
                .unsafeFlags(["-L", "RustBackend/target/debug/", "-lrust_backend"])
            ]
        ),
    ]
)

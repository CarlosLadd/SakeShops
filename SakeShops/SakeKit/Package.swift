// swift-tools-version: 5.10
import PackageDescription

/// `SakeKit` packages the entire feature stack as a set of focused modules.
///
/// Each module is a separate target so that dependencies are enforced by the
/// compiler rather than by convention. The dependency graph flows in one
/// direction only:
///
///     SakeShopsFeature ──▶ SakeDomain ◀── SakeData ──▶ SakeNetworking
///            │                                  │
///            └──▶ SakeDesignSystem              └──▶ SakeDomain
///
/// `SakeDomain` sits at the centre and knows nothing about the outer layers,
/// while the app target (in Xcode) acts as the composition root that wires the
/// concrete implementations together.
let package = Package(
    name: "SakeKit",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(name: "SakeNetworking", targets: ["SakeNetworking"]),
        .library(name: "SakeDomain", targets: ["SakeDomain"]),
        .library(name: "SakeData", targets: ["SakeData"]),
        .library(name: "SakeDesignSystem", targets: ["SakeDesignSystem"]),
        .library(name: "SakeShopsFeature", targets: ["SakeShopsFeature"])
    ],
    targets: [
        // MARK: - Production targets

        .target(
            name: "SakeNetworking"
        ),
        .target(
            name: "SakeDomain"
        ),
        .target(
            name: "SakeData",
            dependencies: ["SakeDomain", "SakeNetworking"],
            resources: [
                .process("Resources/sake_shops.json")
            ]
        ),
        .target(
            name: "SakeDesignSystem"
        ),
        .target(
            name: "SakeShopsFeature",
            dependencies: ["SakeDomain", "SakeDesignSystem"]
        ),

        // MARK: - Test targets

        .testTarget(
            name: "SakeNetworkingTests",
            dependencies: ["SakeNetworking"]
        ),
        .testTarget(
            name: "SakeDataTests",
            dependencies: ["SakeData"]
        ),
        .testTarget(
            name: "SakeDomainTests",
            dependencies: ["SakeDomain"]
        ),
        .testTarget(
            name: "SakeShopsFeatureTests",
            dependencies: ["SakeShopsFeature"]
        )
    ]
)

// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iso-5962",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ISO 5962", targets: ["ISO 5962"]),
        .library(name: "ISO 5962 License Expression", targets: ["ISO 5962 License Expression"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iso", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Base"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ecma-427", branch: "main"),
        .package(url: "https://github.com/rule-codes/version", branch: "main", traits: ["Parser"]),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "ISO 5962 License Expression",
            dependencies: [
                .product(name: "ISO", package: "iso")
            ]
        ),
        .target(
            name: "ISO 5962",
            dependencies: [
                .target(name: "ISO 5962 License Expression"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Byte", package: "byte"),
                .product(name: "ECMA 427", package: "ecma-427"),
                .product(name: "Version", package: "version"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "ISO 5962 License Expression Tests",
            dependencies: [
                .target(name: "ISO 5962 License Expression")
            ],
            path: "Tests/ISO 5962 License Expression Tests"
        ),
        .testTarget(
            name: "ISO 5962 Tests",
            dependencies: [
                .target(name: "ISO 5962"),
                .target(name: "ISO 5962 License Expression"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Byte", package: "byte"),
            ],
            path: "Tests/ISO 5962 Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}

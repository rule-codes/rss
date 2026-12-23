// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "rss",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "RSS", targets: ["RSS"]),
        .library(name: "RSS XML", targets: ["RSS XML"]),
        .library(name: "RSS Foundation Integration", targets: ["RSS Foundation Integration"]),
    ],
    traits: [
        .trait(name: "W3CXML", description: "RSS XML: a channel as a W3C XML element")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-1123", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
    ],
    targets: [
        .target(
            name: "RSS",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .target(
            name: "RSS XML",
            dependencies: [
                .target(name: "RSS"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["W3CXML"])),
                .product(name: "W3C XML", package: "w3c-xml", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["W3CXML"])),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions", condition: .when(traits: ["W3CXML"])),
            ]
        ),
        .target(
            name: "RSS Foundation Integration",
            dependencies: [
                .target(name: "RSS"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 1123 Foundation Integration", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 3986 Foundation Integration", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5322 Foundation Integration", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .testTarget(
            name: "RSS Tests",
            dependencies: [
                .target(name: "RSS"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .testTarget(
            name: "RSS XML Tests",
            dependencies: [
                .target(name: "RSS"),
                .target(name: "RSS XML"),
                .product(name: "W3C XML", package: "w3c-xml", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["W3CXML"])),
            ]
        ),
        .testTarget(
            name: "RSS Foundation Integration Tests",
            dependencies: [
                .target(name: "RSS"),
                .target(name: "RSS Foundation Integration"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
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

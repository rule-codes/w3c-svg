// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "w3c-svg",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "W3C SVG",
            targets: ["W3C SVG"]
        ),
        .library(
            name: "W3C SVG Test Support",
            targets: ["W3C SVG Test Support"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/w3c-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/segment", branch: "main"),
        .package(url: "https://github.com/rule-codes/direction", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/formatter",
            branch: "main",
            traits: ["Number", "Conversions", "Tagged"]
        ),
        .package(
            url: "https://github.com/rule-codes/geometry",
            branch: "main",
            traits: ["Affine"]
        ),
        .package(
            url: "https://github.com/rule-codes/parser",
            branch: "main",
            traits: ["Collection"]
        ),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/numeric", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/collection", branch: "main"),
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main", traits: ["Parser"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
    ],
    targets: [
        .target(
            name: "W3C SVG",
            dependencies: [
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "W3C", package: "w3c-publications"),
                .product(name: "Segment", package: "segment"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "Parser", package: "parser"),
                .product(name: "Numeric", package: "numeric"),
                .product(name: "Product Macro", package: "product"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "ASCII Grammar", package: "ascii"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .target(
            name: "W3C SVG Test Support",
            dependencies: [
                .target(name: "W3C SVG")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "W3C SVG Tests",
            dependencies: [
                .target(name: "W3C SVG"),
                .target(name: "W3C SVG Test Support"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "Collection", package: "collection"),
                .product(name: "Index", package: "index"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Angle", package: "angle"),
                .product(name: "Byte", package: "byte"),
                .product(name: "File System", package: "file-system"),
                .product(name: "File System Test Support", package: "file-system"),
                .product(name: "Process", package: "process"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
                .product(name: "W3C XML", package: "w3c-xml"),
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

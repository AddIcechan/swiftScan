// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "swiftScan",
    platforms: [.iOS(.v8)],
    products: [
        .library(name: "swiftScan", targets: ["swiftScan"])
    ],
    targets: [
        .target(name: "swiftScan", path: "Source")
    ],
    swiftLanguageVersions: [.v5]
)

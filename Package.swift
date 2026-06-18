// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MedTracker",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "MedTracker",
            targets: ["MedTracker"]),
    ],
    targets: [
        .target(
            name: "MedTracker",
            path: "MedTracker"
        )
    ]
)

// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "ZoneCoachAI",
    platforms: [
        .iOS(.v17),
        .watchOS(.v10)
    ],
    products: [
        .library(name: "ZoneCoachAIShared", targets: ["ZoneCoachAIShared"])
    ],
    targets: [
        .target(
            name: "ZoneCoachAIShared",
            path: "Shared"
        ),
        .testTarget(
            name: "ZoneCoachAISharedTests",
            dependencies: ["ZoneCoachAIShared"],
            path: "Tests/ZoneCoachAITests"
        )
    ]
)

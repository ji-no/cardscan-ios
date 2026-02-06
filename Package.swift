// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "CardScan",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "CardScan",
            targets: ["CardScan"]
        )
    ],
    targets: [
        .target(
            name: "CardScan",
            path: "CardScan/CardScan",
            exclude: [
                "Info.plist",
                "Resources/Assets.xcassets",
                "Resources/CardScan.storyboard"
            ],
            resources: [
                .process("Resources"),
                .process("Classes/SSDOcr.mlmodel")
            ]
        )
    ]
)
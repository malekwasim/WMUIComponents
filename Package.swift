// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WMUIComponents",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "WMUIComponents",
            targets: ["WMUIComponents"]
        )
    ],
    targets: [
        .target(
            name: "WMUIComponents",
            path: "WMUIComponents",
            exclude: [
                "AppDelegate.swift",
                "ViewController.swift",
                "Info.plist",
                "Base.lproj",
                "Assets.xcassets"
            ],
            sources: ["Source"],
            resources: [
                .process("Resources")
            ]
        )
    ]
)

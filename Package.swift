// swift-tools-version: 5.7

import PackageDescription

let package = Package(
    name: "FocalSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "FocalSDK", targets: ["FocalSDK", "FocalSDKDependencies"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/apple/swift-protobuf.git",
            from: "1.28.1"
        )
    ],
    targets: [
        .binaryTarget(
            name: "FocalSDK",
            url: "https://github.com/elsammak/sdk-test/releases/download/ios%2Fv1.1.4/FocalSDK.xcframework.zip",
            checksum: "82aaf6ce1c29f486be53da8089c150a3faef525ebdb028f3a9c93ea34fe46751"
        ),
        .target(
            name: "FocalSDKDependencies",
            dependencies: [
                .product(name: "SwiftProtobuf", package: "swift-protobuf")
            ]
        )
    ]
)

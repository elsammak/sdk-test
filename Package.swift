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
            url: "https://github.com/elsammak/sdk-test/releases/download/ios%2Fv1.1.3/FocalSDK.xcframework.zip",
            checksum: "255699465426a25dd5a938f47501151299e93c6669c03858fbad953a50a84818"
        ),
        .target(
            name: "FocalSDKDependencies",
            dependencies: [
                .product(name: "SwiftProtobuf", package: "swift-protobuf")
            ]
        )
    ]
)

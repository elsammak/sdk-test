// swift-tools-version: 5.7

import PackageDescription

let package = Package(
    name: "FocalSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "FocalSDK", targets: ["FocalSDK"])
    ],
    targets: [
        .binaryTarget(
            name: "FocalSDK",
            url: "https://github.com/elsammak/sdk-test/releases/download/ios%2Fv1.1.2/FocalSDK.xcframework.zip",
            checksum: "e5456e6236c5443f8b5661792c52d5b7dcff00434f789883652e61831988150f"
        )
    ]
)

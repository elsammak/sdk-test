// swift-tools-version: 5.9

import PackageDescription

// Swift Package Manager manifest for the focal_fingerprint_sdk Flutter plugin.
// Flutter picks this up automatically when SPM is enabled:
//   flutter config --enable-swift-package-manager
// The CocoaPods path (../focal_fingerprint_sdk.podspec) stays supported for
// projects that have not migrated; both read the same sources under Sources/.
//
// FocalSDK is declared as a local binaryTarget rather than by depending on the
// published FocalSDK Swift package at github.com/elsammak/sdk-test. That repo
// also hosts this plugin's published source, so the plugin package resolves
// from inside an sdk-test working copy — SwiftPM then derives identity
// "sdk-test" for the local package, collides with the remote dependency of the
// same identity, and fails with:
//   no versions of 'sdk-test' match the requirement 1.1.4..<2.0.0
// A binaryTarget has no such identity, so it sidesteps the collision.
//
// FocalSDK links SwiftProtobuf but, being a binary target, cannot declare it.
// The plugin target declares it instead, which satisfies it at link time.
//
// When bumping focalSDKVersion, refresh the checksum:
//   swift package compute-checksum FocalSDK.xcframework.zip
let focalSDKVersion = "1.1.4"
let focalSDKChecksum = "82aaf6ce1c29f486be53da8089c150a3faef525ebdb028f3a9c93ea34fe46751"

let package = Package(
    name: "focal_fingerprint_sdk",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "focal-fingerprint-sdk", targets: ["focal_fingerprint_sdk"])
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-protobuf.git", from: "1.28.1")
    ],
    targets: [
        .binaryTarget(
            name: "FocalSDK",
            url: "https://github.com/elsammak/sdk-test/releases/download/ios%2Fv\(focalSDKVersion)/FocalSDK.xcframework.zip",
            checksum: focalSDKChecksum
        ),
        .target(
            name: "focal_fingerprint_sdk",
            dependencies: [
                "FocalSDK",
                .product(name: "SwiftProtobuf", package: "swift-protobuf")
            ],
            resources: [
                .process("Resources")
            ]
        )
    ]
)

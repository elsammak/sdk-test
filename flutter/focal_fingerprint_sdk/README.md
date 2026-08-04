# focal_fingerprint_sdk

Flutter plugin for Focal device fingerprinting. Wraps the native FocalSDK on iOS
and Android.

## Installation

Add the dependency — that is the whole integration. **No Podfile changes are
required**; the iOS side resolves FocalSDK on its own under both CocoaPods and
Swift Package Manager.

```yaml
dependencies:
  focal_fingerprint_sdk:
    git:
      url: https://github.com/elsammak/sdk-test.git
      ref: flutter/v1.1.1
      path: flutter/focal_fingerprint_sdk
```

### iOS requirement: minimum deployment target 15.0

FocalSDK requires iOS 15.0. Flutter's app template still defaults to 13.0, so
raise it in your app or the build fails:

- `ios/Podfile` → `platform :ios, '15.0'`
- `ios/Runner.xcodeproj` → `IPHONEOS_DEPLOYMENT_TARGET = 15.0` for every
  configuration (Debug, Release, Profile)

Under Swift Package Manager the failure is explicit:

```
To fix this error, increase your app's minimum platform version from 13.0 to at
least 15.0 or remove the focal-fingerprint-sdk dependency.
```

### Build systems

Both iOS build systems are supported and share one copy of the Swift sources
under `ios/focal_fingerprint_sdk/Sources/`:

| System | Manifest | How FocalSDK is obtained |
|---|---|---|
| CocoaPods | `ios/focal_fingerprint_sdk.podspec` | podspec downloads `FocalSDK.xcframework.zip` at `pod install` and vendors it |
| Swift Package Manager | `ios/focal_fingerprint_sdk/Package.swift` | `.binaryTarget` pointing at the same release asset |

Swift Package Manager is opt-in per machine:

```sh
flutter config --enable-swift-package-manager
```

Verified against Flutter 3.44.8 for device and simulator in both modes.

## Getting Started

For help with Flutter development, see the
[online documentation](https://docs.flutter.dev).

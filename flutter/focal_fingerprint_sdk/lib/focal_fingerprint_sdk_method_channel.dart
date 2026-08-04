import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'focal_fingerprint_sdk_platform_interface.dart';

/// An implementation of [FocalFingerprintSdkPlatform] that uses method channels.
class MethodChannelFocalFingerprintSdk extends FocalFingerprintSdkPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('focal_fingerprint_sdk');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}

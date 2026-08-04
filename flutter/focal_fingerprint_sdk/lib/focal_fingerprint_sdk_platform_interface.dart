import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'focal_fingerprint_sdk_method_channel.dart';

abstract class FocalFingerprintSdkPlatform extends PlatformInterface {
  /// Constructs a FocalFingerprintSdkPlatform.
  FocalFingerprintSdkPlatform() : super(token: _token);

  static final Object _token = Object();

  static FocalFingerprintSdkPlatform _instance = MethodChannelFocalFingerprintSdk();

  /// The default instance of [FocalFingerprintSdkPlatform] to use.
  ///
  /// Defaults to [MethodChannelFocalFingerprintSdk].
  static FocalFingerprintSdkPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FocalFingerprintSdkPlatform] when
  /// they register themselves.
  static set instance(FocalFingerprintSdkPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}

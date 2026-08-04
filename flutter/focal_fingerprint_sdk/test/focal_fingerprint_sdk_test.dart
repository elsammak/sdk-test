import 'package:flutter_test/flutter_test.dart';
import 'package:focal_fingerprint_sdk/focal_fingerprint_sdk.dart';
import 'package:focal_fingerprint_sdk/focal_fingerprint_sdk_platform_interface.dart';
import 'package:focal_fingerprint_sdk/focal_fingerprint_sdk_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFocalFingerprintSdkPlatform
    with MockPlatformInterfaceMixin
    implements FocalFingerprintSdkPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FocalFingerprintSdkPlatform initialPlatform = FocalFingerprintSdkPlatform.instance;

  test('$MethodChannelFocalFingerprintSdk is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFocalFingerprintSdk>());
  });

  test('getPlatformVersion', () async {
    FocalFingerprintSdk focalFingerprintSdkPlugin = FocalFingerprintSdk();
    MockFocalFingerprintSdkPlatform fakePlatform = MockFocalFingerprintSdkPlatform();
    FocalFingerprintSdkPlatform.instance = fakePlatform;

    expect(await focalFingerprintSdkPlugin.getPlatformVersion(), '42');
  });
}

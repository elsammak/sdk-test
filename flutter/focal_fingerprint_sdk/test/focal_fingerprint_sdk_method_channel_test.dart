import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focal_fingerprint_sdk/focal_fingerprint_sdk_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelFocalFingerprintSdk platform = MethodChannelFocalFingerprintSdk();
  const MethodChannel channel = MethodChannel('focal_fingerprint_sdk');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '42';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });
}

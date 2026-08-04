import 'dart:async';
import 'package:flutter/services.dart';
import 'package:focal_fingerprint_sdk/focal_sDK_response.dart';
import 'package:focal_fingerprint_sdk/focal_fingerprint_config.dart';

class FocalFingerprintSDK {
  static const MethodChannel _channel = MethodChannel('focal_fingerprint_sdk');

  static Future<FocalSDKResponse> getFingerprint(
    String authAPI, {
    FocalFingerprintConfig? config,
  }) async {
    try {
      final Map<String, dynamic> arguments = {
        "authAPI": authAPI,
      };

      // Add configuration if provided
      if (config != null) {
        arguments["config"] = config.toMap();
      }

      final Map<dynamic, dynamic> result = await _channel.invokeMethod(
        'getFingerprint',
        arguments,
      );
      return FocalSDKResponse.fromMap(result);
    } on PlatformException catch (e) {
      throw "Failed to get fingerprint: '${e.message}'.";
    }
  }
}

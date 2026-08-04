import 'package:flutter/material.dart';
import 'package:focal_fingerprint_sdk/focal_fingerprint_config.dart';
import 'package:focal_fingerprint_sdk/focal_fingerprint_sdk.dart';
import 'package:focal_fingerprint_sdk/focal_sDK_response.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _fingerprint = "Press the button to get fingerprint";
  static const authAPI = "pk_nKJQ5yq6dNvJNvIRHHaqUDimwBwsr2JqzAYrziUlfHk";
  //"pk_T1swazDTiau6GaiVujg89NwleIvSWijS8yjzazStMCt"; //"pk_Y9XJihEPhXQU6RuZGysrmp1qTgFPPfInR8ygS4VOLOn";

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await requestPermissions();
  }

  Future<void> requestPermissions() async {
    await [
      Permission.location,
      Permission.contacts,
      Permission.phone,
      Permission.storage,
      Permission.notification,
    ].request();
  }

  Future<void> _getFingerprint() async {
    final config = FocalFingerprintConfig();

    FocalSDKResponse fingerprintResponse =
        await FocalFingerprintSDK.getFingerprint(authAPI, config: config);
    setState(() {
      _fingerprint =
          fingerprintResponse.fingerprintID ?? "No fingerprint ID found";
      print("Fingerprint : ${fingerprintResponse.payload}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Fingerprint SDK Test")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_fingerprint, textAlign: TextAlign.center),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _getFingerprint,
                child: Text("Get Fingerprint"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

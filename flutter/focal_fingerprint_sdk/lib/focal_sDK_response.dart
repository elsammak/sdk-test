class FocalSDKResponse {
  final String? fingerprintID;
  final String? token;
  final Map<String, String>? payload;

  FocalSDKResponse({this.fingerprintID, this.token, this.payload});

  factory FocalSDKResponse.fromMap(Map<dynamic, dynamic> map) {
    final dynamic payloadRaw = map["payload"];
    Map<String, String>? payload;

    if (payloadRaw != null && payloadRaw != "") {
      payload = Map<String, String>.from(
        (payloadRaw as Map).map(
          (key, value) => MapEntry(key.toString(), value?.toString() ?? ""),
        ),
      );
    }

    return FocalSDKResponse(
      fingerprintID: map["fingerprintID"],
      token: map["token"],
      payload: payload,
    );
  }
}

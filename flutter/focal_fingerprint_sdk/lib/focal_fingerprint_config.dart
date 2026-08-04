/// Configuration class for controlling which signals to collect
///
/// This class allows you to enable or disable specific signal collection features
/// for both iOS and Android platforms.
class FocalFingerprintConfig {
  // Android-specific signals
  final bool installedAppEnable;
  final bool userInstalledAppEnable;
  final bool idfaSignalEnable;
  final bool idfvSignalEnable;
  final bool accountsSignalEnable;
  final bool androidIdSignalEnable;
  final bool autoTimeZoneSignalEnable;
  final bool buildIdSignalEnable;
  final bool carrierNamesSignalEnable;
  final bool colorThemeSignalEnable;
  final bool contactsSignalEnabledSignalEnable;
  final bool deviceCountrySignalEnable;
  final bool deviceLangSignalEnable;
  final bool deviceNameSignalEnable;
  final bool deviceTimeZoneSignalEnable;
  final bool drmIdSignalEnable;
  final bool fontsSignalEnable;
  final bool gsfIdSignalEnable;
  final bool installedKeyboardsSignalEnable;
  final bool isEmulatorSignalEnable;
  final bool isClonedSignalEnable;
  final bool isAutomationToolDetected;
  final bool isRootedSignalEnable;
  final bool isFirstInstallSignalEnable;
  final bool firstInstallTimestampSignalEnable;
  final bool kernelNameSignalEnable;
  final bool kernelVersionSignalEnable;
  final bool screenInfoEnable;
  final bool wifiNameSignalEnable;
  final bool networkConfigSignalEnable;
  final bool enableRotation;
  final bool location;
  final bool vpnSignalEnabled;
  final bool proxySignalEnabled;
  final bool fridaSignalEnabled;
  final bool screenCaptureSignalEnabled;
  final bool screenRecordSignalEnabled;
  final bool screenMirrorSignalEnabled;
  final bool activeCallSignalEnabled;
  final bool canvasHashSignalEnabled;
  final bool webglHashSignalEnabled;
  final bool batteryLevelSignalEnabled;
  final bool batteryChargingStatusSignalEnabled;
  final bool batteryChargingSourceSignalEnabled;
  final bool batteryLowPowerSignalEnabled;
  final bool batteryCycleCountSignalEnabled;
  final bool talkBackSignalEnabled;

  // iOS-specific signals
  final bool deviceCountryEnabled;
  final bool deviceModelEnabled;
  final bool deviceLanguageEnabled;
  final bool isJailBrokenEnabled;
  final bool fontsEnabled;
  final bool timezoneEnabled;
  final bool iapEnabled;
  final bool iCloudAccountEnabled;
  final bool autoTimezoneEnabled;
  final bool voiceOverEnabled;
  final bool networkConfigEnabled;
  final bool colorThemeEnabled;
  final bool manufacturarEnabled;
  final bool monoEnabled;
  final bool contactNamesEnabled;
  final bool deviceNameEnabled;
  final bool kernelVersionEnabled;
  final bool installedKeyboardsEnabled;
  final bool voipEnabled;
  final bool wifiNameEnabled;
  final bool isSimulatorEnabled;
  final bool idfaEnabled;
  final bool apnsEnabled;
  final bool isCapturedEnabled;
  final bool isRecordingEnabled;
  final bool isMirroringEnabled;
  final bool isLocationEnabled;
  final bool isKernelArchEnabled;
  final bool isUsingVPNEnabled;
  final bool isFirstInstallEnabled;
  final bool firstInstallTimestampEnabled;
  final bool isProxyEnabled;
  final bool isFridaEnabled;
  final bool isActiveCallEnabled;
  final bool isCanvasHashEnabled;
  final bool isWebGLHashEnabled;
  final bool isBatteryLevelEnabled;
  final bool isBatteryChargingStatusEnabled;
  final bool isBatteryLowPowerEnabled;
  final bool isOrientationStatusEnabled;

  const FocalFingerprintConfig({
    // Android signals - default to true
    this.installedAppEnable = true,
    this.userInstalledAppEnable = true,
    this.idfaSignalEnable = true,
    this.idfvSignalEnable = true,
    this.accountsSignalEnable = true,
    this.androidIdSignalEnable = true,
    this.autoTimeZoneSignalEnable = true,
    this.buildIdSignalEnable = true,
    this.carrierNamesSignalEnable = true,
    this.colorThemeSignalEnable = true,
    this.contactsSignalEnabledSignalEnable = true,
    this.deviceCountrySignalEnable = true,
    this.deviceLangSignalEnable = true,
    this.deviceNameSignalEnable = true,
    this.deviceTimeZoneSignalEnable = true,
    this.drmIdSignalEnable = true,
    this.fontsSignalEnable = true,
    this.gsfIdSignalEnable = true,
    this.installedKeyboardsSignalEnable = true,
    this.isEmulatorSignalEnable = true,
    this.isClonedSignalEnable = true,
    this.isAutomationToolDetected = true,
    this.isRootedSignalEnable = true,
    this.isFirstInstallSignalEnable = true,
    this.firstInstallTimestampSignalEnable = true,
    this.kernelNameSignalEnable = true,
    this.kernelVersionSignalEnable = true,
    this.screenInfoEnable = true,
    this.wifiNameSignalEnable = true,
    this.networkConfigSignalEnable = true,
    this.enableRotation = true,
    this.location = true,
    this.vpnSignalEnabled = true,
    this.proxySignalEnabled = true,
    this.fridaSignalEnabled = true,
    this.screenCaptureSignalEnabled = true,
    this.screenRecordSignalEnabled = true,
    this.screenMirrorSignalEnabled = true,
    this.activeCallSignalEnabled = true,
    this.canvasHashSignalEnabled = true,
    this.webglHashSignalEnabled = true,
    this.batteryLevelSignalEnabled = true,
    this.batteryChargingStatusSignalEnabled = true,
    this.batteryChargingSourceSignalEnabled = true,
    this.batteryLowPowerSignalEnabled = true,
    this.batteryCycleCountSignalEnabled = true,
    this.talkBackSignalEnabled = true,
    // iOS signals - default to true
    this.deviceCountryEnabled = true,
    this.deviceModelEnabled = true,
    this.deviceLanguageEnabled = true,
    this.isJailBrokenEnabled = true,
    this.fontsEnabled = true,
    this.timezoneEnabled = true,
    this.iapEnabled = true,
    this.iCloudAccountEnabled = true,
    this.autoTimezoneEnabled = true,
    this.voiceOverEnabled = true,
    this.networkConfigEnabled = true,
    this.colorThemeEnabled = true,
    this.manufacturarEnabled = true,
    this.monoEnabled = true,
    this.contactNamesEnabled = true,
    this.deviceNameEnabled = true,
    this.kernelVersionEnabled = true,
    this.installedKeyboardsEnabled = true,
    this.voipEnabled = true,
    this.wifiNameEnabled = true,
    this.isSimulatorEnabled = true,
    this.idfaEnabled = true,
    this.apnsEnabled = true,
    this.isCapturedEnabled = true,
    this.isRecordingEnabled = true,
    this.isMirroringEnabled = true,
    this.isLocationEnabled = true,
    this.isKernelArchEnabled = true,
    this.isUsingVPNEnabled = true,
    this.isFirstInstallEnabled = true,
    this.firstInstallTimestampEnabled = true,
    this.isProxyEnabled = true,
    this.isFridaEnabled = true,
    this.isActiveCallEnabled = true,
    this.isCanvasHashEnabled = true,
    this.isWebGLHashEnabled = true,
    this.isBatteryLevelEnabled = true,
    this.isBatteryChargingStatusEnabled = true,
    this.isBatteryLowPowerEnabled = true,
    this.isOrientationStatusEnabled = true,
  });

  /// Converts the configuration to a Map for platform channel communication
  Map<String, dynamic> toMap() {
    return {
      // Android signals
      'installedAppEnable': installedAppEnable,
      'userInstalledAppEnable': userInstalledAppEnable,
      'idfaSignalEnable': idfaSignalEnable,
      'idfvSignalEnable': idfvSignalEnable,
      'accountsSignalEnable': accountsSignalEnable,
      'androidIdSignalEnable': androidIdSignalEnable,
      'autoTimeZoneSignalEnable': autoTimeZoneSignalEnable,
      'buildIdSignalEnable': buildIdSignalEnable,
      'carrierNamesSignalEnable': carrierNamesSignalEnable,
      'colorThemeSignalEnable': colorThemeSignalEnable,
      'contactsSignalEnabledSignalEnable': contactsSignalEnabledSignalEnable,
      'deviceCountrySignalEnable': deviceCountrySignalEnable,
      'deviceLangSignalEnable': deviceLangSignalEnable,
      'deviceNameSignalEnable': deviceNameSignalEnable,
      'deviceTimeZoneSignalEnable': deviceTimeZoneSignalEnable,
      'drmIdSignalEnable': drmIdSignalEnable,
      'fontsSignalEnable': fontsSignalEnable,
      'gsfIdSignalEnable': gsfIdSignalEnable,
      'installedKeyboardsSignalEnable': installedKeyboardsSignalEnable,
      'isEmulatorSignalEnable': isEmulatorSignalEnable,
      'isClonedSignalEnable': isClonedSignalEnable,
      'isAutomationToolDetected': isAutomationToolDetected,
      'isRootedSignalEnable': isRootedSignalEnable,
      'isFirstInstallSignalEnable': isFirstInstallSignalEnable,
      'firstInstallTimestampSignalEnable': firstInstallTimestampSignalEnable,
      'kernelNameSignalEnable': kernelNameSignalEnable,
      'kernelVersionSignalEnable': kernelVersionSignalEnable,
      'screenInfoEnable': screenInfoEnable,
      'wifiNameSignalEnable': wifiNameSignalEnable,
      'networkConfigSignalEnable': networkConfigSignalEnable,
      'enableRotation': enableRotation,
      'location': location,
      'vpnSignalEnabled': vpnSignalEnabled,
      'proxySignalEnabled': proxySignalEnabled,
      'fridaSignalEnabled': fridaSignalEnabled,
      'screenCaptureSignalEnabled': screenCaptureSignalEnabled,
      'screenRecordSignalEnabled': screenRecordSignalEnabled,
      'screenMirrorSignalEnabled': screenMirrorSignalEnabled,
      'activeCallSignalEnabled': activeCallSignalEnabled,
      'canvasHashSignalEnabled': canvasHashSignalEnabled,
      'webglHashSignalEnabled': webglHashSignalEnabled,
      'batteryLevelSignalEnabled': batteryLevelSignalEnabled,
      'batteryChargingStatusSignalEnabled': batteryChargingStatusSignalEnabled,
      'batteryChargingSourceSignalEnabled': batteryChargingSourceSignalEnabled,
      'batteryLowPowerSignalEnabled': batteryLowPowerSignalEnabled,
      'batteryCycleCountSignalEnabled': batteryCycleCountSignalEnabled,
      'talkBackSignalEnabled': talkBackSignalEnabled,
      // iOS signals
      'deviceCountryEnabled': deviceCountryEnabled,
      'deviceModelEnabled': deviceModelEnabled,
      'deviceLanguageEnabled': deviceLanguageEnabled,
      'isJailBrokenEnabled': isJailBrokenEnabled,
      'fontsEnabled': fontsEnabled,
      'timezoneEnabled': timezoneEnabled,
      'iapEnabled': iapEnabled,
      'iCloudAccountEnabled': iCloudAccountEnabled,
      'autoTimezoneEnabled': autoTimezoneEnabled,
      'voiceOverEnabled': voiceOverEnabled,
      'networkConfigEnabled': networkConfigEnabled,
      'colorThemeEnabled': colorThemeEnabled,
      'manufacturarEnabled': manufacturarEnabled,
      'monoEnabled': monoEnabled,
      'contactNamesEnabled': contactNamesEnabled,
      'deviceNameEnabled': deviceNameEnabled,
      'kernelVersionEnabled': kernelVersionEnabled,
      'installedKeyboardsEnabled': installedKeyboardsEnabled,
      'voipEnabled': voipEnabled,
      'wifiNameEnabled': wifiNameEnabled,
      'isSimulatorEnabled': isSimulatorEnabled,
      'idfaEnabled': idfaEnabled,
      'apnsEnabled': apnsEnabled,
      'isCapturedEnabled': isCapturedEnabled,
      'isRecordingEnabled': isRecordingEnabled,
      'isMirroringEnabled': isMirroringEnabled,
      'isLocationEnabled': isLocationEnabled,
      'isKernelArchEnabled': isKernelArchEnabled,
      'isUsingVPNEnabled': isUsingVPNEnabled,
      'isFirstInstallEnabled': isFirstInstallEnabled,
      'firstInstallTimestampEnabled': firstInstallTimestampEnabled,
      'isProxyEnabled': isProxyEnabled,
      'isFridaEnabled': isFridaEnabled,
      'isActiveCallEnabled': isActiveCallEnabled,
      'isCanvasHashEnabled': isCanvasHashEnabled,
      'isWebGLHashEnabled': isWebGLHashEnabled,
      'isBatteryLevelEnabled': isBatteryLevelEnabled,
      'isBatteryChargingStatusEnabled': isBatteryChargingStatusEnabled,
      'isBatteryLowPowerEnabled': isBatteryLowPowerEnabled,
      'isOrientationStatusEnabled': isOrientationStatusEnabled,
    };
  }
}

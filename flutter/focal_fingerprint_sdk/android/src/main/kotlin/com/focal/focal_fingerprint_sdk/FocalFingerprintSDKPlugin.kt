package com.focal.focal_fingerprint_sdk

import android.content.Context
import androidx.annotation.NonNull
import androidx.lifecycle.LifecycleOwner
import androidx.lifecycle.lifecycleScope
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import com.mozn.fingerprintsdk.data.model.MoznConfiguration
import com.mozn.fingerprintsdk.manager.FingerPrinter
import com.mozn.fingerprintsdk.data.errorhandler.MoznGeneralResult
import android.util.Log
import com.mozn.fingerprintsdk.data.model.PutFingerprintAndroidRequestV2

class FocalFingerprintSDKPlugin: FlutterPlugin, MethodChannel.MethodCallHandler, ActivityAware {

    private lateinit var channel: MethodChannel
    private lateinit var applicationContext: Context
    private var lifecycleOwner: LifecycleOwner? = null  // ✅ For lifecycleScope

    override fun onAttachedToEngine(@NonNull flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "focal_fingerprint_sdk")
        channel.setMethodCallHandler(this)
        applicationContext = flutterPluginBinding.applicationContext
    }

    override fun onMethodCall(@NonNull call: MethodCall, @NonNull result: MethodChannel.Result) {
        if (call.method == "getFingerprint") {
            val authAPI = call.argument<String>("authAPI") ?: ""
            val configMap = call.argument<Map<String, Any>>("config")

            if (authAPI.isNotEmpty()) {
                lifecycleOwner?.lifecycleScope?.launch {
                    try {
                        val configuration = parseConfiguration(configMap)
                        val fingerprint = fetchFingerprint(authAPI, configuration)
                        result.success(fingerprint)
                    } catch (e: Exception) {
                        result.error("SDK_ERROR", e.localizedMessage, null)
                    }
                } ?: result.error("LIFECYCLE_ERROR", "LifecycleOwner is null", null)
            } else {
                result.error("INVALID_ARGUMENT", "authAPI is missing", null)
            }
        } else {
            result.notImplemented()
        }
    }

    private fun parseConfiguration(configMap: Map<String, Any>?): MoznConfiguration {
        val config = MoznConfiguration()

        configMap?.let { map ->
            // Parse each configuration option from the map
            (map["installedAppEnable"] as? Boolean)?.let { config.installedAppEnable = it }
            (map["userInstalledAppEnable"] as? Boolean)?.let { config.userInstalledAppEnable = it }
            (map["idfaSignalEnable"] as? Boolean)?.let { config.IDFASignalEnable = it }
            (map["idfvSignalEnable"] as? Boolean)?.let { config.IDFVSignalEnable = it }
            (map["accountsSignalEnable"] as? Boolean)?.let { config.accountsSignalEnable = it }
            (map["androidIdSignalEnable"] as? Boolean)?.let { config.androidIdSignalEnable = it }
            (map["autoTimeZoneSignalEnable"] as? Boolean)?.let { config.autoTimeZoneSignalEnable = it }
            (map["buildIdSignalEnable"] as? Boolean)?.let { config.buildIdSignalEnable = it }
            (map["carrierNamesSignalEnable"] as? Boolean)?.let { config.carrierNamesSignalEnable = it }
            (map["colorThemeSignalEnable"] as? Boolean)?.let { config.colorThemeSignalEnable = it }
            (map["contactsSignalEnabledSignalEnable"] as? Boolean)?.let { config.contactsSignalEnabledSignalEnable = it }
            (map["deviceCountrySignalEnable"] as? Boolean)?.let { config.deviceCountrySignalEnable = it }
            (map["deviceLangSignalEnable"] as? Boolean)?.let { config.deviceLangSignalEnable = it }
            (map["deviceNameSignalEnable"] as? Boolean)?.let { config.deviceNameSignalEnable = it }
            (map["deviceTimeZoneSignalEnable"] as? Boolean)?.let { config.deviceTimeZoneSignalEnable = it }
            (map["drmIdSignalEnable"] as? Boolean)?.let { config.drmIdSignalEnable = it }
            (map["fontsSignalEnable"] as? Boolean)?.let { config.fontsSignalEnable = it }
            (map["gsfIdSignalEnable"] as? Boolean)?.let { config.gsfIdSignalEnable = it }
            (map["installedKeyboardsSignalEnable"] as? Boolean)?.let { config.installedKeyboardsSignalEnable = it }
            (map["isEmulatorSignalEnable"] as? Boolean)?.let { config.isEmulatorSignalEnable = it }
            (map["isClonedSignalEnable"] as? Boolean)?.let { config.isClonedSignalEnable = it }
            (map["isAutomationToolDetected"] as? Boolean)?.let { config.isAutomationToolDetected = it }
            (map["isRootedSignalEnable"] as? Boolean)?.let { config.isRootedSignalEnable = it }
            (map["isFirstInstallSignalEnable"] as? Boolean)?.let { config.isFirstInstallSignalEnable = it }
            (map["firstInstallTimestampSignalEnable"] as? Boolean)?.let { config.firstInstallTimestampSignalEnable = it }
            (map["kernelNameSignalEnable"] as? Boolean)?.let { config.kernelNameSignalEnable = it }
            (map["kernelVersionSignalEnable"] as? Boolean)?.let { config.kernelVersionSignalEnable = it }
            (map["screenInfoEnable"] as? Boolean)?.let { config.screenInfoEnable = it }
            (map["wifiNameSignalEnable"] as? Boolean)?.let { config.wifiNameSignalEnable = it }
            (map["networkConfigSignalEnable"] as? Boolean)?.let { config.networkConfigSignalEnable = it }
            (map["enableRotation"] as? Boolean)?.let { config.enableRotation = it }
            (map["location"] as? Boolean)?.let { config.location = it }
            (map["vpnSignalEnabled"] as? Boolean)?.let { config.vpnSignalEnabled = it }
            (map["proxySignalEnabled"] as? Boolean)?.let { config.proxySignalEnabled = it }
            (map["fridaSignalEnabled"] as? Boolean)?.let { config.fridaSignalEnabled = it }
            (map["screenCaptureSignalEnabled"] as? Boolean)?.let { config.screenCaptureSignalEnabled = it }
            (map["screenRecordSignalEnabled"] as? Boolean)?.let { config.screenRecordSignalEnabled = it }
            (map["screenMirrorSignalEnabled"] as? Boolean)?.let { config.screenMirrorSignalEnabled = it }
            (map["activeCallSignalEnabled"] as? Boolean)?.let { config.activeCallSignalEnabled = it }
            (map["canvasHashSignalEnabled"] as? Boolean)?.let { config.canvasHashSignalEnabled = it }
            (map["webglHashSignalEnabled"] as? Boolean)?.let { config.webglHashSignalEnabled = it }
            (map["batteryLevelSignalEnabled"] as? Boolean)?.let { config.batteryLevelSignalEnabled = it }
            (map["batteryChargingStatusSignalEnabled"] as? Boolean)?.let { config.batteryChargingStatusSignalEnabled = it }
            (map["batteryChargingSourceSignalEnabled"] as? Boolean)?.let { config.batteryChargingSourceSignalEnabled = it }
            (map["batteryLowPowerSignalEnabled"] as? Boolean)?.let { config.batteryLowPowerSignalEnabled = it }
            (map["batteryCycleCountSignalEnabled"] as? Boolean)?.let { config.batteryCycleCountSignalEnabled = it }
            (map["talkBackSignalEnabled"] as? Boolean)?.let { config.talkBackSignalEnabled = it }
        }

        return config
    }

    private suspend fun fetchFingerprint(authAPI: String, configuration: MoznConfiguration): Map<String, Any?> {
        return withContext(Dispatchers.Main) {
            try {
                FingerPrinter.initialize(applicationContext)
                val response = FingerPrinter.getInstance(authAPI, configuration)
                

                if (response is MoznGeneralResult.MoznResultSuccess) {
                    val triple = response.data
//                     Log.d("FocalFingerprintSDK", "First: ${triple?.first}")
//                     Log.d("FocalFingerprintSDK", "Second: ${triple?.second}")
                   //  Log.d("FocalFingerprintSDK", "Third: ${triple?.third}")

                    val fingerprintResponse = triple?.third
                                        
                    val fingerprintID = fingerprintResponse?.fingerprintID
                    val token = fingerprintResponse?.token

                    val processedPayload = fingerprintResponse?.payload?.toMutableMap() ?: mutableMapOf()

                  //  Log.d("FocalFingerprintSDK", "processedPayload: ${processedPayload}")

                    (fingerprintResponse?.payload?.get("location")
                            as? PutFingerprintAndroidRequestV2.AndroidSignalsV2.FingerLocation
                            )?.let { location ->
                            processedPayload["location"] = mapOf(
                                "latitude" to location.latitude,
                                "longitude" to location.longitude
                            )
                        }

                    (fingerprintResponse?.payload?.get("screenInfo")
                            as? PutFingerprintAndroidRequestV2.AndroidSignalsV2.ScreenInfo
                            )?.let { screenInfo ->
                            processedPayload["screenInfo"] = mapOf(
                                "height" to screenInfo.height,
                                "width" to screenInfo.width,
                                "totalPixelCount" to screenInfo.totalPixelCount
                            )
                        }


                    (fingerprintResponse?.payload?.get("accounts")
                            as? List<PutFingerprintAndroidRequestV2.AndroidSignalsV2.RouterAccountModel>
                            )?.let { accounts ->
                            processedPayload["accounts"] = accounts.map { it.toMap() }
                        }

                    return@withContext mapOf(
                        "fingerprintID" to fingerprintID,
                        "token" to token,
                        "payload" to processedPayload
                    )
                } else {
                    return@withContext mapOf(
                        "fingerprintID" to "",
                        "token" to "",
                        "payload" to ""
                    )
                }

            } catch (e: Exception) {
                throw e
            }
        }
    }


    override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    // ✅ Implement ActivityAware to Get LifecycleOwner for Coroutines
    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        lifecycleOwner = binding.activity as LifecycleOwner
    }

    override fun onDetachedFromActivity() {
        lifecycleOwner = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        lifecycleOwner = binding.activity as LifecycleOwner
    }

    override fun onDetachedFromActivityForConfigChanges() {
        lifecycleOwner = null
    }
}

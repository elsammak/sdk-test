import Flutter
import UIKit
import FocalSDK

public class FocalFingerprintSDKPlugin: NSObject, FlutterPlugin {

    private var configurations: SignalsConfiguration!
    private var client: Fingerprinter?

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "focal_fingerprint_sdk", binaryMessenger: registrar.messenger())
        let instance = FocalFingerprintSDKPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)

        // print("✅ FocalFingerprintSDKPlugin successfully registered!")
    }

    override init() {
        super.init()
        Task { @MainActor in
            self.configurations = SignalsConfiguration()
        }
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        // print("📢 Method call received: \(call.method)")

        if call.method == "getFingerprint" {
            guard let args = call.arguments as? [String: Any],
                  let authAPI = args["authAPI"] as? String else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Missing authAPI parameter", details: nil))
                return
            }

            // Parse configuration if provided
            if let configMap = args["config"] as? [String: Any] {
                Task { @MainActor in
                    self.configurations = self.parseConfiguration(from: configMap)
                }
            }

            if #available(iOS 13.0, *) {
                Task {
                    do {
                        let fingerprint = try await self.getFingerPrint(for: authAPI)
                        result(fingerprint)
                    } catch {
                        result(FlutterError(code: "FINGERPRINT_ERROR", message: error.localizedDescription, details: nil))
                    }
                }
            } else {
                result(FlutterError(code: "UNSUPPORTED_VERSION", message: "iOS 13.0+ required", details: nil))
            }
        } else {
            result(FlutterMethodNotImplemented)
        }
    }

    @MainActor
    private func parseConfiguration(from configMap: [String: Any]) -> SignalsConfiguration {
        var config = SignalsConfiguration()

        // Parse each configuration option from the map
        for (key, value) in configMap {
            guard let boolValue = value as? Bool else { continue }

            // Use the keyPathDict to dynamically set values
            if let keyPath = SignalsConfiguration.keyPathDict[key] as? WritableKeyPath<SignalsConfiguration, Bool> {
                config[keyPath: keyPath] = boolValue
            }
        }

        return config
    }

    private func getFingerPrint(for authAPI: String) async throws -> [String: Any] {
        guard let configurations = self.configurations else {
            throw NSError(domain: "FocalFingerprintSDKPlugin", code: 500, userInfo: [NSLocalizedDescriptionKey: "SignalsConfiguration not initialized"])
        }

        client = await Fingerprinter.getInstance(
            apiKey: authAPI,
            signalsConfiguration: configurations
        )

        guard let response = try await client?.getFingerprintDetails() as? any FingerprintResponseProtocol else {
            throw NSError(domain: "FocalFingerprintSDKPlugin", code: 500, userInfo: [NSLocalizedDescriptionKey: "Invalid SDK response"])
        }

        // print("📊 Fingerprint response received: \(response)")

        var result: [String: Any] = [
            "fingerprintID": response.fingerprintID
        ]

        result["token"] = response.token

        result["payload"] = response.payload

    return result
}

}

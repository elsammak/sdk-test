import Flutter
import UIKit
import AppTrackingTransparency
import AdSupport
import CoreLocation

let locationManager = CLLocationManager()

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
      requestLocation()
      requestPushNotificationPermissions()
      
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
    

    override func applicationDidBecomeActive(_ application: UIApplication) {
        requestTrackingPermission()
    }
    
    func requestLocation() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func requestPushNotificationPermissions() {
        // Get the notification center instance
        let notificationCenter = UNUserNotificationCenter.current()
        
        // Request authorization
        notificationCenter.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                print("Push notification permission granted")
                DispatchQueue.main.async {
                    // Register with APNs
                    UIApplication.shared.registerForRemoteNotifications()
                }
            } else {
                print("Push notification permission denied: \(String(describing: error))")
            }
        }
    }
    
    
    func requestTrackingPermission() {
        // Check if the ATT authorization is available (iOS 14 and above)
        // Note: This will be automatically declined if the user has disabled Allow Apps to Request To Track
        // See https://support.apple.com/en-gb/guide/iphone/iph4f4cbd242/ios
        if #available(iOS 14, *) {
            ATTrackingManager.requestTrackingAuthorization { status in
                switch status {
                case .authorized:
                    print("Tracking authorized")
                    // Proceed with tracking or fetching advertising data
                case .denied:
                    print("Tracking denied")
                case .notDetermined:
                    print("Tracking not determined")
                case .restricted:
                    print("Tracking restricted")
                @unknown default:
                    print("Unknown tracking status")
                }
            }
        } else {
            // Fallback for iOS versions below 14
            print("Tracking authorization not available")
        }
    }
}

//
//  AppDelegate.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 20/09/24.
//

import UIKit
import IQKeyboardManagerSwift
import GoogleMaps
import GooglePlaces
import Firebase
import FirebaseMessaging
import UserNotifications
import FirebaseCrashlytics

@main
class AppDelegate: UIResponder, UIApplicationDelegate,MessagingDelegate,UNUserNotificationCenterDelegate {

    var window: UIWindow?
    static let shareInstance = AppDelegate()
    
    static var standard: AppDelegate {
        return UIApplication.shared.delegate as! AppDelegate
    }
//
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        IQKeyboardManager.shared.enable = true
        // Self account keys
//        GMSServices.provideAPIKey("AIzaSyCW8lWZUy3GAMc7pcYcOSRLTLk_E5yY8sY")
//        GMSPlacesClient.provideAPIKey("AIzaSyCW8lWZUy3GAMc7pcYcOSRLTLk_E5yY8sY")
        
        // Client account keys
        GMSServices.provideAPIKey("AIzaSyCXormk8lRSgL2Jv7n2pPN5gX9-Jt-_t4g")
        GMSPlacesClient.provideAPIKey("AIzaSyCXormk8lRSgL2Jv7n2pPN5gX9-Jt-_t4g")

        FirebaseApp.configure()
        UNUserNotificationCenter.current().delegate = self
        setupNotify(application: application)
        if let user = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id {// User Login and account Done
            setOnlineStatus(status: 1) // 1 = Online
        }
        PusherManagerService.shared.connect()
        PusherManagerService.shared.delegate = self // Set AppDelegate as the initial delegate
        //        navigate()
//        UNUserNotificationCenter.current().delegate = self
        // Check if launched from a notification
        if let remoteNotification = launchOptions?[.remoteNotification] as? [AnyHashable: Any] {
            DispatchQueue.main.async {
                let state = application.applicationState
                switch state {
                case .inactive, .background:
                    // App was in background or inactive
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                        self.handleNotification(userInfo: remoteNotification)
                    }
                case .active:
                    print("Active")
                @unknown default:
                    print("Unknown application state.")
                }
            }
        }
        return true
    }
    
    func navigate() {
        window = UIWindow(frame: UIScreen.main.bounds)
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let initialViewController = mainStoryboard.instantiateViewController(withIdentifier: "SplashViewController") // Replace with your initial VC
        window?.rootViewController = initialViewController
        window?.makeKeyAndVisible()
    }
    
    func setupNotify(application:UIApplication) {
        // Request notification permissions
        Messaging.messaging().delegate = self
        let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
        UNUserNotificationCenter.current().requestAuthorization(options: authOptions) { granted, error in
            print("Permission granted: \(granted)")
        }
        
        application.registerForRemoteNotifications()
    }
    
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        messaging.token { token, error in
            guard let token = token else {
                print(error?.localizedDescription ?? "Error")
                return
            }
            print("FCM",token)
            UserDefaultsHelper.share.setFCMToken(value: token, key: .fcmDetail)
            self.updateUserDeviceInfo(deviceToken: token)
        }
    }
    
    func messaging(_ messaging: Messaging, didRefreshRegistrationToken fcmToken: String) {
        print("Firebase registration token: \(fcmToken)")
        UserDefaultsHelper.share.setFCMToken(value: fcmToken, key: .fcmDetail)
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        print("FCM: userNotificationCenter willPresent notification")
//        let userInfo = notification.request.content.userInfo
//        // App was in background or inactive
//        DispatchQueue.main.async {
//            self.handleNotification(userInfo: userInfo)
//        }
        notificationMarkUnReadCounter { success, error in
            notificationCounterHandler?()
        }
        completionHandler([.alert, .sound, .badge])
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        // App was in background or inactive
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.handleNotification(userInfo: userInfo)
        }
        completionHandler()
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        print("Device Token: \(token)")
//        Messaging.messaging().setAPNSToken(deviceToken, type: .unknown)
        Messaging.messaging().apnsToken = deviceToken
    }
//
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        print("Failed to register for remote notifications with error: \(error.localizedDescription)")
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
    
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return .portrait
    }
    
    // Notification Handler Methods
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        print("user info ",userInfo)
//        guard let aps = userInfo["aps"] as? [String: AnyObject] else {
//            completionHandler(.failed)
//            return
//        }
        print("user info ",userInfo)
        let state = application.applicationState
        switch state {
        case .inactive, .background:
            // App was in background or inactive
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.handleNotification(userInfo: userInfo)
            }
        case .active:
            print("Active")
        @unknown default:
            print("Unknown application state.")
        }
    }
    
    // updateUserDeviceInfo API Calling
    func updateUserDeviceInfo(deviceToken : String){
        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.token ?? "" != "" {
//            showLoder()
            let param : [String : Any] = ["device_name":"ios","device_token":UserDefaultsHelper.share.getFCMTokon(key: .fcmDetail)]
            userLoginModule.updateUserDeviceInfo(params : param) { data, status, mes in
//                hideLoader()
                if data?.status ?? false {
                }else {
    //                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
                }
            }
        }

    }
    
    func handleNotification(userInfo:[AnyHashable:Any]){
        print(userInfo)
        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
            if let types = userInfo["type"] as? String {
                // Login Check
                switch types {
                    // Move To Job
                case NotificationType.agencyJobComplete.rawValue,NotificationType.upcomingJobAccept.rawValue,NotificationType.agencyJobRequestBidUpdate.rawValue,NotificationType.agencyReportTrader.rawValue,NotificationType.agencyJobWithdrawCancel.rawValue :
                    if let notificationId = userInfo["notification_id"] as? String {
                        notificationMarkRead(notificationId: Int(notificationId) ?? 0) { success, error in
                            if let jobId = userInfo["id"] as? String {
                                self.moveJobVC(notificationType: types,jobId: jobId)
                            }
                        }
                    }
                case NotificationType.agencyJobAccept.rawValue :
                    // Move to Work Module
                    if let notificationId = userInfo["notification_id"] as? String {
                        notificationMarkRead(notificationId: Int(notificationId) ?? 0) { success, error in
                            moveToWorkTab?()
                        }
                    }
                case NotificationType.agencyEndorsementPost.rawValue:
                    // Move to Post
                    if let notificationId = userInfo["notification_id"] as? String {
                        notificationMarkRead(notificationId: Int(notificationId) ?? 0) { success, error in
                            if let postId = userInfo["id"] as? String {
                                self.movePostVC(notificationType: types,postId: postId)
                            }
                        }
                    }
                case NotificationType.sendFriendRequest.rawValue :
                    // Move to Friend Request
                    if let notificationId = userInfo["notification_id"] as? String {
                        notificationMarkRead(notificationId: Int(notificationId) ?? 0) { success, error in
                            self.moveFriendListVC(notificationType: types)
                        }
                    }
                case NotificationType.acceptFriendRequest.rawValue :
                    // Move to User Profile
                    if let notificationId = userInfo["notification_id"] as? String {
                        notificationMarkRead(notificationId: Int(notificationId) ?? 0) { success, error in
                            if let otherUserId = userInfo["id"] as? String {
                                self.moveOtherUserVC(notificationType: types,otherUserId: otherUserId)
                            }
                        }
                    }
                case NotificationType.friendMessageSent.rawValue ,NotificationType.agencyMessageSent.rawValue:
                    // move to message details
                    if let notificationId = userInfo["notification_id"] as? String {
                        notificationMarkRead(notificationId: Int(notificationId) ?? 0) { success, error in
                            if let otherUserId = userInfo["id"] as? String {
                                self.moveMessegeDetailUserVC(notificationType: types,otherUserId: otherUserId)
                            }
                        }
                    } else {
                        if let otherUserId = userInfo["id"] as? String {
                            self.moveMessegeDetailUserVC(notificationType: types,otherUserId: otherUserId)
                        }
                    }
                default :
                    print("")
                }
            }
        }
    }
    
    func moveJobVC(notificationType: String,jobId: String = "") {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = scene.delegate as? SceneDelegate,
              let window = sceneDelegate.window,
              let rootVC = window.rootViewController else {
            print("Unable to access the window or rootViewController.")
            return
        }
        
        // Proceed with redirection using rootVC
        // Example: Push a new view controller onto the navigation stack
        if let navController = rootVC as? UINavigationController {
            // Instantiate the desired view controller
            let storyboard = UIStoryboard(name: "JobList", bundle: nil)
            if let jobDetailsVC = storyboard.instantiateViewController(withIdentifier: "JobListingDetailsViewController") as? JobListingDetailsViewController {
                jobDetailsVC.jobId = Int(jobId) ?? 0
                navController.pushViewController(jobDetailsVC, animated: true)
            }
        } else {
            // If rootVC is not a UINavigationController, handle accordingly
            print("Root view controller is not a UINavigationController.")
        }
    }
    
    func movePostVC(notificationType: String,postId: String = "") {
        
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = scene.delegate as? SceneDelegate,
              let window = sceneDelegate.window,
              let rootVC = window.rootViewController else {
            print("Unable to access the window or rootViewController.")
            return
        }
        
        // Proceed with redirection using rootVC
        // Example: Push a new view controller onto the navigation stack
        if let navController = rootVC as? UINavigationController {
            // Instantiate the desired view controller
            let storyboard = UIStoryboard(name: "Home", bundle: nil)
            if let jobDetailsVC = storyboard.instantiateViewController(withIdentifier: "PostDetailsViewController") as? PostDetailsViewController {
                jobDetailsVC.postId = Int(postId) ?? 0
                navController.pushViewController(jobDetailsVC, animated: true)
            }
        } else {
            // If rootVC is not a UINavigationController, handle accordingly
            print("Root view controller is not a UINavigationController.")
        }
    }
    
    func moveFriendListVC(notificationType: String) {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = scene.delegate as? SceneDelegate,
              let window = sceneDelegate.window,
              let rootVC = window.rootViewController else {
            print("Unable to access the window or rootViewController.")
            return
        }
        
        // Proceed with redirection using rootVC
        // Example: Push a new view controller onto the navigation stack
        if let navController = rootVC as? UINavigationController {
            // Instantiate the desired view controller
            let storyboard = UIStoryboard(name: "Home", bundle: nil)
            if let jobDetailsVC = storyboard.instantiateViewController(withIdentifier: "ConnectionListManageViewController") as? ConnectionListManageViewController {
                jobDetailsVC.isNotification = true
                navController.pushViewController(jobDetailsVC, animated: true)
            }
        } else {
            // If rootVC is not a UINavigationController, handle accordingly
            print("Root view controller is not a UINavigationController.")
        }
    }
    
    func moveOtherUserVC(notificationType: String,otherUserId: String = "") {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = scene.delegate as? SceneDelegate,
              let window = sceneDelegate.window,
              let rootVC = window.rootViewController else {
            print("Unable to access the window or rootViewController.")
            return
        }
        
        // Proceed with redirection using rootVC
        // Example: Push a new view controller onto the navigation stack
        if let navController = rootVC as? UINavigationController {
            // Instantiate the desired view controller
            let storyboard = UIStoryboard(name: "Home", bundle: nil)
            if let jobDetailsVC = storyboard.instantiateViewController(withIdentifier: "OtherUserProfileViewController") as? OtherUserProfileViewController {
                jobDetailsVC.userId = Int(otherUserId) ?? 0
                navController.pushViewController(jobDetailsVC, animated: true)
            }
        } else {
            // If rootVC is not a UINavigationController, handle accordingly
            print("Root view controller is not a UINavigationController.")
        }
    }
    
    func moveMessegeDetailUserVC(notificationType: String,otherUserId: String = "") {
        
        if let topVC = UIApplication.getTopViewController(), topVC is MessageDetailsViewController {
            var notificationDic : [ String : Any] = [:]
            notificationDic["UserId"] = Int(otherUserId) ?? 0
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RefreshMessageScreenData"), object: notificationDic)
        } else {
            guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let sceneDelegate = scene.delegate as? SceneDelegate,
                  let window = sceneDelegate.window,
                  let rootVC = window.rootViewController else {
                print("Unable to access the window or rootViewController.")
                return
            }
            
            // Proceed with redirection using rootVC
            // Example: Push a new view controller onto the navigation stack
            if let navController = rootVC as? UINavigationController {
                // Instantiate the desired view controller
                let storyboard = UIStoryboard(name: "Home", bundle: nil)
                if let jobDetailsVC = storyboard.instantiateViewController(withIdentifier: "MessageDetailsViewController") as? MessageDetailsViewController {
                    jobDetailsVC.userId = Int(otherUserId) ?? 0
                    navController.pushViewController(jobDetailsVC, animated: true)
                }
            } else {
                // If rootVC is not a UINavigationController, handle accordingly
                print("Root view controller is not a UINavigationController.")
            }
        }

    }
}


extension AppDelegate: PusherManagerServiceDelgate {
    func pusherManagerDidConnect(_ manager: PusherManagerService) {
        print("Pusher Connected App Delegate")
        // Notify controllers or handle global connection state
        // Subscribe to the Public channel using PusherManagerService == Sender Channel
        if let _ = PusherManagerService.shared.subscribe(to: senderChannelName) {
        }
    }

    func pusherManagerDidDisconnect(_ manager: PusherManagerService) {
        print("Pusher Disconnected App Delegate")
//        PusherManagerService.shared.connect()
        // Handle disconnection
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { // Add a delay before reconnecting
            if !PusherManagerService.shared.isConnected { // Ensure it’s not already connected
                print("Reconnecting Pusher...")
                PusherManagerService.shared.connect()
            }
        }
    }
}
public extension UIApplication {
    class func getTopViewController(base: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {

        if let nav = base as? UINavigationController {
            return getTopViewController(base: nav.visibleViewController)

        } else if let tab = base as? UITabBarController, let selected = tab.selectedViewController {
            return getTopViewController(base: selected)

        } else if let presented = base?.presentedViewController {
            return getTopViewController(base: presented)
        }
        return base
    }
    
    class func getPreviousViewController(base: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {

        if let nav = base as? UINavigationController {
            
            let viewControllers = nav.viewControllers
            let count = viewControllers.count
            var view : UIViewController
            if count >= 2 {
               let vc1 = nav.viewControllers[(viewControllers.count - 1) - 1]
                view = vc1
                return view
            }
            return getPreviousViewController(base: nav.visibleViewController)
        } else if let tab = base as? UITabBarController, let selected = tab.selectedViewController {
            return getPreviousViewController(base: selected)

        } else if let presented = base?.presentedViewController {
            return getPreviousViewController(base: presented)
        }
        return base
    }
    
    class func getLastPreviousViewController(base: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {

        if let nav = base as? UINavigationController {
            
            let viewControllers = nav.viewControllers
            let count = viewControllers.count
            var view : UIViewController
            if count >= 2 {
               let vc1 = nav.viewControllers[(viewControllers.count) - 1]
                view = vc1
                return view
            }
            return getLastPreviousViewController(base: nav.visibleViewController)
        } else if let tab = base as? UITabBarController, let selected = tab.selectedViewController {
            return getLastPreviousViewController(base: selected)

        } else if let presented = base?.presentedViewController {
            return getLastPreviousViewController(base: presented)
        }
        return base
    }
    
}

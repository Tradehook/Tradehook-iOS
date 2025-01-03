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

@main
class AppDelegate: UIResponder, UIApplicationDelegate,MessagingDelegate {

    var window: UIWindow?
    static let shareInstance = AppDelegate()
    static var standard: AppDelegate {
        return UIApplication.shared.delegate as! AppDelegate
    }
//
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        IQKeyboardManager.shared.enable = true
        GMSServices.provideAPIKey("AIzaSyCW8lWZUy3GAMc7pcYcOSRLTLk_E5yY8sY")
        GMSPlacesClient.provideAPIKey("AIzaSyCW8lWZUy3GAMc7pcYcOSRLTLk_E5yY8sY")
        FirebaseApp.configure()
        setupNotify(application: application)
        navigate()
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
        }
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        print("FCM: userNotificationCenter willPresent notification")
        completionHandler([.alert, .sound, .badge])
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        print(userInfo)
        handleNotification(userInfo: userInfo)
        completionHandler()
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        print("Device Token: \(token)")
        Messaging.messaging().setAPNSToken(deviceToken, type: .unknown)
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
        
        handleNotification(userInfo: userInfo)
    }
    
    func handleNotification(userInfo:[AnyHashable:Any]){
        print(userInfo)
        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
            if let types = userInfo["type"] as? String {
                // Login Check
                switch types {
                    // Move To Job
                case NotificationType.agencyJobComplete.rawValue,NotificationType.upcomingJobAccept.rawValue,NotificationType.agencyJobRequestBidUpdate.rawValue,NotificationType.agencyReportTrader.rawValue :
                  
                    if let jobId = userInfo["id"] as? String {
                        moveJobVC(notificationType: types,jobId: jobId)
                    }
                case NotificationType.agencyJobAccept.rawValue :
                    // Move to Work Module
                    moveToWorkTab?()
                case NotificationType.agencyEndorsementPost.rawValue:
                    // Move to Post
                    if let postId = userInfo["id"] as? String {
                        movePostVC(notificationType: types,postId: postId)
                    }
                case NotificationType.sendFriendRequest.rawValue :
                    // Move to Friend Request
                    moveFriendListVC(notificationType: types)
                case NotificationType.acceptFriendRequest.rawValue :
                    // Move to User Profile
                    if let otherUserId = userInfo["id"] as? String {
                        moveOtherUserVC(notificationType: types,otherUserId: otherUserId)
                    }
                case NotificationType.friendMessageSent.rawValue ,NotificationType.agencyMessageSent.rawValue:
                    // move to message details
                    if let otherUserId = userInfo["id"] as? String {
                        moveMessegeDetailUserVC(notificationType: types,otherUserId: otherUserId)
                    }
                default :
                    print("")
                }
            }
        }
    }
    
    func moveJobVC(notificationType: String,jobId: String = "") {
        window = UIWindow(frame: UIScreen.main.bounds)
        let mainStoryboard: UIStoryboard = UIStoryboard(name: "JobList", bundle: nil)
        let viewController = mainStoryboard.instantiateViewController(withIdentifier: "JobListingDetailsViewController") as! JobListingDetailsViewController
        viewController.jobId = Int(jobId) ?? 0
        let navController = UINavigationController(rootViewController: viewController)
        window?.rootViewController = navController
        window?.makeKeyAndVisible()
    }
    
    func movePostVC(notificationType: String,postId: String = "") {
        window = UIWindow(frame: UIScreen.main.bounds)
        let mainStoryboard: UIStoryboard = UIStoryboard(name: "Home", bundle: nil)
        let viewController = mainStoryboard.instantiateViewController(withIdentifier: "PostDetailsViewController") as! PostDetailsViewController
        viewController.postId = Int(postId) ?? 0
        let navController = UINavigationController(rootViewController: viewController)
        window?.rootViewController = navController
        window?.makeKeyAndVisible()
    }
    
    func moveFriendListVC(notificationType: String) {
        window = UIWindow(frame: UIScreen.main.bounds)
        let mainStoryboard: UIStoryboard = UIStoryboard(name: "Home", bundle: nil)
        let viewController = mainStoryboard.instantiateViewController(withIdentifier: "ConnectionListManageViewController") as! ConnectionListManageViewController
        viewController.isNotification = true
        let navController = UINavigationController(rootViewController: viewController)
        window?.rootViewController = navController
        window?.makeKeyAndVisible()
    }
    
    func moveOtherUserVC(notificationType: String,otherUserId: String = "") {
        window = UIWindow(frame: UIScreen.main.bounds)
        let mainStoryboard: UIStoryboard = UIStoryboard(name: "Home", bundle: nil)
        let viewController = mainStoryboard.instantiateViewController(withIdentifier: "OtherUserProfileViewController") as! OtherUserProfileViewController
        viewController.userId =  Int(otherUserId) ?? 0
        let navController = UINavigationController(rootViewController: viewController)
        window?.rootViewController = navController
        window?.makeKeyAndVisible()
    }
    
    func moveMessegeDetailUserVC(notificationType: String,otherUserId: String = "") {
        window = UIWindow(frame: UIScreen.main.bounds)
        let mainStoryboard: UIStoryboard = UIStoryboard(name: "Home", bundle: nil)
        let viewController = mainStoryboard.instantiateViewController(withIdentifier: "MessageDetailsViewController") as! MessageDetailsViewController
//        viewController.userId =  Int(otherUserId) ?? 0
        let navController = UINavigationController(rootViewController: viewController)
        window?.rootViewController = navController
        window?.makeKeyAndVisible()
    }
}


//
//  SceneDelegate.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 20/09/24.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
        guard let _ = (scene as? UIWindowScene) else { return }
        
        if let userActivity = connectionOptions.userActivities.first,
           let incomingUrl = userActivity.webpageURL {
            handleDeepLink(incomingUrl)
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
        setOnlineStatus(status: 0) // 0 = offline
        if isMessageDetailShow {
            setActiveStatus(user_id: receiverUserId, status: 2) // 2 Offline
        }
        PusherManagerService.shared.unsubscribe(from: receiverChannelName)
        PusherManagerService.shared.unsubscribe(from: senderChannelName)
        PusherManagerService.shared.pusher.unsubscribeAll()
        PusherManagerService.shared.disconnect()
        
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
        setOnlineStatus(status: 1) // 0 = Online
        if isMessageDetailShow {
            setActiveStatus(user_id: receiverUserId, status: 1)  // 1 Online
        }
        PusherManagerService.shared.connect()
        
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }
    
    private func handleDeepLink(_ incomingUrl: URL) {
        if incomingUrl.absoluteString.contains("api/post") {
            if let id = incomingUrl.pathComponents.last, Int(id) != 0 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
                        self.movePostVC(postId: id)
                    }
                }
            }
        } else if incomingUrl.absoluteString.contains("api/job") {
            if let id = incomingUrl.pathComponents.last, Int(id) != 0 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
                        self.moveJobVC(jobId: id)
                    }
                }
            }
        }
    }

    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if let incomingUrl = userActivity?.webpageURL {
            if incomingUrl.absoluteString.contains("api/post") { // redirect to post
                if let id = incomingUrl.pathComponents.last, Int(id) != 0 {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
                            self.movePostVC(postId: id)
                        }
                    }
                }
            } else if incomingUrl.absoluteString.contains("api/job") {  // redirect to job
                if let id = incomingUrl.pathComponents.last, Int(id) != 0 {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
                            self.moveJobVC(jobId: id)
                        }
                    }
                }
            }
        }
        return true
    }
    
    func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        if let incomingUrl = userActivity.webpageURL {
            if incomingUrl.absoluteString.contains("api/post") { // redirect to post
                if let id = incomingUrl.pathComponents.last, Int(id) != 0 {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
                            self.movePostVC(postId: id)
                        }
                    }
                }
            } else if incomingUrl.absoluteString.contains("api/job") {  // redirect to job
                if let id = incomingUrl.pathComponents.last, Int(id) != 0 {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name?.isEmpty == false {
                            self.moveJobVC(jobId: id)
                        }
                    }
                }
            }
        }
    }
    
    func moveJobVC(jobId: String = "") {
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
    
    func movePostVC(postId: String = "") {
        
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
}


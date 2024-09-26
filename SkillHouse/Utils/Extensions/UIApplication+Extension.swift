
import Foundation
import UIKit

/// Extension of UIApplication
/// It is useful feature that helps in adding more functionality to an existing Class
extension UIApplication {
    /// Get topViewController from hierarchy
    /// - Parameter controller: controller in UIViewController
    /// - Returns: controller in UIViewController
//    class func topViewController(controller: UIViewController? = UIApplication.shared.windows.first?.rootViewController) -> UIViewController? {
//        if let navigationController = controller as? UINavigationController {
//            return topViewController(controller: navigationController.visibleViewController)
//        }
//        //        if let tabController = controller as? UITabBarController {
//        //            if let selected = tabController.selectedViewController {
//        //                return topViewController(controller: selected)
//        //            }
//        //        }
//        if let presented = controller?.presentedViewController {
//            return topViewController(controller: presented)
//        }
//        return controller
//    }
    
//    func tabbarController() -> TabBarViewController? {
//        let keyWindow = UIApplication.shared.connectedScenes
//                .filter({$0.activationState == .foregroundActive})
//                .compactMap({$0 as? UIWindowScene})
//                .first?.windows
//                .filter({$0.isKeyWindow}).first
//
//        guard let vcs = keyWindow?.rootViewController?.children else { return nil }
//        for vc in vcs {
//            if  let tabbar = vc as? TabBarViewController {
//                return tabbar
//            }
//        }
//        return nil
//    }
    
    /// Current App version
    static var appVersion: String {
        return (Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String) ?? ""
    }
    
    /// Current App version
    static var buildNumber: String {
        return (Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String) ?? ""
    }
    
}

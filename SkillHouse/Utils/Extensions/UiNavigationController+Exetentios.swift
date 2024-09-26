
import Foundation
import UIKit

/// UINavigationController
/// extension for navigation controller for handle gestures
extension UINavigationController: UIGestureRecognizerDelegate {

    //MARK: - View controller life cycle.
    override open func viewDidLoad() {
        super.viewDidLoad()
        interactivePopGestureRecognizer?.delegate = self
    }

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return viewControllers.count > 1
    }
    
    func enableSwipe() {
        self.interactivePopGestureRecognizer?.isEnabled = true
    }
    
    func disableSwipe() {
        self.interactivePopGestureRecognizer?.isEnabled = false
    }
    
    func popToViewController(ofClass: AnyClass, animated: Bool) {
        if let vc = viewControllers.first(where: { $0.isKind(of: ofClass) }) {
            popToViewController(vc, animated: animated)
        }
    }
}

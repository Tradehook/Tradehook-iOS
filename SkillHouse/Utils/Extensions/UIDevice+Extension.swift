
import UIKit

//Extension for UIDevice. Following method is to detect the if current device is notch device yes/no.
extension UIDevice {
    var hasNotch: Bool {
        let bottom = UIApplication.shared.windows.filter {$0.isKeyWindow}.first?.safeAreaInsets.bottom ?? 0
        return bottom > 0
    }
}

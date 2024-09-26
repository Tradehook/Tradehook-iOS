

import Foundation
import UIKit

/// Extension of UIStackView
/// It is useful feature that helps in adding more functionality to an existing Class
extension UIStackView {
    
    /// Add vertical seprator view between items
    /// - Parameters:
    ///   - color: color in UIColor
    ///   - multiplier: multiplier in CGFloat
    ///   - center: center in CGFloat
    ///   - backGroundClor: backGroundClor in UIColor
    func addVerticalSeparators(color : UIColor, multiplier: CGFloat = 1,center: CGFloat, backGroundClor: UIColor) {
        var i = self.arrangedSubviews.count - 1
        while i > 0 {
            let separator = createSeparator(color: color,center: center,backGroundClor: backGroundClor)
            insertArrangedSubview(separator, at: i)
            i -= 1
        }
    }
    
    /// Create seprator view
    /// - Parameters:
    ///   - color: color in UIColor
    ///   - center: center in CGFloat
    ///   - backGroundClor: backGroundClor in UIColor
    /// - Returns: separator in UIView
    private func createSeparator(color: UIColor, center: CGFloat, backGroundClor: UIColor) -> UIView {
        let separator = UIView()
        separator.widthAnchor.constraint(equalToConstant: 1).isActive = true
        separator.backgroundColor = backGroundClor
        let separator1 = UIView(frame: CGRect(x: 0, y: center, width: 1, height: center))
        separator1.backgroundColor = color
        separator.addSubview(separator1)
        return separator
    }
}

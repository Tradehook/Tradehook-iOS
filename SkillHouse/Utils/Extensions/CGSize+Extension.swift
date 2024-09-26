

import Foundation
import UIKit

/// Extension of CGSize  class to implemented helper method related to the CGSize
extension CGSize {
    
    /// Get the Aspect Ratio Width
    /// - Parameters:
    ///   - for : Height value to calculate the Aspect ratio width
    /// - Returns: CGFloat instance of width
    func aspectRatioWidth(for height: CGFloat) -> CGFloat {
        let width = (self.width / self.height) * height
        return width
    }
    
    /// Get the Aspect Ratio Height
    /// - Parameters:
    ///   - for : width value to calculate the Aspect ratio height
    /// - Returns: CGFloat instance of height
    func aspectRatioHeight(for width: CGFloat) -> CGFloat {
       let height = (self.height / self.width) * width
        return height
    }
}


import Foundation
import UIKit

/// Extension of NSMutableAttributedString
/// It is useful feature that helps in adding more functionality to an existing Class
extension NSMutableAttributedString {
    
    
    func setupKernAttributeString(str : String , value : Float , range : NSRange) -> NSMutableAttributedString{
        let AttributeString = NSMutableAttributedString(string: str)
        AttributeString.addAttribute(NSAttributedString.Key.kern, value: value, range: range)
        return AttributeString
    }

    func setupParagraphAttributeString(str : String , value : Float) -> NSMutableAttributedString {
        let AttributeString = NSMutableAttributedString(string: str)
        var paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineHeightMultiple = CGFloat(value)
        paragraphStyle.alignment = .center
        AttributeString.addAttribute(.paragraphStyle, value: paragraphStyle, range: NSRange(location: 0, length: str.count))
        return AttributeString
    }
    
    /// Appends normal text with specified font size and color.
    func appendNormalText(_ text: String, size: FontSize, color: UIColor = .black) {
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont().regular(for: size),
            .foregroundColor: color
        ]
        let normalString = NSAttributedString(string: text, attributes: attributes)
        self.append(normalString)
    }
    
    /// Appends bold text with specified font size and color.
    func appendBoldText(_ text: String, size: FontSize, color: UIColor = .black) {
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont().Bold(for: size),
            .foregroundColor: color
        ]
        let boldString = NSAttributedString(string: text, attributes: attributes)
        self.append(boldString)
    }

}


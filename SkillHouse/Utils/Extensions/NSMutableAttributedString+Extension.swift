
import Foundation
import UIKit

/// Extension of NSMutableAttributedString
/// It is useful feature that helps in adding more functionality to an existing Class
extension NSMutableAttributedString {
    /// AttributedString with underline
    /// - Parameter text: text in string
    /// - Returns: string
//    @discardableResult func normalUnderLine(_ text:String) -> NSMutableAttributedString {
//
//        let attrs : [NSAttributedString.Key : Any] = [
//            NSAttributedString.Key.font : UIFont(name: FontName.regular.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_14))!,
//            NSAttributedString.Key.foregroundColor : UIColor.black,
//            NSAttributedString.Key.underlineStyle : NSUnderlineStyle.single.rawValue]
//        let boldString = NSMutableAttributedString(string: text, attributes: attrs)
//        self.append(boldString)
//        return self
//    }
    
    /// AttributedString with underline
    /// - Parameter text: text in string
    /// - Returns: string
//    @discardableResult func normal(_ text:String)->NSMutableAttributedString {
//        let attrs : [NSAttributedString.Key : Any] = [
//            NSAttributedString.Key.font : UIFont(name: FontName.helveticaNeue.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_14))!,
//            NSAttributedString.Key.foregroundColor : UIColor.black
//        ]
//        let normal =  NSAttributedString(string: text,  attributes:attrs)
//        self.append(normal)
//        return self
//    }
    
    /// AttributedString with underline
    /// - Parameter text: text in String
    /// - Parameter textColor: textColor in UIColor
    /// - Returns: string
//    @discardableResult func statusUnderLine(_ text:String, textColor: UIColor, fontSize: FontSize? = .size_14) -> NSMutableAttributedString {
//
//        let attrs : [NSAttributedString.Key : Any] = [
//            NSAttributedString.Key.font : UIFont(name: FontName.sFRegular.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: fontSize?.rawValue ?? 14.0))!,
//            NSAttributedString.Key.foregroundColor : textColor,
//            NSAttributedString.Key.underlineStyle : NSUnderlineStyle.single.rawValue]
//        let boldString = NSMutableAttributedString(string: text, attributes: attrs)
//        self.append(boldString)
//        return self
//    }
    
    /// AttributedString with underline
    /// - Parameter text: text in String
    /// - Parameter textColor: textColor in UIColor
    /// - Returns: string
//    @discardableResult func statusUnderLinewithBoldText(_ text:String, textColor: UIColor) -> NSMutableAttributedString {
//
//        let attrs : [NSAttributedString.Key : Any] = [
//            NSAttributedString.Key.font : UIFont(name: FontName.sFBold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_16))!,
//            NSAttributedString.Key.foregroundColor : textColor,
//            NSAttributedString.Key.underlineStyle : NSUnderlineStyle.single.rawValue]
//        let boldString = NSMutableAttributedString(string: text, attributes: attrs)
//        self.append(boldString)
//        return self
//    }
    
    /// AttributedString with Line Spacing
    /// - Parameter:-
    ///     - spacing: text in CGFloat
    ///     - Returns: string
//    func withLineSpacing(_ spacing: CGFloat) -> NSAttributedString {
//        let attributedString = NSMutableAttributedString(attributedString: self)
//        let paragraphStyle = NSMutableParagraphStyle()
//        paragraphStyle.lineBreakMode = .byTruncatingTail
//        paragraphStyle.lineSpacing = spacing
//        attributedString.addAttribute(.paragraphStyle,
//                                      value: paragraphStyle,
//                                      range: NSRange(location: 0, length: string.count))
//        return NSAttributedString(attributedString: attributedString)
//    }
    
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

}


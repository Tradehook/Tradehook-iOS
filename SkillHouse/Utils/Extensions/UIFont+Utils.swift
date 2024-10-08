import UIKit

//
//import Foundation
//import UIKit
//
///// Extension for UIFont to provides font object specific to Font family
extension UIFont {
//
//    /// SFProText class provides method to get SFProText font families
//    struct SFProText {
//
//        /// Provides the SFProText regular font
//        /// - Parameters:
//        ///     - size: Font size
//        /// - Returns:Font instance for the SFProText regular font
//        ///
    func regular(for size: FontSize) -> UIFont {
        if let font = UIFont(name: FontName.Regular.rawValue, size: size.rawValue)
        {
            return font
        }
        return UIFont.boldSystemFont(ofSize: 16)
    }

    func semiBold(for size: FontSize) -> UIFont {
        if let font = UIFont(name: FontName.semiBold.rawValue, size: size.rawValue)
        {
            return font
        }
        return UIFont.boldSystemFont(ofSize: 16)
    }

    func Bold(for size: FontSize) -> UIFont {
        if let font = UIFont(name: FontName.Bold.rawValue, size: size.rawValue)
        {
            return font
        }
        return UIFont.boldSystemFont(ofSize: 16)
    }

    func Black(for size: FontSize) -> UIFont {
        if let font = UIFont(name: FontName.Black.rawValue, size: size.rawValue)
        {
            return font
        }
        return UIFont.boldSystemFont(ofSize: 16)
    }

    func extraBold(for size: FontSize) -> UIFont {
        if let font = UIFont(name: FontName.extraBold.rawValue, size: size.rawValue)
        {
            return font
        }
        return UIFont.boldSystemFont(ofSize: 16)
    }
//
//        /// Provides the SFProText medium font
//        /// - Parameters:
//        ///     - size: Font size
//        /// - Returns:Font instance for the SFProText medium font
//        ///
////        static func medium(for size: FontSize) -> UIFont {
////            UIFont(name: FontName.sFMedium.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: size))!
////        }
//
//        /// Provides the SFProText bold font
//        /// - Parameters:
//        ///     - size: Font size
//        /// - Returns:Font instance for the SFProText bold font
//        ///
////        static func bold(for size: FontSize) -> UIFont {
////            UIFont(name: FontName.sFBold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: size))!
////        }
//
//        /// Provides the SFProText Semi bold font
//        /// - Parameters:
//        ///     - size: Font size
//        /// - Returns:Font instance for the SFProText Semi bold font
//        ///
////        static func semiBold(for size: FontSize) -> UIFont {
////            UIFont(name: FontName.sFSemibold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: size))!
////        }
//    }
//
//    /// Resized font size with respect to device size
//    /// ** Note:  Should use this property with original font instance **
//var resizedFont: UIFont? {
//    let resizedPoint = setFontSizeAsPerDeviceHeight(currentSize: self.pointSize)
//    let resizedFont = UIFont(name: self.fontName, size: resizedPoint)
//    return resizedFont
//}
}
//
///// UIView extension to implement the font related utils methods
//extension UIView {
//
//    /// Resize the font for all subviews of the UILabel, UIButton, UITextView
//    func resizeFont() {
//        if self as? UITableView != nil ||
//            self as? UICollectionView != nil {
//            return
//        }
//
//        if let label = self as? UILabel, let font = label.font.resizedFont {
//            label.font = font
//        } else if let button = self as? UIButton, let font = button.titleLabel?.font.resizedFont {
//            button.titleLabel?.font = font
//        } else if let textView = self as? UITextView, let font = textView.font?.resizedFont {
//            textView.font = font
//        } else if subviews.count > 0 {
//            for subview in subviews {
//                subview.resizeFont()
//            }
//        }
//    }
//
//
//
//}

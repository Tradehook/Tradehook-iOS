

import Foundation
import UIKit

//UITextField : override textRect, editingRect
extension UITextField {
    
    enum Direction {
        case Left
        case Right
    }
    
    func setLeftPaddingPoints(_ amount:CGFloat){
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
    
    func setRightPaddingPoints(_ amount:CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.rightView = paddingView
        self.rightViewMode = .always
    }
    
    /// Set Icon in UITextField
    /// - Parameters:
    ///   - image: image in UIImage
    func setIcon(_ image: UIImage) {
        let iconView = UIImageView(frame: CGRect(x: 0, y: 0, width: 25, height: 25))
        iconView.image = image
        let iconContainerView: UIView = UIView(frame:CGRect(x: 0, y: 0, width: 30, height: self.frame.size.height))
        iconContainerView.addSubview(iconView)
        leftView = iconContainerView
        leftViewMode = .always
    }
    
    /// Set Placeholder in UITextField
    /// - Parameters:
    ///   - placeHoder: placeHoder in String
    ///   - fontColor: fontColor in UIColor
//    func setPlaceholderFontColor(placeHoder : String = "" , fontColor : UIColor = .black){
//        let fColor = UIColor.gray2Color ?? .gray
//        self.attributedPlaceholder = NSAttributedString(
//            string: placeHoder,
//            attributes: [NSAttributedString.Key.foregroundColor: fColor]
//        )
//    }
    
    /// Set Placeholder Font in UITextField
    /// - Parameters:
    ///   - placeHoder: placeHoder in String
    ///   - fontName: fontName in FontName
    ///   - fontSize: fontSize in FontSize
//    func setPlaceHolderFont(placeHoder : String = "" ,fontName : FontName , fontSize : FontSize, fontColor : UIColor = .black){
//        let fColor = UIColor.gray2Color ?? .gray
//        self.attributedPlaceholder = NSAttributedString(
//            string: placeHoder,
//            attributes: [NSAttributedString.Key.font: UIFont(name: fontName.rawValue, size: fontSize.rawValue)!, NSAttributedString.Key.foregroundColor: fColor]
//        )
//    }
    
    /// Set Image with direction in UITextField
    /// - Parameters:
    ///   - direction: direction in Direction
    ///   - image: image in UIImage
    ///   - colorSeparator: colorSeparator in UIColor
    ///   - colorBorder: colorBorder in UIColor
    func withImage(direction: Direction, image: UIImage, colorSeparator: UIColor, colorBorder: UIColor){
        let mainView = UIView(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        mainView.layer.cornerRadius = 5

        let view = UIView(frame: CGRect(x: 0, y: 0, width: 25, height: 25))
        view.backgroundColor = .white
        view.clipsToBounds = true
        mainView.addSubview(view)

        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(x: 12.0, y: 10.0, width: 24.0, height: 24.0)
        view.addSubview(imageView)

        let seperatorView = UIView()
        seperatorView.backgroundColor = colorSeparator
        mainView.addSubview(seperatorView)

        if(Direction.Left == direction){ // image left
            seperatorView.frame = CGRect(x: 45, y: 0, width: 5, height: 25)
            self.leftViewMode = .always
            self.leftView = mainView
        } else { // image right
            seperatorView.frame = CGRect(x: 0, y: 0, width: 5, height: 25)
            self.rightViewMode = .always
            self.rightView = mainView
        }

        self.layer.borderColor = colorBorder.cgColor
        self.layer.borderWidth = CGFloat(0.5)
        self.layer.cornerRadius = 5
    }
    
    func isValidPhone(string: String) -> Bool {
        
        guard CharacterSet(charactersIn: "0123456789").isSuperset(of: CharacterSet(charactersIn: string)) else {
            return false
        }
        
        if let txt = self.text {
            let currentText = txt + string
            if currentText.count == 16 {
                return false
            }
        }
        return true
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
    }
    
    func isTextWithoutWhitespace(_ text: String) -> Bool {
        // Trim whitespaces and newlines
        let trimmedText = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return !trimmedText.isEmpty
    }
}

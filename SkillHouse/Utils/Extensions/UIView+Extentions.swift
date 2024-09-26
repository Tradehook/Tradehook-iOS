

import Foundation
import UIKit

/// Extension of UIView
/// It is useful feature that helps in adding more functionality to an existing Class
extension UIView{
    
    //MARK: - Set border to UIView
    /// - Parameters:
    ///   - width: width in CGFloat
    ///   - borderColour: borderColour in UIColor
    ///   - cornerRadius: cornerRadius in CGFloat
    func setBorder( _ width : CGFloat ,_ borderColour : UIColor? = nil ,_ cornerRadius : CGFloat? = 0){
        self.layer.borderWidth = width
        self.layer.masksToBounds = true
        self.layer.cornerRadius = cornerRadius ?? 0
        if borderColour != nil{
            self.layer.borderColor = borderColour!.cgColor
        } else {
            self.layer.borderColor = borderColour?.cgColor
        }
    }
    
    /// Set border, width and color to layer
    /// - Parameters:
    ///   - width: width in CGFloat
    ///   - borderColour: borderColour in UIColor
    func setBorderWidthColor( _ width : CGFloat ,_ borderColour : UIColor? = nil){
        self.layer.borderWidth = width
        self.layer.masksToBounds = true
        if borderColour != nil{
            self.layer.borderColor = borderColour!.cgColor
        }
        else{
            self.layer.borderColor = borderColour?.cgColor
        }
    }
    
    /// Set corner radius
    /// - Parameters:
    ///   - radius: radius in CGFloat
    func setUpCornerRadius( _ radius : CGFloat){
        self.layer.cornerRadius = radius
        self.layer.masksToBounds = true
    }
    
    func addToWindow()  {
        let window = UIApplication.shared.keyWindow!
        self.frame = window.bounds
        window.addSubview(self)
    }
    
    /// Set rounded view
    func setRoundedView(){
        self.layer.cornerRadius = min(self.frame.width, self.frame.height) / 2
        self.layer.masksToBounds = false
        self.clipsToBounds = true
    }
    
    /// Set corner radius
    /// - Parameter radius: radius in CGFloat
    func setCornerRadius( _ radius : CGFloat){
        self.layer.cornerRadius = radius
    }
    
    /// Set rounded corner
    /// - Parameters:
    ///   - corners: corners in UIRectCorner
    ///   - radius: radius in CGFloat
    func roundCorners(corners: UIRectCorner, radius: CGFloat) {
        let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
    
    /// Top - bottom corner radius
    /// - Parameters:
    ///   - cornerRadius: cornerRadius in CGFloat
    ///   - cornersLeft: cornersLeft in CGFloat
    ///   - cornerRight: cornerRight in CACornerMask
    func topBottomRightCornerRadius(cornerRadius: CGFloat, cornersLeft: CACornerMask, cornerRight: CACornerMask) {
        self.clipsToBounds = true
        self.layer.cornerRadius = 10
        self.layer.maskedCorners = [cornersLeft, cornerRight]
    }
    
    /// Apply shadow to bottom
    func applyShodowToBottom(){
        let shadowSize: CGFloat = 20
        self.layer.shadowColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.08).cgColor
        self.layer.shadowOpacity = 1
        let contactRect = CGRect(x: 0, y: 0, width: self.bounds.width, height: shadowSize)
        self.layer.shadowPath = UIBezierPath(roundedRect: contactRect, cornerRadius: 0).cgPath
        self.layer.shadowOffset = CGSize(width: 0, height: -2)
    }
    
    /// Apply shadow
    /// - Parameters:
    /// - cornerRadius: corner radius in CGFloat
//    func applyFullShodow(cornerRadius:CGFloat){
//        self.layer.shadowColor = UIColor.appTextfieldPlaceholder?.cgColor
//        self.layer.shadowOffset = CGSize(width: 0, height: 0)
//        self.layer.shadowOpacity = 2.0
//        self.layer.shadowRadius = 1.0
//        self.clipsToBounds = false
//        self.layer.masksToBounds = true
//
//        self.layer.cornerRadius = cornerRadius
//        self.layer.masksToBounds = false
//        self.setNeedsLayout()
//        self.setNeedsDisplay()
//    }
    
//    func dropShadow(scale: Bool = true) {
//        layer.masksToBounds = false
//        layer.shadowColor = UIColor.black.cgColor
//        layer.shadowOpacity = 0.2
//        layer.shadowOffset = .zero
//        layer.shadowRadius = 1
//        layer.shouldRasterize = true
//        layer.rasterizationScale = scale ? UIScreen.main.scale : 1
//    }
    
    // Apply blurView
//    func setBlurBackground() {
//        lazy var blurredView: UIView = {
//            let containerView = UIView()
//            let blurEffect = UIBlurEffect(style: .light)
//            let customBlurEffectView = CustomVisualEffectView(effect: blurEffect, intensity: 0.06)
//            customBlurEffectView.frame = self.bounds
//            let dimmedView = UIView()
//            dimmedView.backgroundColor = .black.withAlphaComponent(0.15)
//            containerView.addSubview(customBlurEffectView)
//            containerView.addSubview(dimmedView)
//            dimmedView.bindToSuperViewFrame()
//            return containerView
//        }()
//        self.addSubview(blurredView)
//        blurredView.bindToSuperViewFrame()
//        self.sendSubviewToBack(blurredView)
//    }
    
    /// Apply shadow
    /// - Parameters:
    /// - cornerRadius: corner radius in CGFloat
    /// - shadowColor: shadow color in UIColor
    func applyFullShodow(cornerRadius:CGFloat, shadowColor: UIColor){
        self.layer.shadowColor = shadowColor.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 0.6)
        self.layer.shadowOpacity = 1.0
        self.layer.shadowRadius = 2.0
        self.clipsToBounds = false
        self.layer.masksToBounds = true
        
        self.layer.cornerRadius = cornerRadius
        self.layer.masksToBounds = false
        self.setNeedsLayout()
        self.setNeedsDisplay()
    }
    
    func addTopAndBottomBorders() {
       let thickness: CGFloat = 5.0
       let topBorder = CALayer()
       let bottomBorder = CALayer()
        bottomBorder.frame = CGRect(x:0, y: self.frame.size.height - thickness, width: self.frame.size.width, height:thickness)
        bottomBorder.backgroundColor = UIColor.black.cgColor
        self.layer.addSublayer(bottomBorder)
    }
    
    /// Use for set empty message
    /// - Parameters:
    /// - message: message in String
//    func setEmptyMessage(_ message: String) {
//        let messageLabel = UILabel(frame: CGRect(x: 0, y: 0, width: self.bounds.size.width, height: self.bounds.size.height))
//        messageLabel.text = message
//        messageLabel.textColor = .black
//        messageLabel.numberOfLines = 0
//        messageLabel.textAlignment = .center;
//        messageLabel.font = UIFont(name: FontName.semiBold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_20))
//        messageLabel.sizeToFit()
//        self.addSubview(messageLabel)
//    }
    
    /// Use for manage keyboard
    func manageKeyboard(){
        let tap = UITapGestureRecognizer(target: self,action:#selector(self.dismissKeyboard))
        tap.cancelsTouchesInView = false
        self.addGestureRecognizer(tap)
    }
    
    /// Use for dismiss keyboard
    @objc func dismissKeyboard() {
        self.endEditing(true)
    }
    
    /// Set drop shadow
    /// - Parameters:
    /// - offset: shadow offset in CGSize
    func dropShadow(offset: CGSize = .zero, shadowColor: UIColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.25)){
        self.layer.masksToBounds = true
        self.clipsToBounds = false
        self.layer.shadowColor = shadowColor.cgColor
        self.layer.shadowOpacity = 1
        self.layer.shadowRadius = 0.25
        self.layer.shadowOffset = CGSize(width: 0, height: 0.25)
    }
    
    /// Set drop shadow
    /// - Parameters:
    /// - offset: shadow offset in CGSize
    func ticketDopShadow(offset: CGSize = .zero){
        self.layer.masksToBounds = true
        self.clipsToBounds = false
        self.layer.shadowColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.1).cgColor
        self.layer.shadowOpacity = 1
        self.layer.shadowOffset = offset
        self.layer.shadowRadius = 4
    }
    
    /// Updates corner radius value for the view.
    @IBInspectable
    var cornerRadius: CGFloat {
        get {
            return layer.cornerRadius
        }
        set {
            layer.cornerRadius = newValue
            layer.masksToBounds = newValue > 0
        }
    }
    
    /// Updates the Border width of the view
    @IBInspectable
    var borderWidth: CGFloat {
        get {
            return layer.borderWidth
        }
        set {
            layer.borderWidth = newValue
        }
    }
    
    /// Updates the border color of the view
    @IBInspectable
    var borderColor: UIColor? {
        get {
            let color = UIColor(cgColor: layer.borderColor!)
            return color
        }
        set {
            layer.borderColor = newValue?.cgColor
        }
    }
    
    /// Bind the view frame to super view bounds
    func bindToSuperViewFrame() {
        guard  let superView = superview else {
            return
        }
        
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: superView.topAnchor),
            bottomAnchor.constraint(equalTo: superView.bottomAnchor),
            leadingAnchor.constraint(equalTo: superView.leadingAnchor),
            trailingAnchor.constraint(equalTo: superView.trailingAnchor)
        ])
    }
    
//    func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
//        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
//            completion?()
//        }
//        alertController.addAction(okAction)
//        present(alertController, animated: true, completion: nil)
//    }
    
    func showAlert(title: String?, message: String?, preferredStyle: UIAlertController.Style = .alert, actions: [UIAlertAction]? = nil, completion: (() -> Void)? = nil) {
        var responder: UIResponder? = self
        while let nextResponder = responder?.next {
            if let viewController = nextResponder as? UIViewController {
                let alertController = UIAlertController(title: title, message: message, preferredStyle: preferredStyle)
                if let actions = actions {
                    for action in actions {
                        alertController.addAction(action)
                    }
                } else {
                    alertController.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
                }
                viewController.present(alertController, animated: true, completion: completion)
                return
            }
            responder = nextResponder
        }
        fatalError("No view controller found for presenting alert.")
    }
    
//    func presentAttachmentsAlert(from anchorView: UIView, completion: ((String) -> Void)? = nil) {
//        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
//        
//        let galleryAction = UIAlertAction(title: "PHOTOGALLERY".localized, style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            
//            completion?(AttachmentsType.PHOTO.rawValue)
//        })
//        
//        let cameraAction = UIAlertAction(title:  "CAMERA".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            completion?(AttachmentsType.CAMERA.rawValue)
//        })
//        
//        let documentAction = UIAlertAction(title:  "DOCUMENTS".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            completion?(AttachmentsType.DOCUMENTS.rawValue)
//        })
//        
//        alertController.addAction(galleryAction)
//        alertController.addAction(cameraAction)
//        alertController.addAction(documentAction)
//        
//        
//        
//        if let popoverController = alertController.popoverPresentationController {
//            popoverController.sourceView = anchorView
//            popoverController.sourceRect = anchorView.bounds
//            popoverController.permittedArrowDirections = .down
//        }
//        
//        if let viewController = anchorView.window?.rootViewController {
//            viewController.present(alertController, animated: true, completion: nil)
//        }
//    }
    
//    func presentPhotoAttachmentsAlert(from anchorView: UIView, completion: ((String) -> Void)? = nil) {
//        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
//        
//        let galleryAction = UIAlertAction(title: "PHOTOGALLERY".localized, style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            
//            completion?(AttachmentsType.PHOTO.rawValue)
//        })
//        
//        let cameraAction = UIAlertAction(title:  "CAMERA".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            completion?(AttachmentsType.CAMERA.rawValue)
//        })
//        
//        alertController.addAction(galleryAction)
//        alertController.addAction(cameraAction)
//        
//        
//        
//        if let popoverController = alertController.popoverPresentationController {
//            popoverController.sourceView = anchorView
//            popoverController.sourceRect = anchorView.bounds
//            popoverController.permittedArrowDirections = .down
//        }
//        
//        if let viewController = anchorView.window?.rootViewController {
//            viewController.present(alertController, animated: true, completion: nil)
//        }
//    }
    
    var parentViewController: UIViewController? {
        var responder: UIResponder? = self
        while let nextResponder = responder?.next {
            if let viewController = nextResponder as? UIViewController {
                return viewController
            }
            responder = nextResponder
        }
        return nil
    }
    
}

/// UILocalizable protocol defines property and method for localisation support
protocol UILocalizable {
    var localizableKey: String? { get set}
    func refreshLocalizableText()
}

/// AssociatedKeys class used to store the localisation string key
fileprivate struct AssociatedKeys {
    static var UniqueIdentifier = "Associated_Key_UniqueIdentifier"
}

/// UIView extension to support the localisation key configuration from the storyboard and code
@IBDesignable extension UIView: UILocalizable {
    /// Localizations string key
    @IBInspectable var localizableKey:String? {
        get{
            return objc_getAssociatedObject(
                self,
                &AssociatedKeys.UniqueIdentifier
            ) as? String
        }
        set {
            objc_setAssociatedObject(
                self,
                &AssociatedKeys.UniqueIdentifier,
                newValue as NSString?,
                .OBJC_ASSOCIATION_RETAIN_NONATOMIC
            )
            refreshLocalizableText()
        }
    }
    
    /// Update the display text based on the localization string key assigned in the localizableKey parameters
    func refreshLocalizableText() {
        guard let key = localizableKey, !key.isEmpty else {
            return
        }
        if let button = self as? UIButton {
            button.setTitle(key.localized, for: .normal)
        }  else if let textField = self as? UITextField {
            textField.placeholder = key.localized
        } else if let textView = self as? UITextView {
            textView.text = key.localized
        } else if let label = self as? UILabel {
            label.text = key.localized
        }
    }
    
    
    func clearRemoveView() {
        self.borderColor = UIColor.clear
        self.borderWidth = 1
    }
    
    /// Update the display text from settings
    func refreshLocalizable() {
        if let button = self as? UIButton {
            if let key = button.localizableKey {
                button.setTitle(key.localized, for: .normal)
            }
        }  else if let textField = self as? UITextField {
            if let key = textField.localizableKey {
                textField.placeholder = key.localized
            }
        } else if let textView = self as? UITextView {
            if let key = textView.localizableKey {
                textView.text = key.localized
            }
        } else if let label = self as? UILabel {
            if let key = label.localizableKey {
                label.text = key.localized
            }
        }else if subviews.count > 0 {
            for subview in subviews {
                subview.refreshLocalizable()
            }
        }
    }
    
    /// Get all Subviews
    /// - Parameters:
    /// - parenView: parent view of type UIView
    class func getAllSubviews<T: UIView>(from parenView: UIView) -> [T] {
        return parenView.subviews.flatMap { subView -> [T] in
            var result = getAllSubviews(from: subView) as [T]
            if let view = subView as? T { result.append(view) }
            return result
        }
    }
    
    /// Get all Subviews
    /// - Parameters:
    /// - parenView: parent view of type UIView
    /// - types: array of UIView.Type
    class func getAllSubviews(from parenView: UIView, types: [UIView.Type]) -> [UIView] {
        return parenView.subviews.flatMap { subView -> [UIView] in
            var result = getAllSubviews(from: subView) as [UIView]
            for type in types {
                if subView.classForCoder == type {
                    result.append(subView)
                    return result
                }
            }
            return result
        }
    }
    
    func getAllSubviews<T: UIView>() -> [T] { return UIView.getAllSubviews(from: self) as [T] }
    func get<T: UIView>(all type: T.Type) -> [T] { return UIView.getAllSubviews(from: self) as [T] }
    func get(all types: [UIView.Type]) -> [UIView] { return UIView.getAllSubviews(from: self, types: types) }
    
    // Using a function since `var image` might conflict with an existing variable
    // (like on `UIImageView`)
    func asImage() -> UIImage {
        let renderer = UIGraphicsImageRenderer(bounds: bounds)
        return renderer.image { rendererContext in
            layer.render(in: rendererContext.cgContext)
        }
    }
}

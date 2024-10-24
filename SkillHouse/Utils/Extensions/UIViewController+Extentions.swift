
import Foundation
import UIKit
import AVFoundation
import AVKit
import MobileCoreServices

/// protocol of SetSelectedImageDelegate
protocol SetSelectedImageDelegate {
    func setSelectedImage(image : UIImage)
}

/// Extension of UIViewController
/// It is useful feature that helps in adding more functionality to an existing Class
extension UIViewController {
    
    /// Function used to create banner section
    /// - Returns: NSCollectionLayoutSection
    func firstLayoutSection() -> NSCollectionLayoutSection {
        let expectedBannerSize = CGSize(width: 350, height: 300)
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        let expectedWidth = UIScreen.main.bounds.width
        let expectedHeight = expectedBannerSize.aspectRatioHeight(for: expectedWidth)
        let groupSize = NSCollectionLayoutSize(widthDimension: .absolute(expectedWidth), heightDimension: .absolute(expectedHeight))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets.trailing = 24
        section.orthogonalScrollingBehavior = .continuous
        return section
    }
    
    func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        }
        alertController.addAction(okAction)
        present(alertController, animated: true, completion: nil)
    }
    
    func showAlertWithCancel(title: String, message: String, completion: (() -> Void)? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        alertController.addAction(cancelAction)
        alertController.addAction(okAction)
        present(alertController, animated: true, completion: nil)
    }
    
    func showAlert(title: String, message: String, stopCompletion: (() -> Void)? = nil, cancelCompletion: (() -> Void)? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        let stopAction = UIAlertAction(title: "Stop", style: .destructive) { _ in
            stopCompletion?()
        }
        alertController.addAction(stopAction)
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel) { _ in
            cancelCompletion?()
        }
        alertController.addAction(cancelAction)
        
        present(alertController, animated: true, completion: nil)
    }
    
    func showAlertWithBle(title: String, message: String, noCompletion: (() -> Void)? = nil, disconnectCompletion: (() -> Void)? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        let stopAction = UIAlertAction(title: "No", style: .default) { _ in
            noCompletion?()
        }
        alertController.addAction(stopAction)
        
        let cancelAction = UIAlertAction(title: "Disconnect Device".localized, style: .destructive) { _ in
            disconnectCompletion?()
        }
        alertController.addAction(cancelAction)
        
        present(alertController, animated: true, completion: nil)
    }
    
    /// Functionused to create sale, upcomming, and past section
    /// - Returns: NSCollectionLayoutSection
//    func secondLayoutSection() -> NSCollectionLayoutSection {
//        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
//            let item = NSCollectionLayoutItem(layoutSize: itemSize)
//            let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.45), heightDimension: .fractionalWidth(0.75))
//            let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
//            group.contentInsets = .init(top: 17, leading: 0, bottom: 30, trailing: 16)
//            let section = NSCollectionLayoutSection(group: group)
//            section.contentInsets.leading = 24
//            section.orthogonalScrollingBehavior = .continuous
//            section.boundarySupplementaryItems = [
//              NSCollectionLayoutBoundarySupplementaryItem(layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .estimated(44)), elementKind: CollectionViewIdentifiers.storeCategoryHeaderReusableView.rawValue , alignment: .topLeading)
//            ]
//            section.boundarySupplementaryItems.first?.contentInsets = .init(top: 0, leading: -30, bottom: 0, trailing: 12)
//            return section
//    }
    
    /// Function used to create layout of top artist section
    /// - Returns: NSCollectionLayoutSection
//    func thirdLayoutSection() -> NSCollectionLayoutSection {
//
//        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
//        let item = NSCollectionLayoutItem(layoutSize: itemSize)
//        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1/3.2), heightDimension: .fractionalWidth(1/1.9))
//        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
//        group.contentInsets = .init(top: 19, leading: 0, bottom: 24, trailing: 24 )
//        let section = NSCollectionLayoutSection(group: group)
//        section.orthogonalScrollingBehavior = .continuous
//        section.contentInsets = .init(top: 0, leading: 24, bottom: 0, trailing: 0)
//        section.boundarySupplementaryItems = [
//            NSCollectionLayoutBoundarySupplementaryItem(layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .estimated(44)), elementKind: CollectionViewIdentifiers.storeCategoryHeaderReusableView.rawValue , alignment: .topLeading)
//        ]
//        section.boundarySupplementaryItems.first?.contentInsets = .init(top: 0, leading: -24, bottom: 0, trailing: 12)
//        return section
//    }
    
    /// Check the User authentication status
    /// - Parameters:
    /// - completion: Closure to notify the user authentication status
//    func isValidUser(completion: @escaping UserAuthStatusClosure) {
//        if UserDefaultManager.share.getBoolUserDefaultValue(key: .isUserLogin) {
//            completion(true)
//        } else {
//            let authClosure: UserAuthStatusClosure = { (status) in
//                let matchedViewController = self.navigationController?.viewControllers.first(where: { controller in
//                    controller == self
//                })
//                if matchedViewController != nil {
//                    self.navigationController?.popToViewController(self, animated: true)
//                } else {
//                    self.navigationController?.popToRootViewController(animated: true)
//                }
//
//                completion(status)
//            }
//            userAuthStatusClosure = authClosure
//            showLoginScreen()
//        }
//    }
    
    /// Shows the Login screen
//    func showLoginScreen() {
//        pushViewController(controllerID: .loginVC, storyBoardID: .main)
//    }
    
    /// Push view controller with load data
    /// - Parameters:
    ///   - Storyboard: Storyboard in StoryBoardIdentifiers
    ///   - ViewController: ViewController in ViewControllerIdentifiers
    ///   - Returns: vc in UIViewController
    func loadViewController(Storyboard: StoryBoardIdentifiers, ViewController:ViewControllerIdentifiers) -> UIViewController {
        let storyBoard = UIStoryboard(name: Storyboard.rawValue, bundle: nil)
        let vc = storyBoard.instantiateViewController(withIdentifier: ViewController.rawValue)
        return vc
    }
    
    /// Push view controller
    /// - Parameters:
    ///   - controllerID: controllerID in ViewControllerIdentifiers
    ///   - storyBoardID: storyBoardID in StoryBoardIdentifiers
    func pushViewController(controllerID: ViewControllerIdentifiers, storyBoardID : StoryBoardIdentifiers) {
        let storyBoard = UIStoryboard(name: storyBoardID.rawValue, bundle: nil)
        let viewController = storyBoard.instantiateViewController(identifier: controllerID.rawValue)
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    /// Present view controller
    /// - Parameters:
    ///   - controllerID: controllerID in ViewControllerIdentifiers
    ///   - storyBoardID: storyBoardID in StoryBoardIdentifiers
//    func presentViewController(controllerID: ViewControllerIdentifiers, storyBoardID : StoryBoardIdentifiers, animated: Bool = true) {
//        let storyBoard = UIStoryboard(name: storyBoardID.rawValue, bundle: nil)
//        let viewController = storyBoard.instantiateViewController(identifier: controllerID.rawValue)
//        viewController.modalPresentationStyle = .fullScreen
//        self.present(viewController, animated: animated, completion: nil)
//    }
    
    /// Present transparent view controller over the current screen
    /// - Parameters:
    ///   - viewController: Instance of UIViewController to present in the current context
    func presentInCurrentContext(viewController: UIViewController, animated: Bool = true) {
        viewController.modalPresentationStyle = .overCurrentContext
        self.present(viewController, animated: animated, completion: nil)
    }
    
    /// Pop view controller
    func popViewController(animation: Bool = true){
        self.navigationController?.popViewController(animated: animation)
    }
    
    /// Dismiss view controller
    func dismissViewController(animated: Bool = true){
        self.dismiss(animated: animated, completion: nil)
    }
    
    /// Dismiss view controller
    func dismissView(){
        self.dismiss(animated: false, completion: nil)
    }
    
    /// Pop to root view controller
    func popToRootViewController(){
        self.navigationController?.popToRootViewController(animated: true)
    }
    
    /// Show alert message
    /// - Parameter message: message in String
    /// - actionHandler: closure that handle alert action
//    func showAlert(message: String, actionHandler: EmptyClosure? = nil) {
//        var msg = message.contains("request timed out") || message.contains("data connection is not currently allowed.") ? Localizable.General.noInternet : message
//        if msg.contains("URLSessionTask") || msg.contains("NSURLErrorDomain"){
//            msg = Localizable.General.genericError
//        }
//        let alert = UIAlertController(title: Localizable.General.alert, message: msg, preferredStyle: UIAlertController.Style.alert)
//        alert.addAction(UIAlertAction(title: Localizable.General.ok, style: UIAlertAction.Style.default){ _ in
//            actionHandler?()
//        })
//        self.present(alert, animated: true, completion: nil)
//    }
    
    /// Show alert message with action
    /// - Parameters:
    ///   - message: message in string
    ///   - buttonText: button title in string default value is Ok.
    ///   - completionBlock : To perform action on button tap.
//    func showAlertWithAction(message : String, buttonText : String = Localizable.General.ok, completionBlock : @escaping()->())  {
//        let alert = UIAlertController(title: Localizable.General.alert, message: message, preferredStyle: UIAlertController.Style.alert)
//        alert.addAction(UIAlertAction(title: buttonText, style: .default, handler: { (_) in
//            completionBlock()
//        }))
//        self.present(alert, animated: true, completion: nil)
//    }
    
    /// Show alert message with action
    /// - Parameters:
    ///   - message: message in string
    ///   - buttonText: button title in string default value is Ok.
    ///   - completionBlock : To perform action on button tap.
//    func showAlertWithTwoAction(message: String, buttonText: String = Localizable.General.ok, completionBlock : @escaping()->())  {
//        let alert = UIAlertController(title: message, message: "", preferredStyle: UIAlertController.Style.alert)
//        alert.addAction(UIAlertAction(title: buttonText, style: .default, handler: { (_) in
//            completionBlock()
//        }))
//        alert.addAction(UIAlertAction(title: Localizable.General.cancel, style: .cancel, handler: nil))
//        self.present(alert, animated: true, completion: nil)
//    }
//
    /// Hide navigation bar back item
    func hideNavigationBarBackItem() {
        self.navigationItem.setHidesBackButton(true, animated: true)
    }
    
    /// Show || Hide navigation bar
    /// - Parameter data: data in Bool
//    func hideNavigationBar(data: Bool) {
//        
//        self.navigationController?.isNavigationBarHidden = data
//        self.navigationController?.setNavigationBarHidden(data, animated: false)
//        self.navigationController?.navigationBar.tintColor = UIColor.appBlackColor ?? .black
//    }
    
    /// Hide navigation bar title
    func setBackButtonTitleHide(){
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationController?.navigationBar.backItem?.backButtonTitle = ""
    }
    
    /// Set custom back button in navigation bar
//    func setBackButton(){
//        let backImage : UIImage = .Navigation.navigationBack
//        self.navigationController?.navigationBar.backIndicatorImage = backImage
//        self.navigationController?.navigationBar.backIndicatorTransitionMaskImage = backImage
//    }
    
    /// Set custom back and white button in navigation bar
    func setBackWhiteButton(){
//        self.navigationController?.navigationBar.backIndicatorImage = UIImage(named: "back_navigation")
//        self.navigationController?.navigationBar.tintColor = .white
//        self.navigationController?.navigationBar.backIndicatorTransitionMaskImage = UIImage(named: "back_navigation")
    }
    
    /// Shows the navigation back button
//    func showNavigationBackButton() {
//        self.setLeftBarButtonItem(image: .Navigation.navigationBack, selector: #selector(navigationBackButtonClicked), identifier: Identifiers.Common.navigationBack)
//    }
    
    /// Configure the Navigation bar style for only Title
    /// - Parameters:
    /// - title: title in String
//    func configureAppNavigationbarTitleStyle(title: String? = nil) {
//
//        setTitleColor(textColor: .primaryColor!, background: .white)
//        if let title = title {
//            self.title = title
//        }
//        navigationController?.navigationBar.dropShadow(offset: CGSize(width: 0, height: 4))
//    }
    
    /// Configure the Navigation bar style to default style
    /// - Parameters:
    /// - title: title in String
    /// - isShowBackButton: is show back button in Bool
//    func configureAppNavigationbarStyle(title: String? = nil, isShowBackButton: Bool = true) {
//        if isShowBackButton {
//            showNavigationBackButton()
//        } else {
//            hideNavigationBarBackItem()
//        }
//        setTitleColor(textColor: .primaryColor!, background: .white)
//        if let title = title {
//            self.title = title
//        }
//        navigationController?.navigationBar.dropShadow(offset: CGSize(width: 0, height: 4))
//    }
    
    /// Triggered while tapping the back button
   @objc func navigationBackButtonClicked() {
        popViewController()
    }
    
    /// Present from XIB UIView
    /// - Parameters:
    ///   - viewController: viewController in UIViewController
    ///   - view: view in UIView
    func embed(_ viewController:UIViewController, inView view:UIView){
        viewController.willMove(toParent: self)
        viewController.view.frame = view.bounds
        view.addSubview(viewController.view)
        self.addChild(viewController)
        viewController.didMove(toParent: self)
    }
    
    /// Set Rightbar Button Item
    /// - Parameters:
    ///   - rightBarTitle: rightBarTitle in String
    ///   - target: target in Any
    ///   - selector: selector in Selector
    ///   - fontColor: fontColor in UIColor
//    func setRightBarButtonItem(rightBarTitle: String, target: Any, selector:Selector, fontColor: UIColor? = .black, font: UIFont = .SFProText.regular(for: FontSize.size_14)) {
//        setTransPerantNavigationBar()
//        let rightBarButtonItem = UIBarButtonItem(title: rightBarTitle, style: .done, target: target, action: selector)
//        rightBarButtonItem.setTitleTextAttributes([NSAttributedString.Key.font : font,NSAttributedString.Key.foregroundColor : fontColor ?? .black], for: .normal)
//        self.navigationItem.rightBarButtonItem = rightBarButtonItem
//    }
    
    /// this func used for navigation bar title
    /// - Parameter navTitle: navTitle in NavigationBarTitleIdentifiers
//    func setUpNavigationBarTitle(navTitle: NavigationBarTitleIdentifiers) {
//        self.title = navTitle.rawValue
//    }
   
    /// Set TransPerantNavigationBar
    /// - Parameter color: color in UIColor
    /// - setShadow: setShadow in Bool
//    func setTransPerantNavigationBar(color: UIColor = UIColor.appBlackColor ?? .black, setShadow: Bool = false) {
//        let navBarAppearance = UINavigationBarAppearance()
//        navBarAppearance.configureWithOpaqueBackground()
//        if setShadow == false{
//            navBarAppearance.shadowColor = .clear
//        }else{
//            navBarAppearance.shadowColor = .gray
//        }
//        navBarAppearance.backgroundColor = color
//        navBarAppearance.titleTextAttributes = [NSAttributedString.Key.font: UIFont(name: FontName.semiBold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_16))!, NSAttributedString.Key.foregroundColor: UIColor.white]
//        self.setBackButtonTitleHide()
//        let backImage = UIImage(named: "back_navigation")
//        navBarAppearance.setBackIndicatorImage(backImage, transitionMaskImage: backImage)
//        navigationController?.navigationBar.standardAppearance = navBarAppearance
//        navigationController?.navigationBar.compactAppearance = navBarAppearance
//        navigationController?.navigationBar.scrollEdgeAppearance = navBarAppearance
//    }
    
    /// Setup LeftSide TitleNavigationBar
    /// - Parameters:
    ///   - title: title in String
    ///   - textColor: textColor in UIColor
    ///   - font: font in UIFont
//    func setUpLeftSideTitleNavigationBar(title: String, textColor: UIColor, font: UIFont) {
//        self.setTransPerantNavigationBar(color: UIColor.appBlackColor ?? .black)
//        self.navigationItem.leftBarButtonItem = nil
//        let longTitleLabel = UILabel()
//        longTitleLabel.text = title
//        longTitleLabel.textColor = textColor
//        longTitleLabel.font = font
//        longTitleLabel.sizeToFit()
//        let leftItem = UIBarButtonItem(customView: longTitleLabel)
//        self.navigationItem.leftBarButtonItem = leftItem
//    }
//
    /// Set navigationBar UIStatusBarStyle
    /// - Parameters:
    ///   - color: color in UIColor
    ///   - style: style in UIStatusBarStyle
//    func setUpNavigationBar(color: UIColor, style: UIStatusBarStyle) {
//        self.setTransPerantNavigationBar(color: color)
////        UIApplication.shared.statusBarStyle = style
//    }
    
    /// Set Rightbar Button with multiple Items
    /// - Parameters:
    ///   - rightBarImage1: rightBarImage1 in UIImage
    ///   - rightBarImage2: rightBarImage2 in UIImage
    ///   - target: target in Any
    ///   - selector1: selector1 in Selector
    ///   - selector2: selector2 in Selector
    ///   - barColor: barColor in UIColor
//    func setRightBarButtonMultipleItems(rightBarImage1: UIImage, rightBarImage2: UIImage, target: Any, selector1:Selector, selector2: Selector, barColor: UIColor , setShadow: Bool = false, identifier1: String? = nil, identifier2: String? = nil) {
//        self.setTransPerantNavigationBar(color: barColor,setShadow: setShadow)
//        let button1  = UIBarButtonItem(image: rightBarImage1,  style: .plain, target: target, action: selector1)
//        let button2  = UIBarButtonItem(image: rightBarImage2,  style: .plain, target: target, action: selector2)
//        button2.imageInsets.left = 20
//        button1.accessibilityIdentifier = identifier1
//        button2.accessibilityIdentifier = identifier2
//        navigationItem.rightBarButtonItems = [button1, button2]
//
//    }
    
    //Following variable is used to check if current controller is present or push...
//    var isModal: Bool {
//
//            let presentingIsModal = presentingViewController != nil
//            let presentingIsNavigation = navigationController?.presentingViewController?.presentedViewController == navigationController
//            let presentingIsTabBar = tabBarController?.presentingViewController is UITabBarController
//
//            return presentingIsModal || presentingIsNavigation || presentingIsTabBar
//    }
    
    
    /// Set Rightbar Button with multiple Items
    /// - Parameters:
    ///   - rightBarImage1: rightBarImage1 in UIImage
    ///   - rightBarImage2: rightBarImage2 in UIImage
    ///   - rightBarImage3: rightBarImage3 in UIImage
    ///   - target: target in Any
    ///   - selector1: selector1 in Selector
    ///   - selector2: selector2 in Selector
    ///   - selector3: selector3 in Selector
    ///   - barColor: barColor in UIColor
//    func setRightBarButtonThreeItems(rightBarImage1: UIImage, rightBarImage2: UIImage, rightBarImage3: UIImage, target: Any, selector1:Selector, selector2: Selector, selector3: Selector, barColor: UIColor) {
//        self.setTransPerantNavigationBar(color: barColor)
//        let button1  = UIBarButtonItem(image: rightBarImage1,  style: .plain, target: target, action: selector1)
//        let button2  = UIBarButtonItem(image: rightBarImage2,  style: .plain, target: target, action: selector2)
//        let button3  = UIBarButtonItem(image: rightBarImage3,  style: .plain, target: target, action: selector3)
//        navigationItem.rightBarButtonItems = [button1, button2, button3]
//    }
    
    /// Set Rightbar Button with multiple Items
    /// - Parameters:
    ///   - rightBarImage1: rightBarImage1 in UIImage
    ///   - rightBarImage2: rightBarImage2 in UIImage
    ///   - target: target in Any
    ///   - selector1: selector1 in Selector
    ///   - selector2: selector2 in Selector
    ///   - barColor: barColor in UIColor
    func setRightBarButtonItems(rightBarImage1: UIImage, rightBarImage2: UIImage, target: Any, selector1:Selector, selector2: Selector, barColor: UIColor) {
        let button1  = UIBarButtonItem(image: rightBarImage1,  style: .plain, target: target, action: selector1)
        let button2  = UIBarButtonItem(image: rightBarImage2,  style: .plain, target: target, action: selector2)
        navigationItem.rightBarButtonItems = [button1, button2]
    }
    
    /// Set Title Color
    /// - Parameters:
    ///   - textColor: textColor in UIColor
    ///   - background: background in UIColor
//    func setTitleColor(textColor:UIColor,background: UIColor){
//        if #available(iOS 13.0, *) {
//            let appearance = UINavigationBarAppearance()
//            appearance.configureWithOpaqueBackground()
//            appearance.backgroundColor = background
//            appearance.titleTextAttributes = [.foregroundColor: textColor,.font: UIFont(name: FontName.sFBold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_18))!] // With a red background, make the title more readable.
//            navigationController?.navigationBar.standardAppearance = appearance
//            navigationController?.navigationBar.scrollEdgeAppearance = appearance
//            navigationController?.navigationBar.compactAppearance = appearance // For iPhone small navigation bar in landscape.
//        } else {
//            navigationController?.navigationBar.barTintColor = background
//            navigationController?.navigationBar.tintColor = textColor
//            navigationController?.navigationBar.titleTextAttributes = [.foregroundColor: textColor,.font: UIFont(name: FontName.sFBold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_18))!]
//        }
//        navigationController?.navigationBar.accessibilityIdentifier = Identifiers.Common.navigationTitle
//    }
    
    //MARK: - Set Left Bar Button Item By Tag
    /// - Parameters:
    ///   - image: image in UIImage
    ///   - tag: tag in Int
    ///   - selector: selector in Selector type
//    func setLeftBarButtonItem(image: UIImage, tag:Int = 0, selector:Selector, identifier: String? = nil) {
//        let btnLeftMenu: UIButton = UIButton()
//        btnLeftMenu.setImage(image, for: UIControl.State())
//        btnLeftMenu.addTarget(self, action: selector, for: UIControl.Event.touchUpInside)
//        btnLeftMenu.frame = CGRect(x: 0, y: 0, width: 44, height: 44)
//        btnLeftMenu.accessibilityIdentifier = identifier
//        setLeftBarButtonItem(view: btnLeftMenu)
//    }
    
    /// Sets custom view as left bar button items
    /// - Parameters:
    ///   - view: view in UIViews
    func setLeftBarButtonItem(view: UIView) {
        let barButton = UIBarButtonItem(customView: view)
        self.navigationItem.leftBarButtonItem = barButton
    }
    
    //MARK: - Set Center Bar Button Item By Tag
    /// - Parameters:
    ///   - image: image in UIImage
    ///   - title: title in String
    ///   - selector: selector in Selector type
//    func setCenterBarButtonItem(image: UIImage, title: String = CategoryType.TA.rawValue, selector:Selector, identifier: String? = nil) {
//        if let subviews = self.navigationItem.titleView?.subviews {
//            for view in subviews {
//                if let btn = view as? UIButton {
//                    if title == CategoryType.NFT.rawValue {
//                        btn.setTitle(Localizable.General.nft_art, for: .normal)
//                    } else if title == CategoryType.TA.rawValue {
//                        btn.setTitle(Localizable.Tab.tab_physical_art, for: .normal)
//                    } else {
//                        btn.setTitle(Localizable.General.goodsArt, for: .normal)
//                    }
//                    btn.accessibilityIdentifier = identifier
//                }
//            }
//        } else {
//            let buttonView = UIView(frame: CGRect(x: 0, y: 0, width: 150, height: 27))
//            let btnCenterMenu = UIButton()
//            var updateTitle = String()
//            if title == CategoryType.NFT.rawValue {
//                updateTitle = Localizable.General.nft_art
//            } else if title == CategoryType.TA.rawValue {
//                updateTitle = Localizable.Tab.tab_physical_art
//            } else {
//                updateTitle = Localizable.General.goodsArt
//            }
//            btnCenterMenu.isUserInteractionEnabled = false
//            btnCenterMenu.setTitle(updateTitle, for: .normal)
//            btnCenterMenu.setTitleColor(.black, for: .normal)
////            btnCenterMenu.setImage(image, for: .normal)
//            btnCenterMenu.semanticContentAttribute = .forceRightToLeft
////            btnCenterMenu.imageEdgeInsets.left = 10
//            btnCenterMenu.titleLabel?.font = UIFont(name: FontName.sFBold.rawValue, size: 18.0)
//            btnCenterMenu.addTarget(self, action: selector, for: .touchUpInside)
//            btnCenterMenu.frame = buttonView.frame
//            buttonView.addSubview(btnCenterMenu)
//            self.navigationItem.titleView = buttonView
//            btnCenterMenu.accessibilityIdentifier = identifier
//        }
//    }
    
    //MARK: - Set Right Bar Button Item By Tag
    /// - Parameters:
    ///   - image: image in UIImage
    ///   - tag: tag in Int
    ///   - selector: selector in Selector type
//    func setRightBarButtonItem(image: UIImage, tag:Int = 0, selector:Selector) {
//        let btnLeftMenu: UIButton = UIButton()
//        btnLeftMenu.setImage(image, for: UIControl.State())
//        btnLeftMenu.addTarget(self, action: selector, for: UIControl.Event.touchUpInside)
//        btnLeftMenu.frame = CGRect(x: 0, y: 0, width: 33/2, height: 33/2)
//        let barButton = UIBarButtonItem(customView: btnLeftMenu)
//        self.navigationItem.rightBarButtonItem = barButton
//    }
    
    //MARK: - Set Right Bar Button Item with Title
    /// - Parameters:
    ///   - title: title in String
    ///   - selector: selector in Selector type
//    func setRightBarButtonItem(title: String, selector:Selector, fontColor: UIColor? = .black, font: UIFont = .SFProText.regular(for: FontSize.size_14)) {
//        let btnRight: UIButton = UIButton()
//        btnRight.setTitle(title, for: .normal)
//        btnRight.addTarget(self, action: selector, for: .touchUpInside)
//        btnRight.frame = CGRect(x: 0, y: 0, width: 50, height: 33/2)
//        btnRight.setTitleColor(fontColor, for: .normal)
//        btnRight.titleLabel?.font = font
//        let barButton = UIBarButtonItem(customView: btnRight)
//        self.navigationItem.rightBarButtonItem = barButton
//    }
//
    //MARK: - Set Right Bar Button Item By Tag
    /// - Parameters:
    ///   - image: image in UIImage
    ///   - tag: tag in Int
    ///   - target: target in Any
    ///   - selector: selector in Selector type
    func setRightBarButtonItem(image: UIImage, tag:Int = 0, target: Any, selector:Selector) -> UIBarButtonItem {
        let rightBarButtonItem = UIBarButtonItem(image: image,  style: .plain, target: target, action: selector)
        rightBarButtonItem.tag = tag
        return rightBarButtonItem
    }
    
    //MARK: - Set Right Bar Button Item with custom view
    /// - Parameters:
    ///   - view: view in UIViews
    func setRightBarButtonItem(view: UIView) {
        let rightBarButtonItem = UIBarButtonItem(customView: view)
        self.navigationItem.rightBarButtonItem = rightBarButtonItem
    }
    
    //MARK: - Remove Right Bar Button Item By Tag
    /// - Parameters:
    ///   - itemTag: itemTag in Int
    func removeBarButtonItemByTag(itemTag: Int) {
        if let index = self.navigationItem.rightBarButtonItems?.firstIndex(where: { $0.tag == itemTag}){
            self.navigationItem.rightBarButtonItems?.remove(at: index)
        }
    }
    
    //MARK: - Add Right Bar Button Item By Tag
    /// - Parameters:
    ///   - barButton: barButton in UIBarButtonItem
    ///   - itemTag: itemTag in Int
    ///   - position: position in Int
    func addBarButtonItemByTag(barButton:UIBarButtonItem, itemTag:Int, position: Int) {
        if let index = self.navigationItem.rightBarButtonItems?.firstIndex(where: { $0.tag == itemTag}){
            self.navigationItem.rightBarButtonItems?.remove(at: index)
            self.navigationItem.rightBarButtonItems?.insert(barButton, at: index)
        }else{
            self.navigationItem.rightBarButtonItems?.insert(barButton, at: position)
        }
    }
    
    //MARK: - Add Left Bar Button Item By Tag
    /// - Parameters:
    ///   - barButton: barButton in UIBarButtonItem
    ///   - itemTag: itemTag in Int
    ///   - position: position in Int
    func addLeftBarButtonItemByTag(barButton:UIBarButtonItem,itemTag:Int, position: Int) {
        if let index = self.navigationItem.leftBarButtonItems?.firstIndex(where: { $0.tag == itemTag}){
            self.navigationItem.leftBarButtonItems?.remove(at: index)
            self.navigationItem.leftBarButtonItems?.insert(barButton, at: index)
        }else{
            self.navigationItem.leftBarButtonItems?.insert(barButton, at: position)
        }
    }
    
    /// this func used for hide left right navigation bar item
    func hideNavItems() {
      navigationItem.setLeftBarButtonItems(nil, animated: true)
      navigationItem.setRightBarButtonItems(nil, animated: true)
    }
    
    //MARK: - Common screens navigation
    /// Shows the Store Art or Trade details page based on the status
    /// - Parameters:
    /// - artId: Art id of the Art
    /// - status: Status of the Art
//    func showArtDetails(artId: String?, status: OnSaleArtStatus?) {
//        if status == .pastSale {
//            showTradeDetailScreen(artId: artId)
//        } else {
//            showStoreArtDetails(artId: artId)
//        }
//    }
    
    /// Shows the Store Art or Trade details page based on the status
    /// - Parameters:
    /// - artId: Art id of the Art
    /// - status: Status of the Art
    /*func showArtDetails(artId: String?, isTrade: Bool?) {
        if isTrade ?? false {
            showTradeDetailScreen(artId: artId)
        } else {
            showStoreArtDetails(artId: artId)
        }
    }*/
    
    /// Shows the store arts details
    /// - Parameters:
    /// - art: Art details to display
//    func showStoreArtDetails(artId: String?) {
//        guard let vc = self.loadViewController(Storyboard: .profile, ViewController: .storeArtDetails) as? StoreArtDetailsViewController else {
//            return
//        }
//        vc.artId = artId
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
    
    /// Show the Artist details screen
    /// - Parameters:
    /// - details: Artist details to display
//    func showArtistDetails(details: ArtistDetails) {
//        guard let vc = self.loadViewController(Storyboard: .store, ViewController: .ArtistDetails) as? ArtistDetailsViewControllerV2 else {
//            return
//        }
//        vc.artistId = details.id
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
    
    /// Show the Select Piece screen
    /// - Parameters:
    /// - artId: id of the Art to display
//    func showSelectPieceScreen(artId: String) {
//        isValidUser { success in
//            if success {
//                if !UserDefaultManager.share.isKYCVerified {
//                    self.showKYCNotVerifiedAlert()
//                    return
//                }
//
//                showLoader()
//                self.getArtDetail(artID: artId) { artdetailsModel, msg in
//                    hideLoader()
//                    if let artdetail = artdetailsModel?.art {
//                        guard let vc = self.loadViewController(Storyboard: .store, ViewController: .selectPieceViewController) as? SelectPieceViewController else {
//                            return
//                        }
//                        let viewModel = SelectPieceViewModel(art: artdetail)
//                        vc.viewModel = viewModel
//                        self.navigationController?.pushViewController(vc, animated: true)
//                    } else {
//                        self.showAlert(message: msg)
//                    }
//                }
//            }
//        }
//    }
    
    /// Show the Art checkout screen
    /// - Parameters:
    /// - details: Artist details to display
//    func showArtCheckoutScreen(artId: String?) {
//        isValidUser { success in
//            if success {
//                if !UserDefaultManager.share.isKYCVerified {
//                    self.showKYCNotVerifiedAlert()
//                    return
//                }
//
//                showLoader()
//                self.getArtDetail(artID: artId ?? "") { artdetailsModel, msg in
//                    hideLoader()
//                    if let artdetail = artdetailsModel?.art {
//                        guard let vc = self.loadViewController(Storyboard: .profile, ViewController: .checkoutView) as? CheckoutViewController else {
//                            return
//                        }
//                        vc.storeArtDetails = artdetail
//                        self.navigationController?.pushViewController(vc, animated: true)
//                    } else {
//                        self.showAlert(message: msg)
//                    }
//                }
//            }
//        }
//
//    }
    
    /// Hide Keyboard when tap on screen
    func hideKeyboardWhenTappedAround() {
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }

    /// - Parameters:
    /// - flow: flow of type PersonalVerificationFlow
//    func showProfileVerificationScreen(flow: KYCVerificationFlow) {
//        guard let vc = self.loadViewController(Storyboard: .profile, ViewController: .kycVerificationInfo) as? KYCVerificationInfoViewController else {
//            return
//        }
//        vc.verificationflow = flow
//        vc.accountType = ProfileArtistViewModel.shared.userProfile?.accountType == .company ? .company : .personal
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
    
    /// shows the personal verification screen
    /// - Parameters:
    /// - flow: flow of type PersonalVerificationFlow
    /// - wallet: wallet balance type WalletBalance
//    func showWalletDepositScreen(flow: WalletFlow, wallet: FetchWalletBalanceModelDataClass?, selected : CurrencyType? = .fiatCurrency, currencyDetails: [Currency]? = nil) {
//        if !UserDefaultManager.share.isKYCVerified {
//            self.showKYCNotVerifiedAlert()
//            return
//        }
//        guard let vc = self.loadViewController(Storyboard: .wallet, ViewController: .depositViewController) as? DepositViewController else {
//            return
//        }
//        vc.currencySelect = selected
//        vc.currencyDetails = currencyDetails
//        vc.walletFlow = flow
//        vc.walletDetail = wallet
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
    
    /// Shows the trade details screen
    /// - Parameters:
    /// - artId: art id in String
//    func showTradeDetailScreen(artId: String?) {
//        guard let vc = self.loadViewController(Storyboard: .marketplace, ViewController: .tradeDetailViewController) as? TradeDetailViewController else {
//            return
//        }
//        vc.artId = artId
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
    
    /// Present Buy and Sell Popup
    /// - Parameters:
    /// - type: type of TradeType
    /// - art: art of type Art
//    func buySellPopup(_ type: TradeType, art: Art?) {
//        let oldloginStatus = UserDefaultManager.share.isUserLoggedIn
//        self.isValidUser { success in
//            if success {
//                if !UserDefaultManager.share.isKYCVerified {
//                    self.showKYCNotVerifiedAlert()
//                    return
//                }
//                if type == .buy {
//                    trackLog.trackTradeDetailBuyButton()
//                } else if type == .sell {
//                    trackLog.trackTradeDetailSellButton()
//                }
//                if type == .sell && !oldloginStatus, let artId = art?.id {
//                    self.getArtDetail(artID: artId) { (artData, message) in
//                        if let artData = artData, let art = artData.art {
//                            self.showTradePopup(type: type, art: art)
//                        } else {
//                            self.showAlert(message: message)
//                        }
//                    }
//                } else {
//                    self.showTradePopup(type: type, art: art)
//                }
//
//            }
//        }
//    }
    
    /// Shows the trade popup
    /// - Parameters:
    /// - type: type of TradeType
    /// - art: art of type Art
//    private func showTradePopup(type: TradeType, art: Art?) {
//        /*guard let vc = self.loadViewController(Storyboard: .marketplace, ViewController: .marketPlaceBuyViewController) as? MarketPlaceBuyViewController else {
//            return
//        }
//        vc.tradeType = type
//        vc.artDetails = art
//        let nav = UINavigationController(rootViewController: vc)
//        self.navigationController?.presentInCurrentContext(viewController: nav, animated: false)*/
//
//        guard let tradeViewController = self.loadViewController(Storyboard: .marketplace, ViewController: .artTradeViewController) as? ArtTradeViewController else {
//            return
//        }
//        tradeViewController.tradeType = type
//        tradeViewController.artDetails = art
//        navigationController?.pushViewController(tradeViewController, animated: true)
//    }
//
    /// Present the enlarged Art image
    /// - Parameters:
    /// - art: art of type Art
    ///  - artDetails: art details of type ArtModel
    ///  - currentArtImageIndex: current image index in Int
    /// - profileArtModel: profile art model of type ProfileArtModel
    ///  - delegate: delegate of type ImageDisplayViewControllerDelegate
//    func showEnlargedImage(art: Art? = nil,artDetails: ArtModel? = nil, currentArtImageIndex: Int = 0, profileArtModel: ProfileArtModel? = nil, delegate: ImageDisplayViewControllerDelegate? = nil) {
//        if let vc = loadViewController(Storyboard: .profile, ViewController: .imageDisplayViewController) as? ImageDisplayViewController{
//            if let artdata = art {
//                vc.imageUrls = artdata.fileurlArray
//                vc.screenTitle = artdata.name
//            } else if let artDetails = artDetails  {
//                vc.imageUrls = artDetails.fileUrls
//                vc.screenTitle = artDetails.name
//            } else {
//                vc.imageUrls = profileArtModel?.fileUrls
//                vc.screenTitle = profileArtModel?.name
//            }
//            vc.currentImageIndex = currentArtImageIndex
//            vc.modalPresentationStyle = .overFullScreen
//            vc.delegate = delegate
//            self.present(vc, animated: false, completion: nil)
//        }
//    }
//
    /// Shows the KYC not verified alert
//    func showKYCNotVerifiedAlert() {
//        self.showCustomAlert(title: Localizable.General.important, message: Localizable.General.kycNotVerified, primaryTitle: Localizable.General.verify , primaryAction: {
//            self.showProfileVerificationScreen(flow: .others)
//        }, secondaryTitle: Localizable.General.close, isShowClose: false)
//    }
    
    //MARK: - Get Art List API Integration
    /// - Parameters:
    ///  - artID: pass art ID
    ///  - Returns: art detail response or error
//    func getArtDetail(artID:String, completion: @escaping (ArtDetailData?,String) -> Void) {
//        ArtDetailsViewModel().getArtDetail(artID: artID, completion: completion)
//    }
    
    /// Show banner ad
    /// - Parameters:
    ///  - screentype: pass screen name
    //MARK: - Show Banner ad
//    func showbannerPopup(screen: ScreenType) {
//        var dayPassed = true
//        if UserDefaultManager.share.valueExists(forKey: .dontShowBannerTime) {
//            let closeDay = UserDefaultManager.share.getIntegerUserDefaultValue(key: .dontShowBannerTime)
//            let calendar = Calendar.current
//            let currentDay = calendar.dateComponents([.day], from: Date())
//            dayPassed = (closeDay < (currentDay.day ?? 0)) ? true : false
//            if dayPassed {
//                callBannerAdApi(screenType: screen.rawValue)
//            }
//        } else {
//            callBannerAdApi(screenType: screen.rawValue)
//        }
//    }
    
    /// Get banner ad
    /// - Parameters:
    ///  - screentype: pass screen name
//    //MARK: - Get Banner ad
//    func callBannerAdApi(screenType:String) {
//        showLoader()
//        NetworkManager.share.requestBannerAd(screenType: screenType, completion: { (result) in
//            hideLoader()
//            switch result{
//            case .success(let response):
//                let imageurls = response.data?.adsBanners?.fileUrls ?? []
//                if imageurls.count > 0, let viewController = self.loadViewController(Storyboard: .setting, ViewController: .adsBannerViewController) as? AdsBannerViewController {
//                    viewController.imageUrl = imageurls
//                    viewController.modalPresentationStyle = .overFullScreen
//                    self.present(viewController, animated: false, completion: nil)
//                }
//            case .failure(let error):
//                Log(error.localizedDescription)
//            }
//        })
//    }
    
    /// Shows the custom alert screen
    /// - Parameters:
    /// - title: Alert title
    /// - message:  Alert message
    /// - primaryTitle: Primary button title
    /// - primaryAction: Primary button action closure
    /// - secondaryTitle: Secondary button title
    /// - secondaryAction: Secondary button action closure
//    func showCustomAlert(title: String, message: String, primaryTitle: String? = nil, primaryAction: EmptyClosure? = nil, secondaryTitle: String? = nil, secondaryAction: EmptyClosure? = nil, isShowClose: Bool = true, isShowCopyButton: Bool = false, closeAction: EmptyClosure? = nil, textAlignment: NSTextAlignment = .left) {
//        let alertViewController = loadViewController(Storyboard: .setting, ViewController: .alertViewController) as! AlertViewController
//        alertViewController.alertTitle = title
//        alertViewController.alertMessage = message
//        alertViewController.primaryActionTitle = primaryTitle
//        alertViewController.primaryAction = primaryAction
//        alertViewController.secondaryActionTitle = secondaryTitle
//        alertViewController.secondaryAction = secondaryAction
//        alertViewController.isShowCloseButton = isShowClose
//        alertViewController.closeAction = closeAction
//        alertViewController.isShowCopyButton = isShowCopyButton
//        alertViewController.textAlignment = textAlignment
//        var presentVC: UIViewController? = self.navigationController
//        if presentVC == nil {
//            presentVC = self
//        }
//        presentVC?.presentInCurrentContext(viewController: alertViewController, animated: false)
//    }
    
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
    
    @objc func dismissMediaBroswer(sender: UIButton) {
        dismiss(animated: true)
    }
    
    func dismissAllPresentedControllers(from viewController: UIViewController? = UIApplication.shared.connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .flatMap { $0.windows }
        .first { $0.isKeyWindow }?.rootViewController, animated: Bool = false, completion: (() -> Void)? = nil) {

        // Check if the current view controller has a presented view controller
        if let presented = viewController?.presentedViewController {
            // Recursively dismiss the topmost presented view controller
            presented.dismiss(animated: animated) {
                // After dismissal, check again for any more presented view controllers
                self.dismissAllPresentedControllers(from: viewController, animated: animated, completion: completion)
            }
        } else {
            // If no more presented view controllers, call completion
            completion?()
        }
    }
}

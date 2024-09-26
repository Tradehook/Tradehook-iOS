//import UIKit
////import MWPhotoBrowser
//
//public protocol PhotoBrowser {}
//public extension PhotoBrowser where Self: UIViewController {
//    
//    func showMediaBrowser(urlStrings: [String],index: Int = 0, closeButtonAction: Selector) {
//        
//        var mwMedia = [MWPhoto]()
//        for str in urlStrings {
//            if let url = URL(string: str) {
//                let urlExtension = url.lastPathComponent
//                if urlExtension.contains(".mp4") {
//                    // Video url
//                    if let videoURL = URL(string: str) {
//                        mwMedia.append(MWPhoto(videoURL: videoURL))
//                    }
//                } else {
//                    // Image url
//                    if let imageURL = URL(string: str) {
//                        mwMedia.append(MWPhoto(url: imageURL))
//                    }
//                }
//            }
//        }
//        
//        if let browser = MWPhotoBrowser(photos: mwMedia) {
//            browser.displayActionButton = true
//            browser.displayNavArrows = false
//            browser.alwaysShowControls = true
//            browser.autoPlayOnAppear = false
//            browser.setCurrentPhotoIndex(UInt(index))
//            
//            let closeButton = UIButton(type: .custom)
//            closeButton.frame = CGRect(x: 12, y: 40, width: 70, height: 35)
//            closeButton.setTitle("COMMON_CLOSE".localized, for: .normal)
//            closeButton.titleLabel?.font = UIFont(name: FontName.Medium.rawValue, size: FontSize.size_14.rawValue)
//            closeButton.backgroundColor = .black.withAlphaComponent(0.7)
//            closeButton.layer.cornerRadius = 4
//            closeButton.addTarget(self, action: closeButtonAction, for: .touchUpInside)
//            browser.view.addSubview(closeButton)
//            
//            browser.modalPresentationStyle = .automatic
//            self.present(browser, animated: true)
//        }
//    }
//}

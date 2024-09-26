
import UIKit
import ImageIO
// FIXME: comparison operators with optionals were removed from the Swift Standard Libary.
// Consider refactoring the code to use the non-optional operators.
fileprivate func < <T : Comparable>(lhs: T?, rhs: T?) -> Bool {
  switch (lhs, rhs) {
  case let (l?, r?):
    return l < r
  case (nil, _?):
    return true
  default:
    return false
  }
}

extension UIImage {
    
    struct sideMenu {
        static var blackTask  : UIImage { "ic_blackTasks".getImage }
        static var blackAssets  : UIImage { "ic_blackAssets".getImage }
        static var blackReport  : UIImage { "ic_blackReports".getImage }
        static var blackTimesheets  : UIImage { "ic_blackTimesheets".getImage }
        static var blackSettings  : UIImage { "ic_blackSettings".getImage }
        
        static var blueTask  : UIImage { "ic_blueTask".getImage }
        static var blueAssets  : UIImage { "ic_blueAssets".getImage }
        static var blueReport  : UIImage { "ic_blueReports".getImage }
        static var blueTimesheets  : UIImage { "ic_blueTimesheets".getImage }
        static var blueSettings  : UIImage { "ic_blueSettings".getImage }
    }
    
    struct task {
        static var expand   : UIImage{"ic_expand".getImage}
        static var colspan   : UIImage{"ic_colspan".getImage}
        static var blackExpand   : UIImage{"ic_GrayExpand".getImage}
        static var blackColspan  : UIImage{"ic_GrayColspan".getImage}
        static var imagePlaceHolder  : UIImage{"ic_photoPlaceHolder".getImage}
        static var bgImagePlaceHolder  : UIImage{"ic_bgProfileHolder".getImage}
        static var stop  : UIImage{"ic_Stop".getImage}
        static var pause  : UIImage{"ic_play".getImage}
        
    }
    
    struct report {
        static var whiteExpand : UIImage{"ic_whiteExpand".getImage}
        static var checkIcon    : UIImage{"ic_check".getImage}
        static var whiteColspan  : UIImage{"ic_whiteColspan".getImage}
        static var add  : UIImage{"ic_Blackadd".getImage}
        static var addReportImage : UIImage {"ic_rightAddReport".getImage}
        static var close : UIImage {"ic_close".getImage}
    }
    struct assets {
        static var checkBox : UIImage {"ic_checkBox".getImage}
        static var unCheckBox : UIImage {"ic_uncheckBox".getImage}
    }
    
    static func imageWithColor(color: UIColor, size: CGSize) -> UIImage {
        let rect: CGRect = CGRectMake(0, 0, size.width, size.height)
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        color.setFill()
        UIRectFill(rect)
        let image: UIImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return image
    }
}

extension String {
    var getImage: UIImage {
        if let img = UIImage(named: self) {
            return img
        }
        return UIImage()
    }
    
   
}

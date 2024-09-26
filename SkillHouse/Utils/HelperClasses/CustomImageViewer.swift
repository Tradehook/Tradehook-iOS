////
////  CustomImageViewer.swift
////  FSI
////
////  Created by Jaykumar on 26/03/24.
////
//
//import Foundation
//import MWPhotoBrowser
//
//class CustomPhotoBrowser: NSObject, MWPhotoBrowserDelegate {
//    var photos: [MWPhoto] = []
//
//    // Initialize with an array of images or URLs
//    init(images: [UIImage]) {
//        super.init()
//
//        // Convert images to MWPhoto objects
//        self.photos = images.map { MWPhoto(image: $0) }
//    }
//
//    // MWPhotoBrowserDelegate methods
//    func numberOfPhotos(in photoBrowser: MWPhotoBrowser!) -> UInt {
//        return UInt(photos.count)
//    }
//
//    func photoBrowser(_ photoBrowser: MWPhotoBrowser!, photoAt index: UInt) -> MWPhotoProtocol! {
//        if Int(index) < photos.count {
//            return photos[Int(index)] as? MWPhotoProtocol
//        }
//        return nil
//    }
//
//    // Function to present the photo browser from a UIViewController
//    func present(in viewController: UIViewController) {
//        let browser = MWPhotoBrowser(delegate: self)
//
//        // Configure browser options as needed
//        browser?.displayActionButton = true
//
//        // Present the browser
//        if let browser = browser {
//            viewController.navigationController?.pushViewController(browser, animated: true)
//        }
//    }
//}

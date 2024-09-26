////
////  PhotoHelper.swift
////  FSI
////
////  Created by Jaykumar on 28/06/23.
////
//
//import Foundation
//import UIKit
//import AVKit
//import Photos
//
///// PhotoSourceType enum defines the photo source
//enum PhotoCategoryType {
//    case photo
//    case camera
//    case photoAndCamera
//}
//
///// PhotoLibraryHelper class provides functionality
//class PhotoLibraryHelper: NSObject {
//    typealias PhotoLibraryClosure = (UIImage?, Error?) -> Void
//    
//    //MARK: - Properties
//    static let shared = PhotoLibraryHelper()
//    
//    private weak var viewcontroller: UIViewController?
//    private var resultClosure: PhotoLibraryClosure?
//    private var cameraDevice: UIImagePickerController.CameraDevice = .rear
//    
//    /// Capture/Select the image from the Camera/Photos
//    /// - Parameters:
//    /// - category: Image source category
//    /// - viewController: Instance of viewcontroller request the image
//    /// - completion: Closure to notify the Image selection
//    func pickImage(category: PhotoCategoryType = .photoAndCamera , sourceView : UIView, viewController: UIViewController, completion: @escaping PhotoLibraryClosure) {
//        self.viewcontroller = viewController
//        self.resultClosure = completion
//        cameraDevice = .rear
//        if category == .photoAndCamera {
//            openCameraAndPhotos(sourceView: sourceView)
//        } else if category == .camera {
//            showPhotoLibrary()
//        } else if category == .photo {
//            showCamera()
//        }
//    }
//    
//    /// Takes the selfie image
//    /// - Parameters:
//    /// - viewController: ViewController instance request the Image
//    /// - completion: Closure to notify the image selection
//    func takeSelfie(viewController: UIViewController, completion: @escaping PhotoLibraryClosure) {
//        self.viewcontroller = viewController
//        self.resultClosure = completion
//        cameraDevice = .front
//        showCamera()
//    }
//    
//    /// Notifies the image selection
//    /// - Parameters:
//    /// - image: Selected image reference
//    /// - error: Error occuered while selecting image
//    private func notifyImageSelection(image: UIImage? = nil, error: Error? = nil) {
//        DispatchQueue.main.async {
//            self.resultClosure?(image, error)
//            self.resultClosure = nil
//            self.viewcontroller = nil
//        }
//    }
//    
//    /// Open camera & photo library sheet
//    func openCameraAndPhotos(sourceView : UIView){
//        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
//        alertController.view.tintColor = .black
//        let galleryAction = UIAlertAction(title: Localizable.common.photoGallery, style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            self.showPhotoLibrary()
//        })
//        
//        let cameraAction = UIAlertAction(title:  Localizable.common.camera , style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            self.showCamera()
//        })
//        
//         alertController.addAction(galleryAction)
//        alertController.addAction(cameraAction)
//        viewcontroller?.present(alertController, animated: true, completion: nil)
//        
//        if let popoverController = alertController.popoverPresentationController {
//            popoverController.sourceView = sourceView
//        }
//    }
//    
//    /// Check photo library permission and opens the photos
//    private func showPhotoLibrary() {
//        let status = PHPhotoLibrary.authorizationStatus()
//        
//        switch status {
//        case .authorized:
//            openPhotos()
//            break
//        case .denied, .restricted :
////            DispatchQueue.main.async {  self.viewcontroller?.showAlert(message: Localizable.AssestVC.APPROVED) }
//            
//            break
//        case .notDetermined:
//            PHPhotoLibrary.requestAuthorization { status in
//                switch status {
//                case .authorized: self.openPhotos()
//                    break
//                case .denied, .restricted, .notDetermined:
//                    DispatchQueue.main.async {
////                        self.viewcontroller?.showAlert(message: Localizable.Photos.librayAccessIssue)
//                        self.notifyImageSelection()
//                    }
//                    break
//                default:
//                    self.notifyImageSelection()
//                    break
//                }
//            }
//        default:
//            break
//        }
//    }
//    
//    /// Check camera permission and opens the camera
//    private func showCamera() {
//        switch AVCaptureDevice.authorizationStatus(for: .video) {
//        case .denied:
//            DispatchQueue.main.async {
////                self.viewcontroller?.showAlert(message: Localizable.Photos.cameraAccessIssue)
//                self.notifyImageSelection()
//            }
//        case .restricted:
//            DispatchQueue.main.async {
////                self.viewcontroller?.showAlert(message: Localizable.Photos.cameraAccessIssue)
//                self.notifyImageSelection()
//            }
//        case .authorized:
//            self.openCamera()
//        case .notDetermined:
//            AVCaptureDevice.requestAccess(for: .video) { success in
//                if success {
//                    self.openCamera()
//                }
//            }
//        @unknown default: break
//        }
//    }
//    
//    /// Open iPhone gallery
//    func openPhotos(){
//        DispatchQueue.main.async {
//            let pickerController = UIImagePickerController()
//            pickerController.delegate = self
//            pickerController.allowsEditing = true
//            pickerController.mediaTypes = ["public.image"]
//            pickerController.sourceType = .photoLibrary
//            self.viewcontroller?.present(pickerController, animated: true, completion: nil)
//        }
//    }
//    
//    /// Open Camera
//    func openCamera(){
//        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
//            return
//        }
//        DispatchQueue.main.async {
//            let pickerController = UIImagePickerController()
//            pickerController.delegate = self
//            pickerController.allowsEditing = true
//            pickerController.mediaTypes = ["public.image"]
//            pickerController.sourceType = .camera
//            pickerController.cameraDevice = self.cameraDevice
//            self.viewcontroller?.present(pickerController, animated: true, completion: nil)
//        }
//    }
//}
//
////MARK: - UIImagePickerControllerDelegate & UINavigationControllerDelegate
//extension PhotoLibraryHelper: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
//    /// Dismiss picker controller for gallery
//    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
//        viewcontroller?.dismiss(animated: true, completion: nil)
//        self.notifyImageSelection()
//    }
//    
//    //MARK: - UIImagePicker Delegate
//    /// Open picker controller for gallery
//    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
//        let selectedImage: UIImage = info[UIImagePickerController.InfoKey.editedImage] as! UIImage
//
//        viewcontroller?.dismiss(animated: true, completion: nil)
//        self.notifyImageSelection(image: selectedImage, error: nil)
//    }
//}
//

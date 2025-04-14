////
////  PhotoHelper.swift
////  FSI
////
////  Created by Jaykumar on 28/06/23.
////
//
import UIKit
import MobileCoreServices
import Photos
import AVFoundation
import PhotosUI

protocol MediaPickerDelegate: AnyObject {
    func selectedImages(_ images: UIImage,fileName: String)
    func selectedVideo(_ video: URL,fileName: String)
    func selectedFile(_ file: URL)
}

class MediaPickerHelper: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIDocumentPickerDelegate {

    static let shared = MediaPickerHelper()
    
    
    override init() {} // Singleton pattern
    
    var viewController: UIViewController?
    var delegate : MediaPickerDelegate?
    
    func presentMediaOptions(on viewController: UIViewController) {
        self.viewController = viewController
        
        let style: UIAlertController.Style = UIDevice.current.userInterfaceIdiom == .pad ? .alert : .actionSheet
        let actionSheet = UIAlertController(title: "Choose Option", message: nil, preferredStyle: style)
        
        // Take Photo
        actionSheet.addAction(UIAlertAction(title: "Take Photo", style: .default, handler: { action in
            self.openCamera()
        }))
        
        // Photo Library
        actionSheet.addAction(UIAlertAction(title: "Photo Library", style: .default, handler: { action in
            self.openPhotoLibrary()
        }))
        
        // Document Picker
        actionSheet.addAction(UIAlertAction(title: "Open Document", style: .default, handler: { action in
            self.openDocumentPicker()
        }))
        
        // Cancel
        actionSheet.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        // Present the action sheet
        viewController.present(actionSheet, animated: true, completion: nil)
    }
    
    func presentCamera(on viewController: UIViewController,isBothSelecred:Bool = false) {
        self.viewController = viewController
        let style: UIAlertController.Style = UIDevice.current.userInterfaceIdiom == .pad ? .alert : .actionSheet
        let actionSheet = UIAlertController(title: "Choose Option", message: nil, preferredStyle: style)
        
        // Take Photo
        actionSheet.addAction(UIAlertAction(title: "Take Photo", style: .default, handler: { action in
            self.openCamera()
        }))
        
        // Photo Library
        actionSheet.addAction(UIAlertAction(title: "Photo Library", style: .default, handler: { action in
            if isBothSelecred {
                self.openPhotoInBothLibrary() // Video or Image Both selected
            } else {
                self.openPhotoLibrary()
            }
        }))
        
        // Cancel
        actionSheet.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        // Present the action sheet
        viewController.present(actionSheet, animated: true, completion: nil)
    }
    
    // MARK: - Camera
    func openCamera() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            let imagePicker = UIImagePickerController()
            imagePicker.sourceType = .camera
//            imagePicker.mediaTypes = [kUTTypeImage as String, kUTTypeMovie as String]
            imagePicker.delegate = self
            self.viewController?.present(imagePicker, animated: true, completion: nil)
        } else {
            print("Camera not available")
        }
    }
    
    func openCameraWithVideos() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            let imagePicker = UIImagePickerController()
            imagePicker.sourceType = .camera
            imagePicker.mediaTypes = [kUTTypeImage as String, kUTTypeMovie as String]
            imagePicker.delegate = self
            self.viewController?.present(imagePicker, animated: true, completion: nil)
        } else {
            print("Camera not available")
        }
    }
    
    // MARK: - Photo Library
    func openPhotoInBothLibrary() {
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            let imagePicker = UIImagePickerController()
            imagePicker.sourceType = .photoLibrary
            imagePicker.mediaTypes = [kUTTypeImage as String, kUTTypeMovie as String]
            imagePicker.delegate = self
            
            self.viewController?.present(imagePicker, animated: true, completion: nil)
        }
    }
    
    // MARK: - Photo Library
    func openPhotoLibrary() {
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            let imagePicker = UIImagePickerController()
            imagePicker.sourceType = .photoLibrary
            imagePicker.delegate = self
            self.viewController?.present(imagePicker, animated: true, completion: nil)
        }
    }
    
    // MARK: - Document Picker
    func openDocumentPicker() {
        let documentPicker = UIDocumentPickerViewController(documentTypes: [kUTTypePDF as String], in: .import)
        documentPicker.delegate = self
        self.viewController?.present(documentPicker, animated: true, completion: nil)
    }
    
    // MARK: - UIImagePickerControllerDelegate
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let mediaType = info[.mediaType] as? String {
            if mediaType == kUTTypeImage as String {
                // Photo captured
                if let image = info[.originalImage] as? UIImage {
                    let imageURL = info[.imageURL] as? URL
                    // Handle selected image
                    print("Selected Image: \(image)")
                    delegate?.selectedImages(image, fileName: imageURL?.lastPathComponent ?? "")
                }
            } else if mediaType == kUTTypeMovie as String {
                // Video captured
                if let videoURL = info[.mediaURL] as? URL {
                    delegate?.selectedVideo(videoURL, fileName: videoURL.lastPathComponent)
                }
            }
        }
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    // MARK: - UIDocumentPickerDelegate
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        if let url = urls.first {
            // Handle selected document
            print("Selected Document: \(url)")
            delegate?.selectedFile(url)
        }
    }
    
    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        controller.dismiss(animated: true, completion: nil)
    }
}

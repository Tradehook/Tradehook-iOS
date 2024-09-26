//
//  ImagePickerManager.swift
//  FSI
//
//  Created by Jaykumar on 11/03/24.
//

import UIKit
import Foundation

class ImagePickerManager: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    static let shared = ImagePickerManager()
    
    private var imagePickerController: UIImagePickerController?
    private var presentingViewController: UIViewController?
    private var completion: ((UIImage?) -> Void)?
    
    private override init() {
        super.init()
    }
    
    func presentImagePicker(from viewController: UIViewController, completion: @escaping (UIImage?) -> Void) {
        self.completion = completion
        self.presentingViewController = viewController
        
        let imagePickerController = UIImagePickerController()
        imagePickerController.delegate = self
        imagePickerController.sourceType = .photoLibrary // Default to photo library
        viewController.present(imagePickerController, animated: true, completion: nil)
        
        self.imagePickerController = imagePickerController
    }
    
    func presentCamera(from viewController: UIViewController, completion: @escaping (UIImage?) -> Void) {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            print("Camera not available")
            return
        }
        
        self.completion = completion
        self.presentingViewController = viewController
        
        let imagePickerController = UIImagePickerController()
        imagePickerController.delegate = self
        imagePickerController.sourceType = .camera
        viewController.present(imagePickerController, animated: true, completion: nil)
        
        self.imagePickerController = imagePickerController
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let image = info[.originalImage] as? UIImage else {
            return
        }
        
        completion?(image)
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        completion?(nil)
        picker.dismiss(animated: true, completion: nil)
    }
}


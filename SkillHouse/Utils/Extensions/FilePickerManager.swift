//
//  FilePickerManager.swift
//  FSI
//
//  Created by Jaykumar on 11/03/24.
//

import Foundation
import UIKit
import MobileCoreServices

protocol FileManagerDelegate: AnyObject {
    func didSelectFile(url: URL)
    func didCancel()
}

class FilePickerManager: NSObject, UIDocumentPickerDelegate {

    static let shared = FilePickerManager()

    var documentPicker: UIDocumentPickerViewController?
    var delegate: FileManagerDelegate?

    private override init() {
        super.init()
    }

    func openFileManager(delegate: FileManagerDelegate) {
        guard let viewController = UIApplication.shared.keyWindow?.rootViewController else {
            print("Not Found")
            return
        }

        let documentPicker = UIDocumentPickerViewController(documentTypes: [String(kUTTypePDF)], in: .import)
        documentPicker.delegate = self
        viewController.present(documentPicker, animated: true, completion: nil)

        self.documentPicker = documentPicker
        self.delegate = delegate
    }

    // MARK: - UIDocumentPickerDelegate

    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        delegate?.didSelectFile(url: urls.first!)
    }

    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        delegate?.didCancel()
    }
}

//
//  AddPostViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class AddPostViewController: UIViewController {

    @IBOutlet weak var addPhotoButton: UIButton!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var postTitleHoldView: UIView!
    @IBOutlet weak var postTitleTF: UITextField!
    @IBOutlet weak var postTitleLabel: UILabel!
    
    @IBOutlet weak var tagAgencyTF: UITextField!
    @IBOutlet weak var tagAgencyHoldView: UIView!
    @IBOutlet weak var tagAgencyLabel: UILabel!
    
    @IBOutlet weak var skillTF: UITextField!
    @IBOutlet weak var skillHoldView: UIView!
    @IBOutlet weak var skillLabel: UILabel!
    
    @IBOutlet weak var locationTF: UITextField!
    @IBOutlet weak var locationHoldView: UIView!
    @IBOutlet weak var locationLabel: UILabel!
    
    @IBOutlet weak var postDescriptionTF: UITextView!
    @IBOutlet weak var postDescriptionHoldView: UIView!
    @IBOutlet weak var postDescriptionLabel: UILabel!
    
    @IBOutlet weak var addPhotoHoldView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        DispatchQueue.main.async {
            self.setupUI()
        }
    }
    
    func setupUI () {
        addPhotoHoldView.layer.cornerRadius = 30
        
        saveButton.setTitle("COMEN_SAVE".localized, for: .normal)
        saveButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        saveButton.layer.cornerRadius = saveButton.frame.size.height / 2
        
        postTitleLabel.text = "POST_TITLE".localized
        postTitleTF.placeholder = "POST_TITLE_PLACEHOLDER".localized
        postTitleLabel.font = UIFont().regular(for: FontSize.size_16)
        postTitleHoldView.layer.cornerRadius = postTitleHoldView.frame.size.height / 2
        
        tagAgencyLabel.text = "TAG_ENDORESMENT".localized
        tagAgencyTF.placeholder = "TAG_ENDORESMENT_PLACEHOLDER".localized
        tagAgencyLabel.font = UIFont().regular(for: FontSize.size_16)
        tagAgencyHoldView.layer.cornerRadius = tagAgencyHoldView.frame.size.height / 2
        
        skillLabel.text = "SKILL".localized
        skillTF.placeholder = "SKILL_PLACEHOLDER".localized
        skillLabel.font = UIFont().regular(for: FontSize.size_16)
        skillHoldView.layer.cornerRadius = skillHoldView.frame.size.height / 2
        
        locationLabel.text = "LOCATION".localized
        locationTF.placeholder = "LOCATION_PLACEHOLDER".localized
        locationLabel.font = UIFont().regular(for: FontSize.size_16)
        locationHoldView.layer.cornerRadius = locationHoldView.frame.size.height / 2
        
        postDescriptionLabel.text = "POST_DESCRIPTION".localized
        postDescriptionTF.text = "POST_DESCRIPTION_PLACEHOLDER".localized
        postDescriptionLabel.font = UIFont().regular(for: FontSize.size_16)
        postDescriptionHoldView.layer.cornerRadius = 20
        
        MediaPickerHelper.shared.delegate = self
    }

    @IBAction func addPhotoButtonAction(_ sender: Any) {
        MediaPickerHelper.shared.presentCamera(on: self)
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        
    }
}

extension AddPostViewController: MediaPickerDelegate {
    func selectedImages(_ images: UIImage) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
        
        }
    }
    
    func selectedFile(_ file: URL) {
        do {
            let data = try Data(contentsOf: file)
            
        } catch {
            print("Error loading data: \(error)")
        }
    }
}

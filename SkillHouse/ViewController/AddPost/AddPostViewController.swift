//
//  AddPostViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit
import iOSDropDown

class AddPostViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var addPhotoButton: UIButton!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var postTitleHoldView: UIView!
    @IBOutlet weak var postTitleTF: UITextField!
    @IBOutlet weak var postTitleLabel: UILabel!
    
    @IBOutlet weak var tagAgencyTF: UITextField!
    @IBOutlet weak var tagAgencyHoldView: UIView!
    @IBOutlet weak var tagAgencyLabel: UILabel!
    
    @IBOutlet weak var skillTF: DropDown!
    @IBOutlet weak var skillHoldView: UIView!
    @IBOutlet weak var skillLabel: UILabel!
    
    @IBOutlet weak var locationTF: UITextField!
    @IBOutlet weak var locationHoldView: UIView!
    @IBOutlet weak var locationLabel: UILabel!
    
    @IBOutlet weak var postDescriptionTF: UITextView!
    @IBOutlet weak var postDescriptionHoldView: UIView!
    @IBOutlet weak var postDescriptionLabel: UILabel!
    @IBOutlet weak var addPhotoHoldView: UIView!
    
    var postViewModule = PostViewModule()
    var userViewModule = LoginViewModule()
    var imagesData = [Data]()
    var videoData = [Data]()
    var skillId = 0
    var selectedUser = [UsersListInfo]()
    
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
//        postDescriptionTF.text = "POST_DESCRIPTION_PLACEHOLDER".localized
        postDescriptionLabel.font = UIFont().regular(for: FontSize.size_16)
        postDescriptionHoldView.layer.cornerRadius = 20
        
        MediaPickerHelper.shared.delegate = self
        
        fatchSetting()
        
    }
    
    // Fatch Setting API
    func fatchSetting(){
//        showLoder()
        userLoginModule.fatchSetting { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
                
                let skillsValue = data?.data?.skills?.map { $0.name }
                let skillsIds = data?.data?.skills?.map { $0.id }
                
                self.skillTF.placeholder = "COMEN_ENTER_SKILL".localized
                if let value = skillsValue {
                    self.skillTF.optionArray = value.compactMap { $0 } // The options to display
                }
                self.skillTF.rowBackgroundColor = .white
                self.skillTF.selectedRowColor = .lightGray
                self.skillTF.arrowSize = 12 // Optional: Change the size of the arrow
                self.skillTF.rowHeight = 40
                self.skillTF.delegate = self
                // Handle selection
                self.skillTF.didSelect { selectedText, index, id in
                    if let skillId = skillsIds?[index] {
                        self.skillId = skillId
                        print("Experience ID: \(skillId)")
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if skillTF == textField{
            // Return false to prevent the text field from becoming the first responder
            return false
        } else {
            return true
        }
    }
    
    // Add New Post
    func addNewPost(imageData:[Data],title:String,content:String,location:String,skill_id:Int,status:Int,users:[Int],videoData:[Data]){
        showLoder()
        let param = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":users,"video":videoData] as [String : Any]
        postViewModule.addNewPost(params: param, imageData: imageData, videoData: videoData) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Update Post
    func updatePost(imageData:[Data],title:String,content:String,location:String,skill_id:Int,status:Int,users:[Int],videoData:[Data],postId:Int){
        showLoder()
        let param = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":users,"video":videoData,"":imageData] as [String : Any]
        postViewModule.updatePost(params: param, imageData: imageData, videoData: videoData, postId: postId) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }

    @IBAction func tagUserButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TagUserViewController) as? TagUserViewController else {
            return
        }
        vc.delegate = self
        vc.selectedUser = self.selectedUser
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func addPhotoButtonAction(_ sender: Any) {
        MediaPickerHelper.shared.presentCamera(on: self)
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        if postTitleTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_TITLE_VALIDATION".localized)
            return
        }
        
        if postDescriptionTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_DESCRIOTION_VALIDATION".localized)
            return
        }
        
        if locationTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_LOCATION_VALIDATION".localized)
            return
        }
        
        if skillTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_SKILL_VALIDATION".localized)
            return
        }
        
        if tagAgencyTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_AGENCY_VALIDATION".localized)
            return
        }
        
        if imagesData.isEmpty {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_DOCUMENT_VALIDATION".localized)
            return
        }
        
        if videoData.isEmpty {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_DOCUMENT_VALIDATION".localized)
            return
        }
        
        addNewPost(imageData: self.imagesData, title: self.postTitleTF.text ?? "", content: postDescriptionTF.text ?? "", location: locationTF.text ?? "", skill_id: skillId, status: 0, users: [0,2], videoData: self.videoData)
    }
}

extension AddPostViewController: MediaPickerDelegate {
    func selectedImages(_ images: UIImage) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
            imagesData.append(imageData)
        }
    }
    
    func selectedFile(_ file: URL) {
        do {
            let data = try Data(contentsOf: file)
            imagesData.append(data)
        } catch {
            print("Error loading data: \(error)")
        }
    }
}

extension AddPostViewController: TagUserViewControllerDelegate {
    func didSelectUser(_ user: [UsersListInfo]) {
        selectedUser = user
    }
}

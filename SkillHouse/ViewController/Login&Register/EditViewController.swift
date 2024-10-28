//
//  EditViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 01/10/24.
//

import UIKit
import SDWebImage
import iOSDropDown

class EditViewController: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var saveButton: UIButton!
    
    @IBOutlet weak var emailView: UIView!
    @IBOutlet weak var trandImagesHoldHeightConst: NSLayoutConstraint!
    @IBOutlet weak var trandImagesHoldView: UIView!
    @IBOutlet weak var experienceTF: DropDown!
    @IBOutlet weak var skillTF: DropDown!
    @IBOutlet weak var editProfileLabel: UILabel!
    @IBOutlet weak var tradeLicenseHoldView: UIView!
    @IBOutlet weak var tradeLicenseLabel: UILabel!
    @IBOutlet weak var abnNoTF: UITextField!
    @IBOutlet weak var abnNoHoldView: UIView!
    @IBOutlet weak var abnNoLabel: UILabel!
    @IBOutlet weak var experienceHoldView: UIView!
    @IBOutlet weak var experinceRangeLabel: UILabel!
    @IBOutlet weak var skillHoldView: UIView!
    @IBOutlet weak var skillLabel: UILabel!
    @IBOutlet weak var phoneNoHoldView: UIView!
    @IBOutlet weak var phoneNoTF: UITextField!
    @IBOutlet weak var phoneNoLabel: UILabel!
    @IBOutlet weak var emailHoldView: UIView!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var lastNameHoldView: UIView!
    @IBOutlet weak var lastNameTF: UITextField!
    @IBOutlet weak var lastNameLabel: UILabel!
    @IBOutlet weak var firstNameHoldView: UIView!
    @IBOutlet weak var firstNameTF: UITextField!
    @IBOutlet weak var firstNameLabel: UILabel!
    @IBOutlet weak var profileImage: UIImageView!
    
    @IBOutlet weak var abnDetailHoldView: UIView!
    @IBOutlet weak var seletedFileLabel: UILabel!
    @IBOutlet weak var addressTF: UITextField!
    @IBOutlet weak var addressHoldView: UIView!
    @IBOutlet weak var addreseLabel: UILabel!
    @IBOutlet weak var backButton: UIButton!
    
    //MARK: - Variables
    var userLoginModule = LoginViewModule()
    var skillId = 0
    var experienceId = 0
    var tradeLicense = Data()
    var isProfileUpdate = false
    var isEditProfile = false
    var userProfileVisit = false
    var userId: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI () {
        addressTF.placeholder = "COMAN_ENTER_ADDRESS".localized
        addreseLabel.text = "COMAN_ADDRESS".localized
        addressHoldView.layer.cornerRadius = addressHoldView.frame.height / 2
        addressHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        addressHoldView.layer.borderWidth = 1
        
        self.firstNameLabel.text = "COMAN_FIRST_NAME".localized
        self.lastNameLabel.text = "COMAN_LAST_NAME".localized
        self.emailLabel.text = "COMAN_EMAIL_ADDRESS".localized
        self.phoneNoLabel.text = "COMAN_PHONE_NUMBERE".localized
        self.skillLabel.text = "COMEN_SKILL".localized
        self.experinceRangeLabel.text = "COMEN_EXPERINCE_RANGE".localized
        self.abnNoLabel.text = "COMEN_ABN_ACN_DETAILS".localized
        self.tradeLicenseLabel.text = "COMEN_TRADE_LICENSE".localized
        self.editProfileLabel.text = "COMEN_EDIT_PROFILE".localized
        
        self.firstNameTF.placeholder = "COMAN_ENTER_FIRST_NAME".localized
        self.lastNameTF.placeholder = "COMAN_ENTER_LAST_NAME".localized
        self.emailTF.placeholder = "COMAN_ENTER_ADDRESS".localized
        self.phoneNoTF.placeholder = "COMAN_ENTER_PHONE_NUMBER".localized
        self.abnNoTF.placeholder = "COMAN_ENTER_ABN".localized
        self.editProfileLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.skillTF.font = UIFont().Bold(for: FontSize.size_16)
        self.experienceTF.font = UIFont().Bold(for: FontSize.size_16)
        self.seletedFileLabel.font = UIFont().Bold(for: FontSize.size_16)
        
        self.saveButton.layer.cornerRadius = self.saveButton.frame.height / 2
        self.saveButton.setTitle("COMEN_SAVE".localized, for: .normal)
        
        profileImage.layer.cornerRadius = profileImage.frame.height / 2
        firstNameHoldView.layer.cornerRadius = firstNameHoldView.frame.height / 2
        lastNameHoldView.layer.cornerRadius = lastNameHoldView.frame.height / 2
        emailHoldView.layer.cornerRadius = emailHoldView.frame.height / 2
        phoneNoHoldView.layer.cornerRadius = phoneNoHoldView.frame.height / 2
        skillHoldView.layer.cornerRadius = skillHoldView.frame.height / 2
        experienceHoldView.layer.cornerRadius = experienceHoldView.frame.height / 2
        abnNoHoldView.layer.cornerRadius = abnNoHoldView.frame.height / 2
        tradeLicenseHoldView.layer.cornerRadius = 20
        
        firstNameHoldView.layer.borderWidth = 1
        lastNameHoldView.layer.borderWidth = 1
        emailHoldView.layer.borderWidth = 1
        phoneNoHoldView.layer.borderWidth = 1
        skillHoldView.layer.borderWidth = 1
        experienceHoldView.layer.borderWidth = 1
        abnNoHoldView.layer.borderWidth = 1
        tradeLicenseHoldView.layer.borderWidth = 1
        
        firstNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        lastNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        emailHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        phoneNoHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        skillHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        experienceHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        abnNoHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        tradeLicenseHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        
        self.backButton.isHidden = true
        
        
        fatchSetting()
        
        MediaPickerHelper.shared.delegate = self
        
        if userProfileVisit {
            getUserDetails()
        } else {
            if let userData = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) {
                firstNameTF.text = userData.data?.first_name ?? ""
                lastNameTF.text = userData.data?.last_name ?? ""
                emailTF.text = userData.data?.email ?? ""
                phoneNoTF.text = userData.data?.mobile ?? ""
                addressTF.text = userData.data?.address ?? ""
                abnNoTF.text = userData.data?.abn_acn ?? ""
                if isEditProfile {
                    skillId =  userData.data?.skill_id?.id ?? 0
                    skillTF.text =  userData.data?.skill_id?.name ?? ""
                    
                    experienceId =  userData.data?.badge_id?.id ?? 0
                    experienceTF.text =  userData.data?.badge_id?.name ?? ""
                    
                    self.abnDetailHoldView.isHidden = true
                    self.trandImagesHoldView.isHidden = true
                    self.trandImagesHoldHeightConst.constant = 0
                    self.emailView.isUserInteractionEnabled = false
                    self.backButton.isHidden = false
                }
                
                if let image = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.profile_picture {
                    let placeholder = UIImage(named: "ic_profile")
                    self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
            }
        }
    }
    
    // Get User API
    func getUserDetails(){
        showLoder()
        let param : [String : Any] = ["user_id" : userId ?? 0]
        userLoginModule.getUserProfile(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if let userDetails = data?.data {
                    self.firstNameTF.text = userDetails.first_name ?? ""
                    self.lastNameTF.text = userDetails.last_name ?? ""
                    self.emailTF.text = userDetails.email ?? ""
                    self.phoneNoTF.text = userDetails.mobile ?? ""
                    self.addressTF.text = userDetails.address ?? ""
                    self.abnNoTF.text = userDetails.abn_acn ?? ""
                    self.skillId =  userDetails.skill_id?.id ?? 0
                    self.skillTF.text =  userDetails.skill_id?.name ?? ""
                    
                    self.experienceId =  userDetails.badge_id?.id ?? 0
                    self.experienceTF.text =  userDetails.badge_id?.name ?? ""
                    
                    self.abnDetailHoldView.isHidden = true
                    self.trandImagesHoldView.isHidden = true
                    self.trandImagesHoldHeightConst.constant = 0
                    
                    self.emailView.isUserInteractionEnabled = false
                    self.firstNameTF.isUserInteractionEnabled = false
                    self.lastNameTF.isUserInteractionEnabled = false
                    self.addressTF.isUserInteractionEnabled = false
                    self.phoneNoTF.isUserInteractionEnabled = false
                    self.skillHoldView.isUserInteractionEnabled = false
                    self.experienceHoldView.isUserInteractionEnabled = false
                    
                    self.backButton.isHidden = false
                    self.saveButton.isHidden = true
                    self.editProfileLabel.isHidden = true
                    
                    if let image = userDetails.profile_picture {
                        let placeholder = UIImage(named: "ic_profile")
                        self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if experienceTF == textField || skillTF == textField{
            // Return false to prevent the text field from becoming the first responder
            return false
        } else {
            return true
        }
    }
    
    // User Profile Edit API Calling
    func userProfilEdit(email : String,firstName : String,lastName : String,mobile: String,abn_acn:String,skill_category_id: Int,badge_id: Int,trader_licence: Data,address:String){
        showLoder()
        let param : [String : Any] = ["email" : email,"first_name":firstName,"last_name": lastName,"mobile": mobile,"abn_acn": abn_acn,"skill_category_id":skill_category_id,"badge_id":badge_id,"address":address]
        print(param)
        userLoginModule.userProfileEdit(params: param,imageData: trader_licence, isEditProfile: isEditProfile) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if self.isEditProfile {
                    var loginModel = LoginModel()
                    loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                    loginModel.data?.first_name = data?.data?.first_name
                    loginModel.data?.last_name = data?.data?.last_name
                    loginModel.data?.profile_picture = data?.data?.profile_picture
                    loginModel.data?.email = data?.data?.email
                    loginModel.data?.address = data?.data?.address
                    loginModel.data?.mobile = data?.data?.mobile
                    loginModel.data?.skill_id = data?.data?.skill_id
                    loginModel.data?.badge_id = data?.data?.badge_id
                    loginModel.data?.abn_acn = data?.data?.abn_acn
                    UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
                    self.popViewController()
                } else {
                    var loginModel = LoginModel()
                    loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                    loginModel.data?.trader_licence = data?.data?.trader_licence
                    loginModel.data?.skill_id = data?.data?.skill_id
                    loginModel.data?.badge_id = data?.data?.badge_id
                    loginModel.data?.abn_acn = data?.data?.abn_acn
                    UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
                    guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TabbarViewController) as? TabbarViewController else {
                        return
                    }
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Fatch Setting API
    func fatchSetting(){
        showLoder()
        userLoginModule.fatchSetting { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                DispatchQueue.main.async {
                    
                    let experienceValues = data?.data?.badges?.map { $0.name }
                    let experienceIds = data?.data?.badges?.map { $0.id }
                    let skillsValue = data?.data?.skills?.map { $0.name }
                    let skillsIds = data?.data?.skills?.map { $0.id }
                    
                    self.experienceTF.placeholder = "COMEN_EXPERINCE_ENTER_RANGE".localized
                    if let value = experienceValues {
                        self.experienceTF.optionArray = value.compactMap { $0 }
                    }
                    self.experienceTF.rowBackgroundColor = .white
                    self.experienceTF.selectedRowColor = .lightGray
                    self.experienceTF.arrowSize = 12 // Optional: Change the size of the arrow
                    self.experienceTF.rowHeight = 40
                    self.experienceTF.delegate = self
                    // Handle selection
                    self.experienceTF.didSelect { selectedText, index, id in
                        if let experienceId = experienceIds?[index] {
                            self.experienceId = experienceId
                            print("Experience ID: \(experienceId)")
                        }
                    }
                    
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
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // User Profile Photo Upload API
    func userProfilePhotoUpload(imageData:Data){
        showLoder()
        userLoginModule.userProfilePhotoUpload(imageData: imageData) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                
                var loginModel = LoginModel()
                loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                loginModel.data?.profile_picture = data?.data?.profile_picture
                UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
                
                if let image = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.profile_picture {
                    let placeholder = UIImage(named: "ic_profile")
                    self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
    
    @IBAction func tradeLicenseButtonAction(_ sender: Any) {
        isProfileUpdate = false
        MediaPickerHelper.shared.presentMediaOptions(on: self)
    }
    
    @IBAction func editProfileButtonAction(_ sender: Any) {
        isProfileUpdate = true
        MediaPickerHelper.shared.presentCamera(on: self)
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        if firstNameTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_FIRSTNAME_EMPTY".localized)
            return
        }
        
        if lastNameTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_LASTNAME_EMPTY".localized)
            return
        }
        
        if phoneNoTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHONE_NO_EMPTY".localized)
            return
        }
        
        if phoneNoTF.text?.isValidPhone() == false {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHONE_NO_VALIDATION".localized)
            return
        }
        
        if skillId == 0 {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHONE_SKILL_VALIDATION".localized)
            return
        }
        
        if experienceId == 0 {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHONE_EXPERIENCE_VALIDATION".localized)
            return
        }
        
        if !isEditProfile {
            if emailTF.text?.isEmpty == true {
                showAlert(title: "COMEN_ALERT".localized, message: "COMEN_EMAIL_ADDRESS_EMPTY".localized)
                return
            }
            
            if emailTF.text?.isValidEmail() == false {
                showAlert(title: "COMEN_ALERT".localized, message: "COMEN_EMAIL_VALIDATION".localized)
                return
            }
            
            if abnNoTF.text?.count == 14 {
                showAlert(title: "COMEN_ALERT".localized, message: "COMEN_ABN_NO_VALIDATION".localized)
                return
            }
            
            if tradeLicense.isEmpty {
                showAlert(title: "COMEN_ALERT".localized, message: "COMEN_TREADE_LICENSE".localized)
                return
            }
        }
        
        if addressTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_ADDRESS_EPMTY".localized)
            return
        }
        
        userProfilEdit(email: emailTF.text ?? "", firstName: firstNameTF.text ?? "", lastName: lastNameTF.text ?? "", mobile: phoneNoTF.text ?? "", abn_acn: abnNoTF.text ?? "", skill_category_id: skillId, badge_id: experienceId, trader_licence: tradeLicense,address: addressTF.text ?? "")
    }
}

extension EditViewController: MediaPickerDelegate {
    func selectedImages(_ images: UIImage) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
            if isProfileUpdate {
                userProfilePhotoUpload(imageData: imageData)
            } else {
                tradeLicense = imageData
            }
        }
    }
    
    func selectedFile(_ file: URL) {
        do {
            let data = try Data(contentsOf: file)
            tradeLicense = data
        } catch {
            print("Error loading data: \(error)")
        }
    }
}

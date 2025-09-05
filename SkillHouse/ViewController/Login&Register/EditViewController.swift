//
//  EditViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 01/10/24.
//

import UIKit
import SDWebImage
import iOSDropDown
import GooglePlaces
import PhoneNumberKit

class EditViewController: UIViewController {
    
    @IBOutlet weak var experienceEyeButton: UIButton!
    @IBOutlet weak var experienceEyeButton2: UIButton!
    @IBOutlet weak var experienceEyeButton3: UIButton!
    @IBOutlet weak var traderEyeButton: UIButton!
    @IBOutlet weak var experinceCertificateCloseButton: UIButton!
    @IBOutlet weak var experinceCertificateCloseButton2: UIButton!
    @IBOutlet weak var experinceCertificateCloseButton3: UIButton!
    @IBOutlet weak var tradeLicenseCloseButton: UIButton!
    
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
    @IBOutlet weak var otherSkillView: UIView!
    @IBOutlet weak var otherSkillHoldView: UIView!
    @IBOutlet weak var otherSkillTF: UITextField!
    
    @IBOutlet weak var addressView: UIView!
    @IBOutlet weak var experienceCertificateFileHoldView: UIView!
    @IBOutlet weak var experienceCertificateSelectedHeightConts: NSLayoutConstraint!
    @IBOutlet weak var experienceCertificateSelectedFileErrorLabel: UILabel!
    @IBOutlet weak var experienceCertificateSelectedFileLabel: UILabel!
    @IBOutlet weak var experienceCertificateLabel: UILabel!
    @IBOutlet weak var experienceCertificateHoldView: UIView!
    
    @IBOutlet weak var experienceCertificateFileHoldView2: UIView!
    @IBOutlet weak var experienceCertificateSelectedHeightConts2: NSLayoutConstraint!
    @IBOutlet weak var experienceCertificateSelectedFileErrorLabel2: UILabel!
    @IBOutlet weak var experienceCertificateSelectedFileLabel2: UILabel!
    @IBOutlet weak var experienceCertificateLabel2: UILabel!
    @IBOutlet weak var experienceCertificateHoldView2: UIView!
    
    @IBOutlet weak var experienceCertificateFileHoldView3: UIView!
    @IBOutlet weak var experienceCertificateSelectedHeightConts3: NSLayoutConstraint!
    @IBOutlet weak var experienceCertificateSelectedFileErrorLabel3: UILabel!
    @IBOutlet weak var experienceCertificateSelectedFileLabel3: UILabel!
    @IBOutlet weak var experienceCertificateLabel3: UILabel!
    @IBOutlet weak var experienceCertificateHoldView3: UIView!
    
    @IBOutlet weak var abnDetailHoldView: UIView!
    @IBOutlet weak var seletedFileLabel: UILabel!
    @IBOutlet weak var addressTF: UITextField!
    @IBOutlet weak var addressHoldView: UIView!
    @IBOutlet weak var addreseLabel: UILabel!
    @IBOutlet weak var backButton: UIButton!
    
    @IBOutlet weak var firstNameErrorLabel: UILabel!
    @IBOutlet weak var lastNameErrorLabel: UILabel!
    @IBOutlet weak var selectedFileErrorLabel: UILabel!
    @IBOutlet weak var abnErrorLabel: UILabel!
    @IBOutlet weak var experienceErrorLabel: UILabel!
    @IBOutlet weak var skillErrorLabel: UILabel!
    @IBOutlet weak var phoneNoErrorLabel: UILabel!
    @IBOutlet weak var addressErrorLabel: UILabel!
    @IBOutlet weak var emailErrorLabel: UILabel!
    @IBOutlet weak var otherSkillErrorLabel: UILabel!
    //MARK: - Variables
    var userLoginModule = LoginViewModule()
    var skillId = 0
    var experienceId = 0
    var tradeLicense = Data()
    var experienceCertificate = Data()
    var experienceCertificate2 = Data()
    var experienceCertificate3 = Data()
    var isProfileUpdate = false
    var isEditProfile = false
    var isTradeLicense = false
    var userProfileVisit = false
    var userId: Int?
    var experienceImage: Int = 0
    var selectedSkillText = ""
    var addressPostalCode : String = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI () {
        otherSkillHoldView.isHidden = true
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
        self.experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
        self.editProfileLabel.text = "COMEN_EDIT_PROFILE".localized
        
        self.firstNameTF.placeholder = "COMAN_ENTER_FIRST_NAME".localized
        self.firstNameTF.delegate = self
        self.lastNameTF.placeholder = "COMAN_ENTER_LAST_NAME".localized
        self.lastNameTF.delegate = self
        self.emailTF.placeholder = "COMAN_ENTER_ADDRESS".localized
        self.emailTF.delegate = self
        self.phoneNoTF.placeholder = "COMAN_ENTER_PHONE_NUMBER".localized
        self.phoneNoTF.delegate = self
        self.abnNoTF.placeholder = "COMAN_ENTER_ABN".localized
        self.abnNoTF.delegate = self
        self.addressTF.delegate = self
        self.otherSkillTF.placeholder = "COMAN_ENTER_OTHER_SKILL".localized
        self.otherSkillTF.delegate = self
        
        self.editProfileLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.skillTF.font = UIFont().Bold(for: FontSize.size_16)
        self.experienceTF.font = UIFont().Bold(for: FontSize.size_16)
        self.seletedFileLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.experienceCertificateSelectedFileLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.experienceCertificateSelectedFileLabel2.font = UIFont().Bold(for: FontSize.size_16)
        self.experienceCertificateSelectedFileLabel3.font = UIFont().Bold(for: FontSize.size_16)
        self.experienceCertificateLabel.font = UIFont().regular(for: FontSize.size_16)
        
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
        otherSkillView.layer.cornerRadius = otherSkillView.frame.height / 2
        otherSkillView.layer.cornerRadius = 20
        tradeLicenseHoldView.layer.cornerRadius = 20
        experienceCertificateFileHoldView.layer.cornerRadius = 20
        experienceCertificateFileHoldView2.layer.cornerRadius = 20
        experienceCertificateFileHoldView3.layer.cornerRadius = 20

        firstNameHoldView.layer.borderWidth = 1
        lastNameHoldView.layer.borderWidth = 1
        emailHoldView.layer.borderWidth = 1
        phoneNoHoldView.layer.borderWidth = 1
        skillHoldView.layer.borderWidth = 1
        experienceHoldView.layer.borderWidth = 1
        abnNoHoldView.layer.borderWidth = 1
        tradeLicenseHoldView.layer.borderWidth = 1
        experienceCertificateFileHoldView.layer.borderWidth = 1
        experienceCertificateFileHoldView2.layer.borderWidth = 1
        experienceCertificateFileHoldView3.layer.borderWidth = 1
        otherSkillView.layer.borderWidth = 1
        firstNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        lastNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        emailHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        phoneNoHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        skillHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        experienceHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        abnNoHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        tradeLicenseHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        experienceCertificateFileHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        experienceCertificateFileHoldView2.layer.borderColor = UIColor.borderColor?.cgColor
        experienceCertificateFileHoldView3.layer.borderColor = UIColor.borderColor?.cgColor
        otherSkillView.layer.borderColor = UIColor.borderColor?.cgColor
        self.backButton.isHidden = true
        
        
        fatchSetting()
        
        MediaPickerHelper.shared.delegate = self
        
        if userProfileVisit {
            getUserDetails()
        } else {
            if let userData = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)
            {
                firstNameTF.text = userData.data?.first_name ?? ""
                lastNameTF.text = userData.data?.last_name ?? ""
                emailTF.text = userData.data?.email ?? ""
                phoneNoTF.text = userData.data?.mobile ?? ""
                addressTF.text = userData.data?.address ?? ""
                abnNoTF.text = userData.data?.abn_acn ?? ""
                addressPostalCode = userData.data?.postal_code ?? ""
                
                if userData.data?.experience_certificate?.isEmpty == false {
                    experienceCertificateSelectedFileLabel.text = userData.data?.experience_certificate
                    experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE_UPDATE".localized
                    experinceCertificateCloseButton.isHidden = false
                    experienceEyeButton.isHidden = false
                } else {
                    experienceCertificateSelectedFileLabel.text = "Select File"
                    experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
                    experinceCertificateCloseButton.isHidden = true
                    experienceEyeButton.isHidden = true
                }
                
                if userData.data?.new_experience_certificate.count ?? 0 > 0 {
                    if userData.data?.new_experience_certificate.count ?? 0 >= 1 {
                        experienceCertificateSelectedFileLabel.text = userData.data?.new_experience_certificate[0]?.path
                        experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE_UPDATE".localized
                        experinceCertificateCloseButton.isHidden = false
                        experienceEyeButton.isHidden = false
                        
                        if let url = URL(string: userData.data?.new_experience_certificate[0]?.path ?? "") {
                            let task = URLSession.shared.dataTask(with: url) { data, response, error in
                                if let error = error {
                                    print("Error loading data: \(error.localizedDescription)")
                                    return
                                }
                                
                                if let data = data {
                                    let nsData = data as NSData
                                    print("Data loaded successfully: \(nsData.length) bytes")
                                    self.experienceCertificate = data
                                }
                            }
                            task.resume()
                        }
                        
                    } else {
                        experienceCertificateSelectedFileLabel.text = "Select File"
                        experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
                        experinceCertificateCloseButton.isHidden = true
                        experienceEyeButton.isHidden = true
                    }
                    if userData.data?.new_experience_certificate.count ?? 0 >= 2 {
                        experienceCertificateSelectedFileLabel2.text = userData.data?.new_experience_certificate[1]?.path
                        experienceCertificateLabel2.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE_UPDATE".localized
                        experinceCertificateCloseButton2.isHidden = false
                        experienceEyeButton2.isHidden = false
                        
                        if let url = URL(string: userData.data?.new_experience_certificate[1]?.path ?? "") {
                            let task = URLSession.shared.dataTask(with: url) { data, response, error in
                                if let error = error {
                                    print("Error loading data: \(error.localizedDescription)")
                                    return
                                }
                                
                                if let data = data {
                                    let nsData = data as NSData
                                    print("Data loaded successfully: \(nsData.length) bytes")
                                    self.experienceCertificate2 = data
                                }
                            }
                            task.resume()
                        }
                        
                    } else {
                        experienceCertificateSelectedFileLabel2.text = "Select File"
                        experienceCertificateLabel2.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
                        experinceCertificateCloseButton2.isHidden = true
                        experienceEyeButton2.isHidden = true
                    }
                    if userData.data?.new_experience_certificate.count ?? 0 >= 3 {
                        experienceCertificateSelectedFileLabel3.text = userData.data?.new_experience_certificate[2]?.path
                        experienceCertificateLabel3.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE_UPDATE".localized
                        experinceCertificateCloseButton3.isHidden = false
                        experienceEyeButton3.isHidden = false
                        
                        if let url = URL(string: userData.data?.new_experience_certificate[2]?.path ?? "") {
                            let task = URLSession.shared.dataTask(with: url) { data, response, error in
                                if let error = error {
                                    print("Error loading data: \(error.localizedDescription)")
                                    return
                                }
                                
                                if let data = data {
                                    let nsData = data as NSData
                                    print("Data loaded successfully: \(nsData.length) bytes")
                                    self.experienceCertificate3 = data
                                }
                            }
                            task.resume()
                        }
                        
                    } else {
                        experienceCertificateSelectedFileLabel3.text = "Select File"
                        experienceCertificateLabel3.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
                        experinceCertificateCloseButton3.isHidden = true
                        experienceEyeButton3.isHidden = true
                    }
                } else {
                    experienceCertificateSelectedFileLabel.text = "Select File"
                    experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
                    experinceCertificateCloseButton.isHidden = true
                    experienceEyeButton.isHidden = true
                    
                    experienceCertificateSelectedFileLabel2.text = "Select File"
                    experienceCertificateLabel2.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
                    experinceCertificateCloseButton2.isHidden = true
                    experienceEyeButton2.isHidden = true
                    
                    experienceCertificateSelectedFileLabel3.text = "Select File"
                    experienceCertificateLabel3.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
                    experinceCertificateCloseButton3.isHidden = true
                    experienceEyeButton3.isHidden = true
                }
                
                if userData.data?.trader_licence?.isEmpty == false {
                    seletedFileLabel.text = userData.data?.trader_licence
                    tradeLicenseLabel.text = "COMEN_TRADE_LICENSE_UPDATE".localized
                    tradeLicenseCloseButton.isHidden = false
                    traderEyeButton.isHidden = false
                    
                    if let url = URL(string: userData.data?.trader_licence ?? "") {
                        let task = URLSession.shared.dataTask(with: url) { data, response, error in
                            if let error = error {
                                print("Error loading data: \(error.localizedDescription)")
                                return
                            }
                            
                            if let data = data {
                                let nsData = data as NSData
                                print("Data loaded successfully: \(nsData.length) bytes")
                                self.tradeLicense = data
                            }
                        }
                        task.resume()
                    }
                    
                } else {
                    seletedFileLabel.text = "Select File"
                    tradeLicenseLabel.text = "COMEN_TRADE_LICENSE".localized
                    tradeLicenseCloseButton.isHidden = true
                    traderEyeButton.isHidden = true
                }
                
                if isEditProfile {
                    skillId =  userData.data?.skill_id?.id ?? 0
                    skillTF.text =  userData.data?.skill_id?.name ?? ""
                    
                    experienceId =  userData.data?.badge_id?.id ?? 0
//                    experienceTF.text =  userData.data?.badge_id?.name ?? ""
                    if userData.data?.badge_id?.maximum_range ?? 0 > 0 {
                        experienceTF.text =  "\(userData.data?.badge_id?.name ?? "") (\(userData.data?.badge_id?.minimum_range ?? 0)-\(userData.data?.badge_id?.maximum_range ?? 0) years)"
                    } else {
                        experienceTF.text =  userData.data?.badge_id?.name ?? ""
                    }
                    
//                    self.abnDetailHoldView.isHidden = true
                    
//                    if userData.data?.trader_licence?.isEmpty == false {
//                        seletedFileLabel.text = userData.data?.trader_licence
//                        tradeLicenseLabel.text = "COMEN_TRADE_LICENSE_UPDATE".localized
//                        tradeLicenseCloseButton.isHidden = false
//                    } else {
//                        seletedFileLabel.text = "Select File"
//                        tradeLicenseLabel.text = "COMEN_TRADE_LICENSE".localized
//                        tradeLicenseCloseButton.isHidden = true
//                    }
//                    
//                    if userData.data?.experience_certificate?.isEmpty == false {
//                        experienceCertificateSelectedFileLabel.text = userData.data?.experience_certificate
//                        experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE_UPDATE".localized
//                        experinceCertificateCloseButton.isHidden = false
//                    } else {
//                        experienceCertificateSelectedFileLabel.text = "Select File"
//                        experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
//                        experinceCertificateCloseButton.isHidden = true
//                    }
                    
//                    self.trandImagesHoldView.isHidden = true
//                    self.trandImagesHoldHeightConst.constant = 0
                    
//                    self.experienceCertificateHoldView.isHidden = true
//                    self.experienceCertificateSelectedHeightConts.constant = 0
                    
                    self.emailView.isUserInteractionEnabled = false
                    self.addressView.isUserInteractionEnabled = true
                    self.abnDetailHoldView.isUserInteractionEnabled = true
                    self.backButton.isHidden = false
                }
                
                if let image = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.profile_picture {
                    let placeholder = UIImage(named: "ic_profile")
                    self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
            }
        }
        
        self.otherSkillErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.firstNameErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.lastNameErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.selectedFileErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.experienceCertificateSelectedFileErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.experienceCertificateSelectedFileErrorLabel2.font = UIFont().regular(for: FontSize.size_12)
        self.experienceCertificateSelectedFileErrorLabel3.font = UIFont().regular(for: FontSize.size_12)
        self.experienceErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.abnErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.experienceErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.skillErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.phoneNoErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.addressErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.emailErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        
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
                    self.addressPostalCode = userDetails.postal_code ?? ""
                    
                    self.experienceId =  userDetails.badge_id?.id ?? 0
//                    self.experienceTF.text =  userDetails.badge_id?.name ?? ""
                    if userDetails.badge_id?.maximum_range ?? 0 > 0 {
                        self.experienceTF.text =  "\(userDetails.badge_id?.name ?? "") (\(userDetails.badge_id?.minimum_range ?? 0)-\(userDetails.badge_id?.maximum_range ?? 0) years)"
                    } else {
                        self.experienceTF.text =  userDetails.badge_id?.name ?? ""
                    }
                    
//                    self.abnDetailHoldView.isHidden = true
                    self.trandImagesHoldView.isHidden = true
                    self.trandImagesHoldHeightConst.constant = 0
                    
                    self.experienceCertificateSelectedHeightConts.constant = 0
                    self.experienceCertificateSelectedHeightConts2.constant = 0
                    self.experienceCertificateSelectedHeightConts3.constant = 0
                    self.experienceCertificateHoldView.isHidden = true
                    
                    self.emailView.isUserInteractionEnabled = false
                    self.addressView.isUserInteractionEnabled = false
                    self.firstNameTF.isUserInteractionEnabled = false
                    self.lastNameTF.isUserInteractionEnabled = false
                    self.addressTF.isUserInteractionEnabled = true
                    self.phoneNoTF.isUserInteractionEnabled = false
                    self.skillHoldView.isUserInteractionEnabled = false
                    self.experienceHoldView.isUserInteractionEnabled = false
                    self.abnDetailHoldView.isUserInteractionEnabled = true

                    self.backButton.isHidden = false
//                    self.saveButton.isHidden = true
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

    
    // User Profile Edit API Calling
    func userProfilEdit(email : String,firstName : String,lastName : String,mobile: String,abn_acn:String,skill_category_id: Int,badge_id: Int,trader_licence: Data,address:String,otherSkill:String,experienceCertificate:[Data],isEditProfile:Bool = false, postalCode: String){
        showLoder()
        
        var params : [String : Any] = [:]
        if otherSkill == "" {
            params  = ["email" : email,"first_name":firstName,"last_name": lastName,"mobile": mobile,"abn_acn": abn_acn,"skill_category_id":skill_category_id,"badge_id":badge_id,"address":address,"pincode": postalCode]
        } else {
            params  = ["email" : email,"first_name":firstName,"last_name": lastName,"mobile": mobile,"abn_acn": abn_acn,"skill_category_id":skill_category_id,"badge_id":badge_id,"address":address, "other_skill": otherSkill,"pincode": postalCode]
        }
        print(params)
        userLoginModule.userProfileEdit(params: params,imageData: trader_licence, isEditProfile: isEditProfile, experienceCertificate: experienceCertificate) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if self.isEditProfile {
                    var loginModel = LoginModel()
                    loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                    loginModel.data?.first_name = data?.data?.first_name
                    loginModel.data?.first_name = data?.data?.first_name
                    loginModel.data?.id = data?.data?.id
                    loginModel.data?.last_name = data?.data?.last_name
                    loginModel.data?.profile_picture = data?.data?.profile_picture
                    loginModel.data?.email = data?.data?.email
                    loginModel.data?.address = data?.data?.address
                    loginModel.data?.postal_code = data?.data?.postal_code
                    loginModel.data?.mobile = data?.data?.mobile
                    loginModel.data?.skill_id = data?.data?.skill_id
                    loginModel.data?.badge_id = data?.data?.badge_id
                    loginModel.data?.abn_acn = data?.data?.abn_acn
                    loginModel.data?.status = data?.data?.status
                    loginModel.data?.trader_licence = data?.data?.trader_licence
                    loginModel.data?.experience_certificate = data?.data?.experience_certificate
                    loginModel.data?.new_experience_certificate = data?.data?.new_experience_certificate ?? []
                    UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
                    self.popViewController()
                } else {
                    var loginModel = LoginModel()
                    loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                    loginModel.data?.trader_licence = data?.data?.trader_licence
                    loginModel.data?.experience_certificate = data?.data?.experience_certificate
                    loginModel.data?.new_experience_certificate = data?.data?.new_experience_certificate ?? []
                    loginModel.data?.skill_id = data?.data?.skill_id
                    loginModel.data?.id = data?.data?.id
                    loginModel.data?.badge_id = data?.data?.badge_id
                    loginModel.data?.address = data?.data?.address
                    loginModel.data?.postal_code = data?.data?.postal_code
                    loginModel.data?.mobile = data?.data?.mobile
                    loginModel.data?.abn_acn = data?.data?.abn_acn
                    loginModel.data?.profile_picture = data?.data?.profile_picture
                    loginModel.data?.status = data?.data?.status
                    UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
//                    setOnlineStatus(status: 1)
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
//                    let experienceValues = data?.data?.badges?.map { $0.name }
                    let experienceValues = data?.data?.badges
                    let experienceIds = data?.data?.badges?.map { $0.id }
                    let skillsValue = data?.data?.skills?.map { $0.name }
                    let skillsIds = data?.data?.skills?.map { $0.id }
                    
                    self.experienceTF.placeholder = "COMEN_EXPERINCE_ENTER_RANGE".localized
                    var experienceArray : [String] = []
                    if let value = experienceValues {
//                        self.experienceTF.optionArray = value.compactMap { $0 }
                        for experience in value {
                            if experience.maximum_range ?? 0 > 0 {
                                let experienceString = "\(experience.name ?? "") (\(experience.minimum_range ?? 0)-\(experience.maximum_range ?? 0) years)"
                                experienceArray.append(experienceString)
                            } else {
                                let experienceString = "\(experience.name ?? "")"
                                experienceArray.append(experienceString)
                            }
                        }
                    }
                    self.experienceTF.optionArray = experienceArray
                    self.experienceTF.rowBackgroundColor = .white
                    self.experienceTF.selectedRowColor = .lightGray
                    self.experienceTF.arrowSize = 12 // Optional: Change the size of the arrow
                    self.experienceTF.rowHeight = 40
                    self.experienceTF.delegate = self
                    // Handle selection
                    self.experienceTF.didSelect { selectedText, index, id in
                        if let experienceId = experienceIds?[index] {
                            self.experienceId = experienceId
                            self.experienceErrorLabel.text = ""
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
                            self.skillErrorLabel.text = ""
                            print("Experience ID: \(skillId)")
                            self.selectedSkillText = selectedText
                            if selectedText == "Others" || selectedText == "others" {
                                self.otherSkillHoldView.isHidden = false
                            } else {
                                self.otherSkillHoldView.isHidden = true
                            }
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
    
    @IBAction func experienceCertificateSelectedFileButton(_ sender: Any) {
        experienceImage = 1
        isProfileUpdate = false
        isTradeLicense = false
        experienceCertificateSelectedFileErrorLabel.text = ""
        MediaPickerHelper.shared.presentMediaOptions(on: self)
    }
    
    @IBAction func experienceCertificateSelectedFileButton2(_ sender: Any) {
        experienceImage = 2
        isProfileUpdate = false
        isTradeLicense = false
        experienceCertificateSelectedFileErrorLabel2.text = ""
        MediaPickerHelper.shared.presentMediaOptions(on: self)
    }
    
    @IBAction func experienceCertificateSelectedFileButton3(_ sender: Any) {
        experienceImage = 3
        isProfileUpdate = false
        isTradeLicense = false
        experienceCertificateSelectedFileErrorLabel3.text = ""
        MediaPickerHelper.shared.presentMediaOptions(on: self)
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
    
    @IBAction func experinceCertificateCloseButtonAction(_ sender: Any) {
        self.experienceCertificateSelectedFileLabel.text = "Select File"
        experienceCertificate = Data()
        self.experienceCertificateLabel.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
    }
    
    @IBAction func experinceCertificateCloseButtonAction2(_ sender: Any) {
        self.experienceCertificateSelectedFileLabel2.text = "Select File"
        experienceCertificate2 = Data()
        self.experienceCertificateLabel2.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
    }
    
    @IBAction func experinceCertificateCloseButtonAction3(_ sender: Any) {
        self.experienceCertificateSelectedFileLabel3.text = "Select File"
        experienceCertificate3 = Data()
        self.experienceCertificateLabel3.text = "COMEN_TRADE_EXPERIENCE_CERTIFICATE".localized
    }
    
    @IBAction func tradeLicenseCloseButtonAction(_ sender: Any) {
        self.seletedFileLabel.text = "Select File"
        tradeLicense = Data()
        self.tradeLicenseLabel.text = "COMEN_TRADE_LICENSE".localized
    }
    
    @IBAction func tradeLicenseButtonAction(_ sender: Any) {
        isProfileUpdate = false
        isTradeLicense = true
        selectedFileErrorLabel.text = ""
        MediaPickerHelper.shared.presentMediaOptions(on: self)
    }
    
    @IBAction func editProfileButtonAction(_ sender: Any) {
        isProfileUpdate = true
        MediaPickerHelper.shared.presentCamera(on: self)
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        if firstNameTF.text?.isEmpty == true {
            self.firstNameErrorLabel.text = "COMEN_FIRSTNAME_EMPTY".localized
        } else {
            self.firstNameErrorLabel.text = ""
        }
        
        if lastNameTF.text?.isEmpty == true {
            self.lastNameErrorLabel.text = "COMEN_LASTNAME_EMPTY".localized
        } else {
            self.lastNameErrorLabel.text = ""
        }
        
        if phoneNoTF.text?.isEmpty == true {
            self.phoneNoErrorLabel.text = "COMEN_PHONE_NO_EMPTY".localized
        } else {
            self.phoneNoErrorLabel.text = ""
        }
        
//        if phoneNoTF.text?.isValidPhone() == false {
//            self.phoneNoErrorLabel.text = "COMEN_PHONE_NO_VALIDATION".localized
//        } else {
//            self.phoneNoErrorLabel.text = ""
//        }
        
        if skillId == 0 {
            self.skillErrorLabel.text = "COMEN_PHONE_SKILL_VALIDATION".localized
        } else {
            self.skillErrorLabel.text = ""
            if selectedSkillText == "Others" || selectedSkillText == "others" {
                if otherSkillTF.text?.isEmpty == true {
                    self.otherSkillErrorLabel.text = "COMEN_OTHERSKILL_EMPTY" .localized
                } else {
                    self.otherSkillErrorLabel.text = ""
                }
            }
        }
        
        if experienceId == 0 {
            self.experienceErrorLabel.text = "COMEN_PHONE_EXPERIENCE_VALIDATION".localized
        } else {
            self.experienceErrorLabel.text = ""
        }
        
        if !isEditProfile {
            if emailTF.text?.isEmpty == true {
                self.emailErrorLabel.text = "COMEN_EMAIL_ADDRESS_EMPTY".localized
            } else {
                self.emailErrorLabel.text = ""
            }
            
            if emailTF.text?.isValidEmail() == false {
                self.emailErrorLabel.text = "COMEN_EMAIL_VALIDATION".localized
            } else {
                self.emailErrorLabel.text = ""
            }
            
//            if abnNoTF.text?.count ?? 0 < 9 || abnNoTF.text?.count ?? 0 > 11 {
//                self.abnErrorLabel.text = "COMEN_ABN_NO_VALIDATION".localized
//            } else {
//                self.abnErrorLabel.text = ""
//            }
            
//            if tradeLicense.isEmpty {
//                self.selectedFileErrorLabel.text = "COMEN_TREADE_LICENSE".localized
//            } else {
//                self.selectedFileErrorLabel.text = ""
//            }
//            
//            if experienceCertificate.isEmpty {
//                self.experienceCertificateSelectedFileErrorLabel.text = "COMEN_EXPERIENCE_CERTIFICATE".localized
//            } else {
//                self.experienceCertificateSelectedFileErrorLabel.text = ""
//            }
        } else {
//            if tradeLicense.isEmpty {
//                self.selectedFileErrorLabel.text = "COMEN_TREADE_LICENSE".localized
//                return
//            } else {
//                self.selectedFileErrorLabel.text = ""
//            }
//
//            if experienceCertificate.isEmpty && experienceCertificate2.isEmpty && experienceCertificate3.isEmpty {
//                self.experienceCertificateSelectedFileErrorLabel.text = "COMEN_EXPERIENCE_CERTIFICATE".localized
//                return
//            } else {
//                self.experienceCertificateSelectedFileErrorLabel.text = ""
//            }
        }
        
        if abnNoTF.text?.count ?? 0 < 9 || abnNoTF.text?.count ?? 0 > 11 {
//            self.abnErrorLabel.text = "COMEN_ABN_NO_VALIDATION".localized
        } else {
            self.abnErrorLabel.text = ""
            if addressTF.text?.isEmpty == true {
                self.addressErrorLabel.text = "COMEN_ADDRESS_EPMTY".localized
            } else {
                self.addressErrorLabel.text = ""
                if addressPostalCode == "" {
                    addressErrorLabel.text = "COMEN_ADDRESS_VALID".localized
                } else {
                    self.addressErrorLabel.text = ""
                }
            }
        }
        
        if addressTF.text?.isEmpty == true {
//            self.addressErrorLabel.text = "COMEN_ADDRESS_EPMTY".localized
        } else {
            self.addressErrorLabel.text = ""
            if addressPostalCode == "" {
                addressErrorLabel.text = "COMEN_ADDRESS_VALID".localized
            } else {
                self.addressErrorLabel.text = ""
            }
        }
        
//        if  addressErrorLabel.text?.isEmpty == false ||
//            selectedFileErrorLabel.text?.isEmpty == false ||
//            experienceCertificateSelectedFileErrorLabel.text?.isEmpty == false ||
//            abnErrorLabel.text?.isEmpty == false ||
//            emailErrorLabel.text?.isEmpty == false ||
//            experienceErrorLabel.text?.isEmpty == false ||
//            skillErrorLabel.text?.isEmpty == false ||
//            phoneNoErrorLabel.text?.isEmpty == false ||
//            lastNameErrorLabel.text?.isEmpty == false ||
//            firstNameErrorLabel.text?.isEmpty == false  {
//            return
//        }
        
        if  addressErrorLabel.text?.isEmpty == false ||
            emailErrorLabel.text?.isEmpty == false ||
            experienceErrorLabel.text?.isEmpty == false ||
            skillErrorLabel.text?.isEmpty == false ||
            phoneNoErrorLabel.text?.isEmpty == false ||
            lastNameErrorLabel.text?.isEmpty == false ||
            firstNameErrorLabel.text?.isEmpty == false ||
            otherSkillErrorLabel.text?.isEmpty == false{
            return
        }
        
//        if  addressErrorLabel.text?.isEmpty == false ||
//            abnErrorLabel.text?.isEmpty == false ||
//            emailErrorLabel.text?.isEmpty == false ||
//            experienceErrorLabel.text?.isEmpty == false ||
//            skillErrorLabel.text?.isEmpty == false ||
//            phoneNoErrorLabel.text?.isEmpty == false ||
//            lastNameErrorLabel.text?.isEmpty == false ||
//            firstNameErrorLabel.text?.isEmpty == false ||
//            otherSkillErrorLabel.text?.isEmpty == false{
//            return
//        }
        
        var experienceImageArray : [Data] = []
        if experienceCertificate.isEmpty != true {
            experienceImageArray.append(experienceCertificate)
        }
        if experienceCertificate2.isEmpty != true {
            experienceImageArray.append(experienceCertificate2)
        }
        if experienceCertificate3.isEmpty != true {
            experienceImageArray.append(experienceCertificate3)
        }
        userProfilEdit(email: emailTF.text ?? "", firstName: (firstNameTF.text ?? "").capitalized, lastName: (lastNameTF.text ?? "").capitalized, mobile: (phoneNoTF.text ?? "").replacingOccurrences(of: " ", with: ""), abn_acn: abnNoTF.text ?? "", skill_category_id: skillId, badge_id: experienceId, trader_licence: tradeLicense,address: addressTF.text ?? "", otherSkill: otherSkillTF.text ?? "", experienceCertificate: experienceImageArray,isEditProfile: true, postalCode: addressPostalCode)
    }
    
    @IBAction func experienceEyeButtonAction(_ sender: Any) {
        if let file = experienceCertificateSelectedFileLabel.text, experienceCertificateSelectedFileLabel.text != "Select File" {
            if let _ = URL(string: file) {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfURL = file
                } else {
                    vc.imageURL = file
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            } else {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfData = tradeLicense
                } else {
                    vc.imageData = tradeLicense
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            }
        }
    }
    
    @IBAction func experienceEyeButtonAction2(_ sender: Any) {
        if let file = experienceCertificateSelectedFileLabel2.text, experienceCertificateSelectedFileLabel2.text != "Select File" {
            if let _ = URL(string: file) {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfURL = file
                } else {
                    vc.imageURL = file
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            } else {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfData = tradeLicense
                } else {
                    vc.imageData = tradeLicense
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            }
        }
    }
    
    @IBAction func experienceEyeButtonAction3(_ sender: Any) {
        if let file = experienceCertificateSelectedFileLabel3.text, experienceCertificateSelectedFileLabel3.text != "Select File" {
            if let _ = URL(string: file) {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfURL = file
                } else {
                    vc.imageURL = file
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            } else {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfData = tradeLicense
                } else {
                    vc.imageData = tradeLicense
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            }
        }
    }
    
    
    @IBAction func tradeEyeButtonAction(_ sender: Any) {
        
        if let file = seletedFileLabel.text, seletedFileLabel.text != "Select File" {
            if let url = URL(string: file), url.scheme != nil, url.host != nil {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfURL = file
                } else {
                    vc.imageURL = file
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            } else {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
                    return
                }
                if file.contains(".pdf") {
                    vc.pdfData = tradeLicense
                } else {
                    vc.imageData = tradeLicense
                }
                vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
                self.present(vc, animated: true, completion: nil)
            }
        }
    }
}

extension EditViewController: MediaPickerDelegate {
    func selectedVideo(_ video: URL, fileName: String) {
        
    }
    
    func selectedImages(_ images: UIImage, fileName: String) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
            if isProfileUpdate {
                userProfilePhotoUpload(imageData: imageData)
            } else {
                if isTradeLicense {
                    tradeLicense = imageData
                    if fileName.isEmpty == true {
                        self.seletedFileLabel.text = "captured_photo_\(UUID().uuidString).jpg"
                    } else {
                        self.seletedFileLabel.text = fileName
                    }
                } else {
                    if experienceImage == 1 {
                        self.experienceEyeButton.isHidden = false
                        self.experinceCertificateCloseButton.isHidden = false
                        experienceCertificate = imageData
                        if fileName.isEmpty == true {
                            self.experienceCertificateSelectedFileLabel.text = "captured_photo_\(UUID().uuidString).jpg"
                        } else {
                            self.experienceCertificateSelectedFileLabel.text = fileName
                        }
                    } else if experienceImage == 2 {
                        self.experienceEyeButton2.isHidden = false
                        self.experinceCertificateCloseButton2.isHidden = false
                        experienceCertificate2 = imageData
                        if fileName.isEmpty == true {
                            self.experienceCertificateSelectedFileLabel2.text = "captured_photo_\(UUID().uuidString).jpg"
                        } else {
                            self.experienceCertificateSelectedFileLabel2.text = fileName
                        }
                    } else if experienceImage == 3 {
                        self.experienceEyeButton3.isHidden = false
                        self.experinceCertificateCloseButton3.isHidden = false
                        experienceCertificate3 = imageData
                        if fileName.isEmpty == true {
                            self.experienceCertificateSelectedFileLabel3.text = "captured_photo_\(UUID().uuidString).jpg"
                        } else {
                            self.experienceCertificateSelectedFileLabel3.text = fileName
                        }
                    }

                }
            }
        }
    }
    
    func selectedFile(_ file: URL) {
        do {
            let data = try Data(contentsOf: file)
            if isTradeLicense {
                tradeLicense = data
                self.seletedFileLabel.text = file.lastPathComponent
            } else {
                if experienceImage == 1 {
                    self.experienceEyeButton.isHidden = false
                    self.experinceCertificateCloseButton.isHidden = false
                    experienceCertificate = data
                    self.experienceCertificateSelectedFileLabel.text = file.lastPathComponent
                } else if experienceImage == 2 {
                    self.experienceEyeButton2.isHidden = false
                    self.experinceCertificateCloseButton2.isHidden = false
                    experienceCertificate2 = data
                    self.experienceCertificateSelectedFileLabel.text = file.lastPathComponent
                } else if experienceImage == 3 {
                    self.experienceEyeButton3.isHidden = false
                    self.experinceCertificateCloseButton3.isHidden = false
                    experienceCertificate3 = data
                    self.experienceCertificateSelectedFileLabel.text = file.lastPathComponent
                }
            }
        } catch {
            print("Error loading data: \(error)")
        }
    }
}

extension EditViewController : UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if experienceTF == textField || skillTF == textField{
            // Return false to prevent the text field from becoming the first responder
            return false
        } else if addressTF == textField {
            let autocompleteController = GMSAutocompleteViewController()
            autocompleteController.delegate = self
            present(autocompleteController, animated: true, completion: nil)
            return false
        } else {
            return true
        }
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if firstNameTF == textField {
            self.firstNameErrorLabel.text = ""
        } else if lastNameTF == textField {
            self.lastNameErrorLabel.text = ""
        } else if emailTF == textField {
            self.emailErrorLabel.text = ""
        } else if abnNoTF == textField {
            abnErrorLabel.text = ""
        } else if addressTF == textField {
            addressErrorLabel.text = ""
        } else if experienceTF == textField {
            experienceErrorLabel.text = ""
        } else if skillTF == textField {
            skillErrorLabel.text = ""
        }  else if otherSkillTF == textField {
            otherSkillErrorLabel.text = ""
        }
    }
}

extension EditViewController: GMSAutocompleteViewControllerDelegate {
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        dismiss(animated: true, completion: nil)
        if let postalCode = getPostalCode(from: place.addressComponents ?? []) {
            print("Postal Code: \(postalCode)")
            addressPostalCode = postalCode
        } else {
            addressPostalCode = ""
            print("Postal Code not found")
        }
        addressTF.text = place.formattedAddress ?? ""
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: any Error) {
        dismiss(animated: true, completion: nil)
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        dismiss(animated: true, completion: nil)
    }
    
    func getPostalCode(from addressComponents: [GMSAddressComponent]) -> String? {
        for component in addressComponents {
            if component.types.contains("postal_code") {
                return component.name
            }
        }
        return nil
    }
}

//
//  RegisterViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit

class RegisterViewController: UIViewController {

    @IBOutlet weak var passwordHideUnhideButton: UIButton!
    @IBOutlet weak var signInLabel: UILabel!
    @IBOutlet weak var registerButton: UIButton!
    @IBOutlet weak var firstNameHoldView: UIView!
    @IBOutlet weak var firstNameTF: UITextField!
    @IBOutlet weak var firstNameLabel: UILabel!
    
    @IBOutlet weak var lastNameHoldView: UIView!
    @IBOutlet weak var lastNameTF: UITextField!
    @IBOutlet weak var lastNameLabel: UILabel!
    
    @IBOutlet weak var emailAddressHoldView: UIView!
    @IBOutlet weak var emailAddressTF: UITextField!
    @IBOutlet weak var emailAddressLabel: UILabel!
    
    @IBOutlet weak var phoneNumberHoldView: UIView!
    @IBOutlet weak var phoneNumberTF: UITextField!
    @IBOutlet weak var phoneNumberLabel: UILabel!
    
    @IBOutlet weak var addressHoldView: UIView!
    @IBOutlet weak var addressTF: UITextField!
    @IBOutlet weak var addressLabel: UILabel!
    
    @IBOutlet weak var abnNumHoldView: UIView!
    @IBOutlet weak var abnNumTF: UITextField!
    @IBOutlet weak var abnNumLabel: UILabel!
    
    @IBOutlet weak var passwordHoldView: UIView!
    @IBOutlet weak var passwordNumTF: UITextField!
    @IBOutlet weak var passwordLabel: UILabel!
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var topHoldBGImageView: UIImageView!
    @IBOutlet weak var topHoldView: UIView!
    
    //MARK: - Variables
    var userLoginModule = LoginViewModule()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        topHoldBGImageView.layer.cornerRadius = 30
        topHoldBGImageView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        titleLabel.text = "HELLO_TEXT".localized
        subTitleLabel.text = "REGISTAION_SUBTITLE".localized
        scrollView.setContentOffset(.zero, animated: false)
        
        firstNameTF.placeholder = "COMAN_ENTER_FIRST_NAME".localized
        firstNameLabel.text = "COMAN_FIRST_NAME".localized
        firstNameHoldView.layer.cornerRadius = firstNameHoldView.frame.height / 2
        firstNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        firstNameHoldView.layer.borderWidth = 1
        
        lastNameTF.placeholder = "COMAN_ENTER_LAST_NAME".localized
        lastNameLabel.text = "COMAN_LAST_NAME".localized
        lastNameHoldView.layer.cornerRadius = lastNameHoldView.frame.height / 2
        lastNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        lastNameHoldView.layer.borderWidth = 1
        
        emailAddressTF.placeholder = "COMAN_ENTER_EMAIL_ADDRESS".localized
        emailAddressLabel.text = "COMAN_EMAIL_ADDRESS".localized
        emailAddressHoldView.layer.cornerRadius = emailAddressHoldView.frame.height / 2
        emailAddressHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        emailAddressHoldView.layer.borderWidth = 1
        
        phoneNumberTF.placeholder = "COMAN_ENTER_PHONE_NUMBER".localized
        phoneNumberLabel.text = "COMAN_PHONE_NUMBERE".localized
        phoneNumberHoldView.layer.cornerRadius = phoneNumberHoldView.frame.height / 2
        phoneNumberHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        phoneNumberHoldView.layer.borderWidth = 1
        
        addressTF.placeholder = "COMAN_ENTER_ADDRESS".localized
        addressLabel.text = "COMAN_ADDRESS".localized
        addressHoldView.layer.cornerRadius = addressHoldView.frame.height / 2
        addressHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        addressHoldView.layer.borderWidth = 1
        
        abnNumTF.placeholder = "COMAN_ENTER_ABN".localized
        abnNumLabel.text = "COMAN_ABN".localized
        abnNumHoldView.layer.cornerRadius = abnNumHoldView.frame.height / 2
        abnNumHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        abnNumHoldView.layer.borderWidth = 1
        
        passwordNumTF.placeholder = "COMAN_ENTER_PASSWORD".localized
        passwordLabel.text = "COMAN_PASSWORD".localized
        passwordHoldView.layer.cornerRadius = passwordHoldView.frame.height / 2
        passwordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        passwordHoldView.layer.borderWidth = 1
        
        registerButton.layer.cornerRadius = registerButton.frame.height / 2
        registerButton.setTitle("COMAN_REGISTER".localized, for: .normal)
        
        // SIGN_IN Label
        let attributedString = NSMutableAttributedString(string: "ALREADY_SIGN_IN_MES".localized)
        let resendRange = ("ALREADY_SIGN_IN_MES".localized as NSString).range(of: "COMEN_SIGN_IN".localized)
        let firstRange = ("ALREADY_SIGN_IN_MES".localized as NSString).range(of: "COMEN_SIGN_IN_FIRST_TEXT".localized)
        attributedString.addAttribute(.foregroundColor, value: UIColor.blue, range: resendRange)
        attributedString.addAttribute(.foregroundColor, value: UIColor.appGrayColor?.cgColor ?? UIColor.black, range: firstRange)
        signInLabel.attributedText = attributedString
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapOnLabel(_:)))
        signInLabel.addGestureRecognizer(tapGesture)
        signInLabel.isUserInteractionEnabled = true
    }
    
    // Register API Calling
    func userRegister(email : String,password : String,firstName : String,lastName : String,mobile: String,address: String,abn_acn:String){
        showLoder()
        let param : [String : Any] = ["email" : email , "password" : password,"first_name":firstName,"last_name": lastName,"mobile": mobile,"address": address,"abn_acn": abn_acn]
        userLoginModule.userRegister(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .GetYourCodeViewController) as? GetYourCodeViewController else {
                    return
                }
                UserDefaultsHelper.share.storeModelToUserDefault(userData: data, key: .userDetail)
                vc.otpVerifyFlow = .register
                vc.userMail = data?.data?.email ?? ""
                self.navigationController?.pushViewController(vc, animated: true)
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Function to handle the tap on the label
    @objc func handleTapOnLabel(_ gesture: UITapGestureRecognizer) {
        popViewController()
    }

    @IBAction func registerButtonAction(_ sender: Any) {
        if firstNameTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_FIRSTNAME_EMPTY".localized)
            return
        }
        
        if lastNameTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_LASTNAME_EMPTY".localized)
            return
        }
        
        if emailAddressTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_EMAIL_ADDRESS_EMPTY".localized)
            return
        }
        
        if emailAddressTF.text?.isValidEmail() == false {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_EMAIL_VALIDATION".localized)
            return
        }
        
        if phoneNumberTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHONE_NO_EMPTY".localized)
            return
        }
        
        if phoneNumberTF.text?.isValidPhone() == false {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHONE_NO_VALIDATION".localized)
            return
        }
        
        if addressTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_ADDRESS_EPMTY".localized)
            return
        }
        
        if abnNumTF.text?.count == 14 {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_ABN_NO_VALIDATION".localized)
            return
        }
        
        if passwordNumTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PASSWORD_ADDRESS_EMPTY".localized)
            return
        }
        
        if passwordNumTF.text?.validatePassword() == false {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PASSWORD_VALIDATION".localized)
            return
        }
        
        userRegister(email: emailAddressTF.text ?? "", password: passwordNumTF.text ?? "", firstName: firstNameTF.text ?? "", lastName: lastNameTF.text ?? "", mobile: phoneNumberTF.text ?? "", address: addressTF.text ?? "", abn_acn: abnNumTF.text ?? "")
    }
    
    @IBAction func passwordHideUnhideButtonAction(_ sender: Any) {
        if passwordHideUnhideButton.isSelected{
            passwordHideUnhideButton.isSelected = false
            passwordNumTF.isSecureTextEntry = true
        }else{
            passwordHideUnhideButton.isSelected = true
            passwordNumTF.isSecureTextEntry = false
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
}

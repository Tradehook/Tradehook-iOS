//
//  PasswordUpdateViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit

class PasswordUpdateViewController: UIViewController {

    @IBOutlet weak var confirmPasswordErrorLabel: UILabel!
    @IBOutlet weak var newPasswordErrorLabel: UILabel!
    @IBOutlet weak var currentPasswordErrorLabel: UILabel!
    
    @IBOutlet weak var confirmPasswordHideUnhideButton: UIButton!
    @IBOutlet weak var newPasswordHideUnhideButton: UIButton!
    @IBOutlet weak var currentPasswordHideUnhideButton: UIButton!
    @IBOutlet weak var currentPasswordView: UIView!
    @IBOutlet weak var currentPasswordHoldView: UIView!
    @IBOutlet weak var currentPasswordTF: UITextField!
    @IBOutlet weak var currentPasswordLabel: UILabel!
    @IBOutlet weak var confirmPasswordLabel: UILabel!
    @IBOutlet weak var newPasswordLabel: UILabel!
    @IBOutlet weak var newPasswordTF: UITextField!
    @IBOutlet weak var confirmTF: UITextField!
    @IBOutlet weak var confirmPasswordHoldView: UIView!
    @IBOutlet weak var newPasswordHoldView: UIView!
    @IBOutlet weak var continueButton: UIButton!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var topHoldBGImageView: UIImageView!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var passwordInfoPopupButton: UIButton!
    @IBOutlet weak var confirmPasswordInfoPopupButton: UIButton!
    @IBOutlet weak var passwordInfoBackView: UIView!
    @IBOutlet weak var passwordInfoInnerView: UIView!
    @IBOutlet weak var hideInfoButton: UIButton!
    
    //MARK: - Variables
    var userLoginModule = LoginViewModule()
    var passwordToken = ""
    var passwordEmail = ""
    var isChangePassword = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        topHoldBGImageView.layer.cornerRadius = 30
        topHoldBGImageView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        passwordInfoInnerView.layer.cornerRadius = 16.0
        passwordInfoInnerView.layer.masksToBounds = true
        self.passwordInfoBackView.backgroundColor = UIColor.init(red: 0, green: 0, blue: 0, alpha: 0.3)
        currentPasswordTF.placeholder = "COMAN_ENTER_CURRENT_PASSWORD".localized
        currentPasswordTF.delegate = self
        currentPasswordTF.font = UIFont().Bold(for: .size_16)
        currentPasswordLabel.text = "COMAN_CURRENT_PASSWORD".localized
        newPasswordTF.placeholder = "COMAN_ENTER_NEW_PASSWORD".localized
        newPasswordTF.delegate = self
        newPasswordTF.font = UIFont().Bold(for: .size_16)
        newPasswordLabel.text = "COMAN_NEW_PASSWORD".localized
        confirmTF.placeholder = "COMAN_ENTER_CONFIRM_PASSWORD".localized
        confirmTF.delegate = self
        confirmTF.font = UIFont().Bold(for: .size_16)
        confirmPasswordLabel.text = "COMAN_CONFIRM_PASSWORD".localized
        continueButton.setTitle("COMAN_CONTINUE".localized, for: .normal)
        titleLabel.text = "CREATE_NEW_PASSWORD".localized
        subTitleLabel.text = "CREATE_NEW_PASSWORD_SUB_TITLE".localized
        
        currentPasswordHoldView.layer.cornerRadius = currentPasswordHoldView.frame.height / 2
        currentPasswordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        currentPasswordHoldView.layer.borderWidth = 1
        
        newPasswordHoldView.layer.cornerRadius = newPasswordHoldView.frame.height / 2
        newPasswordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        newPasswordHoldView.layer.borderWidth = 1
        
        confirmPasswordHoldView.layer.cornerRadius = confirmPasswordHoldView.frame.height / 2
        confirmPasswordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        confirmPasswordHoldView.layer.borderWidth = 1
        
        continueButton.layer.cornerRadius = continueButton.frame.height / 2
        
        self.confirmPasswordErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.newPasswordErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.currentPasswordErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        
        if  isChangePassword {
            // Change Password
            currentPasswordView.isHidden = false
        } else {
            // Forget flow
            currentPasswordView.isHidden = true
        }
    }
    
    // Forget Password API
    func forgetpasswordAPI(currentPassword: String,confirmPassword: String){
        showLoder()
//        let param = ["current_password": currentPassword,"password": confirmPassword,"confirm_password":confirmPassword]
        let param = ["password": confirmPassword,"confirm_password":confirmPassword,"email":passwordEmail,"token":passwordToken]
        userLoginModule.forgetpassword(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .LoginViewController) as? LoginViewController else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Update Password API
    func updatePasswordAPI(currentPassword: String,confirmPassword: String){
        showLoder()
        let param = ["current_password": currentPassword,"password":confirmPassword,"confirm_password":confirmPassword]
        userLoginModule.updatepassword(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TabbarViewController) as? TabbarViewController else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func hideInfoButtonAction(_ sender: Any) {
        passwordInfoBackView.isHidden = true
    }
    @IBAction func passwordInfoPopupButtonAction(_ sender: Any) {
        passwordInfoBackView.isHidden = false
    }

    @IBAction func currentPasswordHideUnhideButtonAction(_ sender: Any) {
        if currentPasswordHideUnhideButton.isSelected{
            currentPasswordHideUnhideButton.isSelected = false
            currentPasswordTF.isSecureTextEntry = true
        }else{
            currentPasswordHideUnhideButton.isSelected = true
            currentPasswordTF.isSecureTextEntry = false
        }
    }
    
    @IBAction func newPasswordHideUnhideButtonAction(_ sender: Any) {
        if newPasswordHideUnhideButton.isSelected{
            newPasswordHideUnhideButton.isSelected = false
            newPasswordTF.isSecureTextEntry = true
        }else{
            newPasswordHideUnhideButton.isSelected = true
            newPasswordTF.isSecureTextEntry = false
        }
    }
    
    @IBAction func confrimPasswordHideUnhideButtonAction(_ sender: Any) {
        if confirmPasswordHideUnhideButton.isSelected{
            confirmPasswordHideUnhideButton.isSelected = false
            confirmTF.isSecureTextEntry = true
        }else{
            confirmPasswordHideUnhideButton.isSelected = true
            confirmTF.isSecureTextEntry = false
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
    
    @IBAction func continueButtonAction(_ sender: Any) {
        if isChangePassword {
            if currentPasswordTF.text?.isEmpty == true {
                self.currentPasswordErrorLabel.text = "COMEN_CURRENT_PASSWORD_ADDRESS_EMPTY".localized
            } else {
                self.currentPasswordErrorLabel.text = ""
            }
            
//            if currentPasswordTF.text?.validatePassword() == false {
//                self.currentPasswordErrorLabel.text = "COMEN_VALIDATION_FOR_PASSWORD".localized
//            } else {
//                self.currentPasswordErrorLabel.text = ""
//            }
        }
        
        if newPasswordTF.text?.isEmpty == true {
            self.newPasswordErrorLabel.text = "COMEN_NEW_PASSWORD_ADDRESS_EMPTY".localized
        } else {
            self.newPasswordErrorLabel.text = ""
        }
        
//        if newPasswordTF.text?.validatePassword() == false {
//            self.newPasswordErrorLabel.text = "COMEN_VALIDATION_FOR_PASSWORD".localized
//        } else {
//            self.newPasswordErrorLabel.text = ""
//        }
        
        if confirmTF.text?.isEmpty == true {
            self.confirmPasswordErrorLabel.text = "COMEN_NEW_PASSWORD_VALIDATION".localized
        } else {
            self.confirmPasswordErrorLabel.text = ""
        }
        
//        if confirmTF.text?.validatePassword() == false {
//            self.confirmPasswordErrorLabel.text = "COMEN_VALIDATION_FOR_PASSWORD".localized
//        } else {
//            self.confirmPasswordErrorLabel.text = ""
//        }
        
        if newPasswordTF.text != confirmTF.text {
            self.confirmPasswordErrorLabel.text = "COMEN_CONFIRM_PASSWORD_OR_NEWPASSWORD_ADDRESS_EMPTY".localized
        } else {
            self.confirmPasswordErrorLabel.text = ""
        }
        
        if confirmPasswordErrorLabel.text?.isEmpty == false ||
            newPasswordErrorLabel.text?.isEmpty == false ||
            currentPasswordErrorLabel.text?.isEmpty == false {
            return
        }
        
        if isChangePassword {
            updatePasswordAPI(currentPassword: currentPasswordTF.text ?? "", confirmPassword: confirmTF.text ?? "")
        } else{
            forgetpasswordAPI(currentPassword: newPasswordTF.text ?? "", confirmPassword: confirmTF.text ?? "")
        }
    }
}

extension PasswordUpdateViewController : UITextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if confirmTF == textField {
            confirmPasswordErrorLabel.text = ""
        } else if newPasswordTF == textField {
            newPasswordErrorLabel.text = ""
        } else if currentPasswordTF == textField {
            currentPasswordTF.text = ""
        }
    }
}

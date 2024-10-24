//
//  PasswordUpdateViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit

class PasswordUpdateViewController: UIViewController {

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
        
        currentPasswordTF.placeholder = "COMAN_ENTER_CURRENT_PASSWORD".localized
        currentPasswordLabel.text = "COMAN_CURRENT_PASSWORD".localized
        newPasswordTF.placeholder = "COMAN_ENTER_NEW_PASSWORD".localized
        newPasswordLabel.text = "COMAN_NEW_PASSWORD".localized
        confirmTF.placeholder = "COMAN_ENTER_CONFIRM_PASSWORD".localized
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
                showAlert(title: "COMEN_ALERT".localized, message: "COMEN_CURRENT_PASSWORD_ADDRESS_EMPTY".localized)
                return
            }
            
            if currentPasswordTF.text?.validatePassword() == false {
                showAlert(title: "COMEN_ALERT".localized, message: "COMEN_CURRENT_PASSWORD_VALIDATION".localized)
                return
            }
        }
        
        if newPasswordTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_NEW_PASSWORD_ADDRESS_EMPTY".localized)
            return
        }
        
        if newPasswordTF.text?.validatePassword() == false {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_NEW_PASSWORD_VALIDATION".localized)
            return
        }
        
        if confirmTF.text?.isEmpty == true {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_CONFIRM_PASSWORD_ADDRESS_EMPTY".localized)
            return
        }
        
        if confirmTF.text?.validatePassword() == false {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_CONFIRM_PASSWORD_VALIDATION".localized)
            return
        }
        
        if newPasswordTF.text != confirmTF.text {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_CONFIRM_PASSWORD_VALIDATION".localized)
            return
        }
        
        if isChangePassword {
            updatePasswordAPI(currentPassword: currentPasswordTF.text ?? "", confirmPassword: confirmTF.text ?? "")
        } else{
            forgetpasswordAPI(currentPassword: newPasswordTF.text ?? "", confirmPassword: confirmTF.text ?? "")
        }
    }
}

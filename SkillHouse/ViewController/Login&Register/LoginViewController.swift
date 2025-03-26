//
//  LoginViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 20/09/24.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var passwordErrorLabel: UILabel!
    @IBOutlet weak var emailErrorLabel: UILabel!
    @IBOutlet weak var passwordHideUnhideButton: UIButton!
    @IBOutlet weak var dontHaveAccount: UILabel!
    @IBOutlet weak var createAccount: UIButton!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var forgetButton: UIButton!
    @IBOutlet weak var passwordHoldView: UIView!
    @IBOutlet weak var emailHoldView: UIView!
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var passwordLabel: UILabel!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var emileLabel: UILabel!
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
        
        titleLabel.text = "HELLO_AGAIN".localized
        subTitleLabel.text = "LOGIN_SUBTITLE".localized
        emileLabel.text = "COMAN_EMAIL_ADDRESS".localized
        passwordLabel.text = "COMAN_PASSWORD".localized
        passwordTF.placeholder = "COMAN_ENTER_PASSWORD".localized
        passwordTF.font = UIFont().Bold(for: FontSize.size_16)
        emailTF.font = UIFont().Bold(for: FontSize.size_16)
        forgetButton.titleLabel?.font = UIFont().regular(for: FontSize.size_14)
        loginButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_15)
        passwordTF.delegate = self
        emailTF.placeholder = "COMAN_ENTER_EMAIL_ADDRESS".localized
        emailTF.delegate = self
        forgetButton.setTitle("FORGOT_PASSWORD".localized, for: .normal)
        loginButton.setTitle("COMAN_LOGIN".localized, for: .normal)
        createAccount.setTitle("COMAN_CREATE_ACCOUNT".localized, for: .normal)
        dontHaveAccount.text = "DONT_HAVE_AN_ACCOUNT".localized
        
        loginButton.layer.cornerRadius = loginButton.frame.height/2
        createAccount.layer.cornerRadius = createAccount.frame.height/2
        createAccount.titleLabel?.font = UIFont().Bold(for: .size_15)
        
        emailHoldView.layer.cornerRadius = emailHoldView.frame.height/2
        emailHoldView.layer.borderWidth = 1
        emailHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        
        passwordHoldView.layer.cornerRadius = passwordHoldView.frame.height/2
        passwordHoldView.layer.borderWidth = 1
        passwordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        
        self.emailErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.passwordErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        chatViewModule.clearDatachatWithFrdList()
    }
    
    // Login API Calling
    func LoginAPI(email : String,password : String){
        showLoder()
        let param : [String : Any] = ["email" : email , "password" : password,"os":"ios","device_token":UserDefaultsHelper.share.getFCMTokon(key: .fcmDetail)]
        userLoginModule.userLogin(params : param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if data?.data?.status == 0 {
                    // User not verify
                    guard let vc = self.loadViewController(Storyboard: .main, ViewController: .GetYourCodeViewController) as? GetYourCodeViewController else {
                        return
                    }
                    UserDefaultsHelper.share.storeModelToUserDefault(userData: data, key: .userDetail)
                    vc.userMail = data?.data?.email ?? ""
                    vc.otpVerifyFlow = .register
                    self.navigationController?.pushViewController(vc, animated: true)
                } else {
                    // User verify
                    if let skillInfo = data?.data?.skill_id {
                        if skillInfo.id != 0 {
                            // User Profile Complated
//                            setOnlineStatus(status: 1)
                            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TabbarViewController) as? TabbarViewController else {
                                return
                            }
                            UserDefaultsHelper.share.storeModelToUserDefault(userData: data, key: .userDetail)
                            self.navigationController?.pushViewController(vc, animated: true)
                        } else {
                            // User Profile Not Complatd
                            guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
                                return
                            }
                            UserDefaultsHelper.share.storeModelToUserDefault(userData: data, key: .userDetail)
                            self.navigationController?.pushViewController(vc, animated: true)
                        }
                    } else {
                        // User Profile Not Complatd
                        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
                            return
                        }
                        UserDefaultsHelper.share.storeModelToUserDefault(userData: data, key: .userDetail)
                        self.navigationController?.pushViewController(vc, animated: true)
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func loginButtonAction(_ sender: Any) {
        // Login API Call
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
        
        if passwordTF.text?.isEmpty == true {
            self.passwordErrorLabel.text = "COMEN_PASSWORD_ADDRESS_EMPTY".localized
        } else {
            self.passwordErrorLabel.text = ""
        }
        
//        if passwordTF.text?.validatePassword() == false {
//            self.passwordErrorLabel.text = "COMEN_PASSWORD_VALIDATION".localized
//        } else {
//            self.passwordErrorLabel.text = ""
//        }
        
        if passwordErrorLabel.text?.isEmpty == false ||
            emailErrorLabel.text?.isEmpty == false {
            return
        }
        
        LoginAPI(email: emailTF.text ?? "", password: passwordTF.text ?? "")
    }
    
    @IBAction func createAccountButton(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .RegisterViewController) as? RegisterViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func passwordHideUnhideButtonAction(_ sender: Any) {
        if passwordHideUnhideButton.isSelected{
            passwordHideUnhideButton.isSelected = false
            passwordTF.isSecureTextEntry = true
        }else{
            passwordHideUnhideButton.isSelected = true
            passwordTF.isSecureTextEntry = false
        }
    }
    
    @IBAction func forgetButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .ForgetPasswordViewController) as? ForgetPasswordViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension LoginViewController: UITextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if passwordTF == textField {
            passwordErrorLabel.text = ""
        } else if emailTF == textField {
            emailErrorLabel.text = ""
        }
    }
}

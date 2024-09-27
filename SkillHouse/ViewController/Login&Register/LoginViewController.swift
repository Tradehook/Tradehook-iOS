//
//  LoginViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 20/09/24.
//

import UIKit

class LoginViewController: UIViewController {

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
        emailTF.placeholder = "COMAN_ENTER_EMAIL_ADDRESS".localized
        forgetButton.setTitle("FORGOT_PASSWORD".localized, for: .normal)
        loginButton.setTitle("COMAN_LOGIN".localized, for: .normal)
        createAccount.setTitle("COMAN_CREATE_ACCOUNT".localized, for: .normal)
        dontHaveAccount.text = "DONT_HAVE_AN_ACCOUNT".localized
        
        loginButton.layer.cornerRadius = loginButton.frame.height/2
        createAccount.layer.cornerRadius = createAccount.frame.height/2
        
        emailHoldView.layer.cornerRadius = emailHoldView.frame.height/2
        emailHoldView.layer.borderWidth = 1
        emailHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        
        passwordHoldView.layer.cornerRadius = passwordHoldView.frame.height/2
        passwordHoldView.layer.borderWidth = 1
        passwordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        
    }
    
    
    @IBAction func loginButtonAction(_ sender: Any) {
        // Login API Call
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TabbarViewController) as? TabbarViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func createAccountButton(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .RegisterViewController) as? RegisterViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func forgetButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .ForgetPasswordViewController) as? ForgetPasswordViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

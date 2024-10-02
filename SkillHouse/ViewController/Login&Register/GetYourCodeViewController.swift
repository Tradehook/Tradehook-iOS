//
//  GetYourCodeViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit

class GetYourCodeViewController: UIViewController {
    
    @IBOutlet weak var resendLabel: UILabel!
    @IBOutlet weak var verifyProceedButton: UIButton!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var topHoldBGImageView: UIImageView!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var otpView: OTPView!
    
    //MARK: - Variables
    var userLoginModule = LoginViewModule()
    var userMail = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI() {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        topHoldBGImageView.layer.cornerRadius = 30
        topHoldBGImageView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        verifyProceedButton.layer.cornerRadius = verifyProceedButton.frame.height / 2
        titleLabel.text = "GET_YOUT_CODE".localized
        subTitleLabel.text = "GET_YOUT_CODE_SUB_TITLE".localized
        subTitleLabel.text = "GET_YOUT_CODE_SUB_TITLE".localized
        verifyProceedButton.setTitle("VERIFY_AND_PROCEED".localized, for: .normal)
        
        // Resend Label
        let attributedString = NSMutableAttributedString(string: "RESEND_OTP_TEXT".localized)
        let resendRange = ("RESEND_OTP_TEXT".localized as NSString).range(of: "RESEND_CODE".localized)
        let firstRange = ("RESEND_OTP_TEXT".localized as NSString).range(of: "FIRST_RANGE".localized)
        attributedString.addAttribute(.foregroundColor, value: UIColor.blue, range: resendRange)
        attributedString.addAttribute(.foregroundColor, value: UIColor.appGrayColor?.cgColor ?? UIColor.black, range: firstRange)
        resendLabel.attributedText = attributedString
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(resendOTP(_:)))
        resendLabel.addGestureRecognizer(tapGesture)
        resendLabel.isUserInteractionEnabled = true
        
        otpView.delegate = self
        otpView.showKeyboard()
    }
    
    // Login API Calling
    func getOTPVerification(otp : String){
        showLoder()
        let param : [String : Any] = ["otp" : otp]
        userLoginModule.otpVerfiy(params : param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PasswordUpdateViewController) as? PasswordUpdateViewController else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            }else {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PasswordUpdateViewController) as? PasswordUpdateViewController else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Forget Password API
    func forgetPassword(email: String){
        resendLabel.isUserInteractionEnabled = false
        showLoder()
        let param = ["email": email]
        userLoginModule.forgetPassword(params: param) { data, status, mes in
            hideLoader()
            self.resendLabel.isUserInteractionEnabled = true
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Resend OTP Tapped in Label
    @objc func resendOTP(_ gesture: UITapGestureRecognizer) {
        forgetPassword(email: userMail)
    }

    @IBAction func verifyProceedButtonAction(_ sender: Any) {
        if otpView.otpText.count == 4 {
            getOTPVerification(otp: otpView.otpText)
        } else {
            showAlert(title: "COMEN_ALERT".localized, message: "COMEN_VERIFY_OTP_ERROR_MESSAGE".localized)
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
}

// MARK: - OTPTextField delegate methods
extension GetYourCodeViewController : OTPTextFieldDelegate {
    func didChangeText(otp: String, codeview: UIStackView) {
//        if otp.count == 4{
//            getOTPVerification(otp: otp)
//        }
    }
}

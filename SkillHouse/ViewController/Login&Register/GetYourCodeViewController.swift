//
//  GetYourCodeViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit

class GetYourCodeViewController: UIViewController {

    @IBOutlet weak var oneTF: UITextField!
    @IBOutlet weak var twoTF: UITextField!
    @IBOutlet weak var threeTF: UITextField!
    @IBOutlet weak var fourTF: UITextField!
    @IBOutlet weak var oneView: UIView!
    @IBOutlet weak var twoView: UIView!
    @IBOutlet weak var threeView: UIView!
    @IBOutlet weak var fourView: UIView!
    @IBOutlet weak var resendLabel: UILabel!
    @IBOutlet weak var verifyProceedButton: UIButton!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var topHoldBGImageView: UIImageView!
    @IBOutlet weak var topHoldView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI() {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        topHoldBGImageView.layer.cornerRadius = 30
        topHoldBGImageView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        // OTP View
        oneView.layer.cornerRadius = 10
        oneView.layer.borderColor = UIColor.borderColor?.cgColor
        oneView.layer.borderWidth = 1
        
        twoView.layer.cornerRadius = 10
        twoView.layer.borderColor = UIColor.borderColor?.cgColor
        twoView.layer.borderWidth = 1
        
        threeView.layer.cornerRadius = 10
        threeView.layer.borderColor = UIColor.borderColor?.cgColor
        threeView.layer.borderWidth = 1
        
        fourView.layer.cornerRadius = 10
        fourView.layer.borderColor = UIColor.borderColor?.cgColor
        fourView.layer.borderWidth = 1
        
        oneTF.delegate = self
        twoTF.delegate = self
        threeTF.delegate = self
        fourTF.delegate = self
        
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
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapOnLabel(_:)))
        resendLabel.addGestureRecognizer(tapGesture)
        resendLabel.isUserInteractionEnabled = true
        
    }
    
    // Function to handle the tap on the label
    @objc func handleTapOnLabel(_ gesture: UITapGestureRecognizer) {
        // RE SEND API
    }

    @IBAction func verifyProceedButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .PasswordUpdateViewController) as? PasswordUpdateViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
}

// OTP Textfield Delegate
extension GetYourCodeViewController: UITextFieldDelegate {
    
}

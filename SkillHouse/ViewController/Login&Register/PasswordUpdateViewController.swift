//
//  PasswordUpdateViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit

class PasswordUpdateViewController: UIViewController {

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
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        topHoldBGImageView.layer.cornerRadius = 30
        topHoldBGImageView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        newPasswordTF.placeholder = "COMAN_ENTER_NEW_PASSWORD".localized
        newPasswordLabel.text = "COMAN_NEW_PASSWORD".localized
        confirmTF.placeholder = "COMAN_ENTER_CONFIRM_PASSWORD".localized
        confirmPasswordLabel.text = "COMAN_CONFIRM_PASSWORD".localized
        continueButton.setTitle("COMAN_CONTINUE".localized, for: .normal)
        titleLabel.text = "CREATE_NEW_PASSWORD".localized
        subTitleLabel.text = "CREATE_NEW_PASSWORD_SUB_TITLE".localized
        
        newPasswordHoldView.layer.cornerRadius = newPasswordHoldView.frame.height / 2
        newPasswordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        newPasswordHoldView.layer.borderWidth = 1
        
        confirmPasswordHoldView.layer.cornerRadius = confirmPasswordHoldView.frame.height / 2
        confirmPasswordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        confirmPasswordHoldView.layer.borderWidth = 1
        
        continueButton.layer.cornerRadius = continueButton.frame.height / 2
        
    }

    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
    
    @IBAction func continueButtonAction(_ sender: Any) {
        // API Call
    }
}

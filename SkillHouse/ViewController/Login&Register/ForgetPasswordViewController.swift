//
//  ForgetPasswordViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit

class ForgetPasswordViewController: UIViewController {

    @IBOutlet weak var recoverPasswordButton: UIButton!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var emailHoldView: UIView!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var topHoldBGImageView: UIImageView!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI() {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        topHoldBGImageView.layer.cornerRadius = 30
        topHoldBGImageView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        titleLabel.text = "FORGOT_PASSWORD".localized
        subTitleLabel.text = "FORGOT_PASSWORD_SUB_TITLE".localized
        emailLabel.text = "COMAN_EMAIL_ADDRESS".localized
        emailTF.placeholder = "COMAN_ENTER_EMAIL_ADDRESS".localized
        recoverPasswordButton.setTitle("RECOVER_PASSWORD".localized, for: .normal)
        recoverPasswordButton.layer.cornerRadius = recoverPasswordButton.frame.height / 2
        
        emailHoldView.layer.cornerRadius = emailHoldView.frame.height / 2
        emailHoldView.layer.borderWidth = 1
        emailHoldView.layer.borderColor = UIColor.borderColor?.cgColor
    }

    @IBAction func recoverPasswordButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .GetYourCodeViewController) as? GetYourCodeViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
}

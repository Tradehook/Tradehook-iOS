//
//  ContectUsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 26/09/24.
//

import UIKit

class ContectUsViewController: UIViewController {

    @IBOutlet weak var contectUsLabel: UILabel!
    @IBOutlet weak var callNumberLabel: UILabel!
    @IBOutlet weak var callUsOnLabel: UILabel!
    @IBOutlet weak var supportEmailLabel: UILabel!
    @IBOutlet weak var emailSupportLabel: UILabel!
    @IBOutlet weak var emailSupportHoldView: UIView!
    @IBOutlet weak var callUsHoldView: UIView!
    @IBOutlet weak var topHoldView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI ()
    }
    
    func setupUI () {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        callUsHoldView.layer.cornerRadius = 10
        emailSupportHoldView.layer.cornerRadius = 10
        
        contectUsLabel.text = "CONTACT_US".localized
        callUsOnLabel.text = "CALL_US_ON".localized
        callNumberLabel.text = "MOBILE_NO".localized
        
        supportEmailLabel.text = "SUPPORT_EMAIL".localized
        emailSupportLabel.text = "E_MAIL_SUPPORT".localized
        
    }

    @IBAction func chatButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func emailButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func sideMenuAction(_ sender: Any) {
        
    }
    
    @IBAction func callOnUsButtonAction(_ sender: Any) {
        
    }
}

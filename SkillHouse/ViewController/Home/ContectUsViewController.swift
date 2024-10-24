//
//  ContectUsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 26/09/24.
//

import UIKit
import MessageUI

class ContectUsViewController: UIViewController, MFMailComposeViewControllerDelegate {

    @IBOutlet weak var titleLabel: UILabel!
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
        
        titleLabel.font = UIFont().Bold(for: FontSize.size_16)
        
        contectUsLabel.text = "CONTACT_US".localized
        callUsOnLabel.text = "CALL_US_ON".localized
        titleLabel.text = "CONTACT_US".localized
        callNumberLabel.text = "MOBILE_NO".localized
        
        supportEmailLabel.text = "SUPPORT_EMAIL".localized
        emailSupportLabel.text = "E_MAIL_SUPPORT".localized
        
    }

    @IBAction func chatButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func emailButtonAction(_ sender: Any) {
        sendEmail()
    }
    
    @IBAction func sideMenuAction(_ sender: Any) {
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: TabbarViewController.self) {
                self.navigationController!.popToViewController(controller, animated: true)
                break
            }
        }
    }
    
    @IBAction func callOnUsButtonAction(_ sender: Any) {
        callNow()
    }
    
    func sendEmail() {
        // Check if the device can send emails
        if MFMailComposeViewController.canSendMail() {
            let mail = MFMailComposeViewController()
            mail.mailComposeDelegate = self
            
            // Configure the email fields
            mail.setToRecipients(["support@skillhouse.com"]) // Email recipients
            mail.setSubject("")          // Email subject
            mail.setMessageBody("", isHTML: true) // Email body
            
            // Present the mail compose view
            present(mail, animated: true)
        } else {
            // Show an alert if email is not configured
            let alert = UIAlertController(title: "Error", message: "Mail services are not available", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }

    // Handle the result of the mail composition
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        // Dismiss the mail compose view controller
        controller.dismiss(animated: true) {
            switch result {
            case .sent:
                print("Mail sent successfully")
            case .saved:
                print("Mail saved as draft")
            case .cancelled:
                print("Mail cancelled")
            case .failed:
                print("Mail sending failed: \(String(describing: error?.localizedDescription))")
            @unknown default:
                fatalError()
            }
        }
    }
    
    func callNow() {
        let phoneNumber = "789 756 9546"
        if let phoneURL = URL(string: "tel://\(phoneNumber)") {
            
            // Check if the device can open the URL (i.e., make a phone call)
            if UIApplication.shared.canOpenURL(phoneURL) {
                UIApplication.shared.open(phoneURL, options: [:], completionHandler: nil)
            } else {
                // Show an alert if the device cannot make phone calls
                let alert = UIAlertController(title: "Error", message: "Your device cannot make phone calls.", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
            }
        }
    }
}

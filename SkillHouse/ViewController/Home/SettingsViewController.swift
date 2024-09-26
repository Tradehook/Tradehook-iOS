//
//  SettingsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 25/09/24.
//

import UIKit

class SettingsViewController: UIViewController {

    @IBOutlet weak var messageNotificationSwicth: UISwitch!
    @IBOutlet weak var deActivateProfileHoldView: UIView!
    @IBOutlet weak var changePasswordHoldView: UIView!
    @IBOutlet weak var messageNotificationHoldView: UIView!
    @IBOutlet weak var messageNotificationLabel: UILabel!
    @IBOutlet weak var changePasswordLabel: UILabel!
    @IBOutlet weak var deactivateProfileLabel: UILabel!
    @IBOutlet weak var accountLabel: UILabel!
    @IBOutlet weak var notificationLabel: UILabel!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var settingLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI () {
        profileImage.layer.cornerRadius = profileImage.frame.size.width / 2
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        deActivateProfileHoldView.layer.cornerRadius = 10
        changePasswordHoldView.layer.cornerRadius = 10
        messageNotificationHoldView.layer.cornerRadius = 10
        
        settingLabel.text = "SETTINGS".localized
        accountLabel.text = "ACCOUNT".localized
        deactivateProfileLabel.text = "DEACTIVATE_PROFILE".localized
        changePasswordLabel.text = "CHANGE_PASSWORD".localized
        notificationLabel.text = "NOTIFICATION".localized
        messageNotificationLabel.text = "MESSAGE_NOTIFICATION".localized
    }
    
    @IBAction func sideMenuButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .SideMenuViewController) as? SideMenuViewController else {
            return
        }
        let transition = CATransition()
        transition.duration = 0.3
        transition.type = CATransitionType.moveIn
        transition.subtype = CATransitionSubtype.fromLeft
        self.navigationController?.view.layer.add(transition, forKey: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func changePasswordButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func deActivateProfileButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func messageNotificationSwicthAction(_ sender: Any) {
        
    }
}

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
    @IBOutlet weak var feedPreferencesHoldView: UIView!
    @IBOutlet weak var feedPreferenceLabel: UILabel!

    var userLoginModule = LoginViewModule()
    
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
        feedPreferencesHoldView.layer.cornerRadius = 10
        
        feedPreferenceLabel.text = "FEED_PREFERENCES".localized
        settingLabel.text = "SETTINGS".localized
        accountLabel.text = "ACCOUNT".localized
        deactivateProfileLabel.text = "DEACTIVATE_PROFILE".localized
        changePasswordLabel.text = "CHANGE_PASSWORD".localized
        notificationLabel.text = "NOTIFICATION".localized
        messageNotificationLabel.text = "MESSAGE_NOTIFICATION".localized
        
        if let notityFlag = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.notification_status {
            if notityFlag == 1 {
                messageNotificationSwicth.isOn = true
            } else {
                messageNotificationSwicth.isOn = false
            }
        }
    }
    
    // User Account De Activate
    func userAccountDeActivate(){
        showLoder()
        userLoginModule.userAccountDeActivate { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .LoginViewController) as? LoginViewController else {
                    return
                }
                UserDefaultsHelper.share.removeUserDefualtsModels(key: .userDetail)
//                UserDefaultsHelper.share.removeFCMToken(key: .fcmDetail)
                self.navigationController?.pushViewController(vc, animated: true)
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // User Notification Preferences
    func userNotificationPreferences(){
        showLoder()
        userLoginModule.userNotificationPreferences { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                var loginModel = LoginModel()
                loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                if self.messageNotificationSwicth.isOn {
                    loginModel.data?.notification_status = 1
                } else {
                    loginModel.data?.notification_status = 0
                }
                UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "")
            }else {
                if let notityFlag = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.notification_status {
                    if notityFlag == 1 {
                        self.messageNotificationSwicth.isOn = true
                    } else {
                        self.messageNotificationSwicth.isOn = false
                    }
                }
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func sideMenuButtonAction(_ sender: Any) {
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: TabbarViewController.self) {
                self.navigationController!.popToViewController(controller, animated: true)
                break
            }
        }
    }
    
    @IBAction func changePasswordButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .PasswordUpdateViewController) as? PasswordUpdateViewController else {
            return
        }
        vc.isChangePassword = true
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func deActivateProfileButtonAction(_ sender: Any) {
        let alertController = UIAlertController(title: title, message: "Are you sure you want to deative your profile", preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            self.userAccountDeActivate()
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        alertController.addAction(cancelAction)
        alertController.addAction(okAction)
        present(alertController, animated: true, completion: nil)
    }
    
    @IBAction func messageNotificationSwicthAction(_ sender: Any) {
        userNotificationPreferences()
    }
    
    @IBAction func feedPreferenceButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .UserPreferencesViewController) as? UserPreferencesViewController else {
            return
        }
//        vc.delegate = self
//        if self.selectedUser.isEmpty == false {
//            self.selectedUser.removeLast()
//        }
//        vc.selectedUser = self.selectedUser
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension SettingsViewController: UserPreferencesViewControllerDelegate {
    func didSelectSkill(_ skill: [UserPreferencesInfo]) {
//        if !user.isEmpty {
//            var dummyUser = UsersListInfo()
//            dummyUser.first_name = "COMAN_ADD_MORE".localized
//            selectedUser = user
//            selectedUser.append(dummyUser)
//            tagUserDisplayCollectionView.reloadData()
//            self.collectionViewHeightConst.constant = 100
//            tagUserDisplayCollectionView.isHidden = false
//            tagCollectionHoldView.isHidden = false
//            tagUserHoldViewHeightConst.constant = 0
//            tagCollectionTopConst.constant = 0
//            tagAgencyHoldView.isHidden = true
//        } else {
//            collectionViewHeightConst.constant = 0
//            tagUserDisplayCollectionView.isHidden = true
//            tagCollectionHoldView.isHidden = true
//            tagUserHoldViewHeightConst.constant = 44
//            tagAgencyHoldView.isHidden = false
//        }
    }
}

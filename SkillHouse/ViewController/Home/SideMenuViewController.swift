//
//  SideMenuViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 25/09/24.
//

import UIKit

class SideMenuViewController: UIViewController {

    @IBOutlet weak var logoutButton: UIButton!
    @IBOutlet weak var sideMenuOptionTable: UITableView!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var userWorkLabel: UILabel!
    @IBOutlet weak var userProfileHoldView: UIView!
    @IBOutlet weak var userProfileImageView: UIImageView!
    
    //MARK: - Variables
    var userLoginModule = LoginViewModule()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI () {
        logoutButton.layer.cornerRadius = logoutButton.frame.size.height / 2
        userProfileHoldView.layer.cornerRadius = userProfileHoldView.frame.height / 2
        userProfileImageView.layer.cornerRadius = userProfileImageView.frame.height / 2
        userProfileImageView.layer.borderColor = UIColor.white.cgColor
        userProfileImageView.layer.borderWidth = 2
        
        sideMenuOptionTable.delegate = self
        sideMenuOptionTable.dataSource = self
        sideMenuOptionTable.register(cellId: .sideMenuOptionCell)
        
        if let userData = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) {
            userNameLabel.text = (userData.data?.first_name ?? "") + " " + (userData.data?.last_name ?? "")
            userWorkLabel.text = userData.data?.skill_id?.name ?? ""
            if let image = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.profile_picture {
                let placeholder = UIImage(named: "ic_profile")
                self.userProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            }
        }
    }
    
    // Logout API Calling
    func logoutAPI(){
        showLoder()
        userLoginModule.userLogout { data, status, mes in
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
    
    @IBAction func closeButtonAction(_ sender: Any) {
        self.popViewController(animation: false)
    }
    
    @IBAction func logoutButtonAction(_ sender: Any) {
        logoutAPI()
    }
}

extension SideMenuViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 6
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = sideMenuOptionTable.dequeue(cellId: .sideMenuOptionCell, indexPath: indexPath) as! SideMenuTableViewCell
        cell.setupUI(indexPath: indexPath)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0 { // Setting
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .SettingsViewController) as? SettingsViewController else {
                return
            }
            self.navigationController?.pushViewController(vc, animated: true)
        } else if indexPath.row == 1 { // Contect Us
//            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ContectUsViewController) as? ContectUsViewController else {
//                return
//            }
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .webViewConrtoller) as? WebViewConrtoller else {
                return
            }
            vc.sideMenuType = .contactus
            self.navigationController?.pushViewController(vc, animated: true)
        }  else if indexPath.row == 2 {
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .webViewConrtoller) as? WebViewConrtoller else {
                return
            }
            vc.sideMenuType = .aboutus
            self.navigationController?.pushViewController(vc, animated: true)
        } else if indexPath.row == 3 {
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .webViewConrtoller) as? WebViewConrtoller else {
                return
            }
            vc.sideMenuType = .help
            self.navigationController?.pushViewController(vc, animated: true)
        } else if indexPath.row == 4 {
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .webViewConrtoller) as? WebViewConrtoller else {
                return
            }
            vc.sideMenuType = .terms
            self.navigationController?.pushViewController(vc, animated: true)
        } else if indexPath.row == 5 {
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .webViewConrtoller) as? WebViewConrtoller else {
                return
            }
            vc.sideMenuType = .privacy
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    func openURL(url: String) {
        if let url = URL(string: url) {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                print("Cannot open URL")
            }
        } else {
            print("Invalid URL")
        }
    }
}

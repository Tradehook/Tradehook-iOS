//
//  TabbarViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 25/09/24.
//

import UIKit

class TabbarViewController: UIViewController {

    @IBOutlet weak var homeContainerView: UIView!
    @IBOutlet weak var addPostContainersView: UIView!
    @IBOutlet weak var profileContainerView: UIView!
    @IBOutlet weak var workContainersView: UIView!
    @IBOutlet weak var messageContainerView: UIView!
    
    @IBOutlet weak var profileHoldVIew: UIView!
    @IBOutlet weak var workHoldView: UIView!
    @IBOutlet weak var messageHoldView: UIView!
    @IBOutlet weak var homeHoldView: UIView!
    @IBOutlet weak var tabbarHoldView: UIView!
    @IBOutlet weak var profileIcon: UIImageView!
    @IBOutlet weak var workIcon: UIImageView!
    @IBOutlet weak var messageIcon: UIImageView!
    @IBOutlet weak var homeIcon: UIImageView!
    @IBOutlet weak var profileLabel: UILabel!
    @IBOutlet weak var workLabel: UILabel!
    @IBOutlet weak var messageLabel: UILabel!
    @IBOutlet weak var homeLabel: UILabel!
    @IBOutlet weak var tabbarHoldViewHeight : NSLayoutConstraint!

    var homeVC : HomeViewController?
//    var messageVC : MessageViewController?
    var mapListingVC : MapListingViewController?
    var addPostVC : AddPostViewController?
    var workVC : WorkViewController?
    var profileVC : ProfileViewController?
    var isAddPostSelected = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setOnlineStatus(status: 1) // Online
        setupUI()
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "MoveToProfileScreenTab"), object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(MoveToProfileScreenTab(notification:)),
                                               name: NSNotification.Name(rawValue: "MoveToProfileScreenTab"),
                                               object: nil)
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "HideCustomTabbar"), object: nil)
        NotificationCenter.default.addObserver(self,
            selector: #selector(handleTabbarVisibility(_:)),
            name: NSNotification.Name("HideCustomTabbar"),
            object: nil)
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "MoveToJobsScreenTab"), object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(MoveToJobsScreenTab(notification:)),
                                               name: NSNotification.Name(rawValue: "MoveToJobsScreenTab"),
                                               object: nil)
    }
    
    @objc func MoveToProfileScreenTab(notification: NSNotification) {
        setupTabbarView(tabView: self.profileHoldVIew)
        profileIcon.image = UIImage(named: "ic_selected_profile")
        profileVC?.refreshProfileScreenData()
        hideContainer(hideView: profileContainerView)
        isAddPostSelected = false
    }
    
    @objc func MoveToJobsScreenTab(notification: NSNotification) {
        self.messageButtonAction(self)
    }
    
    @objc func handleTabbarVisibility(_ notification: Notification) {
        if let hide = notification.object as? Bool {
            setTabbar(hidden: hide)
        }
    }
    
    func setupUI () {
        // Tabbar UI setup
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        tabbarHoldView.layer.cornerRadius = self.tabbarHoldView.frame.height / 2
        homeHoldView.layer.cornerRadius = self.homeHoldView.frame.height / 2
        homeHoldView.backgroundColor = .white.withAlphaComponent(0.1)
        messageHoldView.layer.cornerRadius = self.messageHoldView.frame.height / 2
        profileHoldVIew.layer.cornerRadius = self.profileHoldVIew.frame.height / 2
        workHoldView.layer.cornerRadius = self.workHoldView.frame.height / 2
        
        homeLabel.text = "HOME".localized
//        messageLabel.text = "MESSAGE".localized
        messageLabel.text = "JOBS".localized
        workLabel.text = "WORK".localized
        profileLabel.text = "PROFILE".localized
        
        // Container Setup
        for childViewController in self.children {
            if let homeVC = childViewController as? HomeViewController {
                self.homeVC = homeVC
            }
        }
        
        for childViewController in self.children {
//            if let messageVC = childViewController as? MessageViewController {
//                self.messageVC = messageVC
//            }
            if let mapListingVC = childViewController as? MapListingViewController {
                self.mapListingVC = mapListingVC
            }
        }
        
        for childViewController in self.children {
            if let addPostVC = childViewController as? AddPostViewController {
                self.addPostVC = addPostVC
            }
        }
        
        for childViewController in self.children {
            if let workVC = childViewController as? WorkViewController {
                self.workVC = workVC
            }
        }
        
        for childViewController in self.children {
            if let profileVC = childViewController as? ProfileViewController {
                self.profileVC = profileVC
            }
        }
        
        notificationCounterHandler = {
            self.homeVC?.setupNavNotificationCount()
//            self.messageVC?.setupNavNotificationCount()
            self.mapListingVC?.setupNavNotificationCount()
            self.workVC?.setupNavNotificationCount()
            self.profileVC?.setupNavNotificationCount()
        }
        
        // Message Button Tapped Handler
        messageButtonTappedCloaser = {
            self.setupTabbarView(tabView: self.messageHoldView)
//            self.messageIcon.image = UIImage(named: "ic_message_selected")
            self.messageIcon.image = UIImage(named: "ic_selected_job")
            self.hideContainer(hideView: self.messageContainerView)
        }
        fatchSetting()
        setupEditPostDetials()
        setupAddPost()
        setupProfileMove()
        tokenExperied()
        homeTabSelection()
        workTabSelection()
        messageTabSelection()
        
        DispatchQueue.main.async {
            notificationMarkUnReadCounter { success, error in
                if success == true{
                    self.homeVC?.setupNavNotificationCount()
//                    self.messageVC?.setupNavNotificationCount()
                    self.mapListingVC?.setupNavNotificationCount()
                    self.workVC?.setupNavNotificationCount()
                    self.profileVC?.setupNavNotificationCount()
                }
            }
        }
    }
    
    func tokenExperied() {
        // MultiUser Login Closer Handler
        tokenExperiedCloser = {
            guard let vc = self.loadViewController(Storyboard: .main, ViewController: .LoginViewController) as? LoginViewController else {
                return
            }
            UserDefaultsHelper.share.removeUserDefualtsModels(key: .userDetail)
//            UserDefaultsHelper.share.removeFCMToken(key: .fcmDetail)
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    func setupAddPost() {
        moveToAddPost = {
            self.profileIcon.image = UIImage(named: "ic_profile_unselected")
            self.homeIcon.image = UIImage(named: "ic_unselected_home")
            self.workIcon.image = UIImage(named: "ic_unselected_work")
//            self.messageIcon.image = UIImage(named: "ic_message_unselected")
            self.messageIcon.image = UIImage(named: "ic_unselected_job")
            UIView.animate(withDuration: 1.0) {
                self.homeHoldView.backgroundColor = .clear
                self.profileHoldVIew.backgroundColor = .clear
                self.messageHoldView.backgroundColor = .clear
                self.workHoldView.backgroundColor = .clear
            }
            self.hideContainer(hideView: self.addPostContainersView)
            self.addPostVC?.freshPostDetailsSetup()
            self.addPostVC?.editScreenToMove()
        }
    }
    
    func setupProfileMove() {
        moveToProfile = {
            self.profileIcon.image = UIImage(named: "ic_selected_profile")
            self.homeIcon.image = UIImage(named: "ic_unselected_home")
            self.workIcon.image = UIImage(named: "ic_unselected_work")
//            self.messageIcon.image = UIImage(named: "ic_message_unselected")
            self.messageIcon.image = UIImage(named: "ic_unselected_job")
            UIView.animate(withDuration: 1.0) {
                self.homeHoldView.backgroundColor = .clear
                self.profileHoldVIew.backgroundColor = .clear
                self.messageHoldView.backgroundColor = .clear
                self.workHoldView.backgroundColor = .clear
            }
            self.setupTabbarView(tabView: self.profileHoldVIew)
            self.hideContainer(hideView: self.profileContainerView)
            self.isAddPostSelected = false
        }
    }
    
    func setupEditPostDetials() {
        moveToEditPost = {  homeFeedDetails, isProfileToEdit in
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RefreshAddPostScreen"), object: nil)
            self.profileIcon.image = UIImage(named: "ic_profile_unselected")
            self.homeIcon.image = UIImage(named: "ic_unselected_home")
            self.workIcon.image = UIImage(named: "ic_unselected_work")
//            self.messageIcon.image = UIImage(named: "ic_message_unselected")
            self.messageIcon.image = UIImage(named: "ic_unselected_job")
            self.addPostVC?.isEditScreenToMove = isProfileToEdit
            UIView.animate(withDuration: 1.0) {
                self.homeHoldView.backgroundColor = .clear
                self.profileHoldVIew.backgroundColor = .clear
                self.messageHoldView.backgroundColor = .clear
                self.workHoldView.backgroundColor = .clear
            }
            self.hideContainer(hideView: self.addPostContainersView)
            self.addPostVC?.setupEditPostDetails(homeFeed: homeFeedDetails)
        }
    }
    
    func homeTabSelection() {
        moveToHome = {
            self.setupTabbarView(tabView: self.homeHoldView)
            self.homeIcon.image = UIImage(named: "ic_home_selected")
            self.hideContainer(hideView: self.homeContainerView)
            self.isAddPostSelected = false
            if self.homeVC?.postTableView.numberOfSections ?? 0 > 0 && self.homeVC?.postTableView.numberOfRows(inSection: 0) ?? 0 > 0 {
                let topIndexPath = IndexPath(row: 0, section: 0)
                self.homeVC?.postTableView.scrollToRow(at: topIndexPath, at: .top, animated: true)
            }
            self.homeVC?.homeModule.homeFeedClearData()
            self.homeVC?.getHomeFeed()
        }
    }
    
    func workTabSelection() {
        moveToWorkTab = {
            self.setupTabbarView(tabView: self.workHoldView)
            self.workIcon.image = UIImage(named: "ic_selected_work")
            self.hideContainer(hideView: self.workContainersView)
            self.isAddPostSelected = false
        }
    }
    
    func messageTabSelection() {
        moveToMessageTab = {
            self.setupTabbarView(tabView: self.messageHoldView)
//            self.messageIcon.image = UIImage(named: "ic_message_selected")
            self.messageIcon.image = UIImage(named: "ic_selected_job")
            self.hideContainer(hideView: self.messageContainerView)
            self.isAddPostSelected = false
//            self.messageVC?.chatWithFriendUserList(search: "")
        }
    }
    
    
    // Fatch Setting API
    func fatchSetting(){
//        showLoder()
        userLoginModule.fatchSetting { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func addButtonAction(_ sender: Any) {
       
        profileIcon.image = UIImage(named: "ic_profile_unselected")
        homeIcon.image = UIImage(named: "ic_unselected_home")
        workIcon.image = UIImage(named: "ic_unselected_work")
//        messageIcon.image = UIImage(named: "ic_message_unselected")
        messageIcon.image = UIImage(named: "ic_unselected_job")
        if isAddPostSelected == false {
            self.addPostVC?.freshPostDetailsSetup()
        }
        UIView.animate(withDuration: 1.0) {
            self.homeHoldView.backgroundColor = .clear
            self.profileHoldVIew.backgroundColor = .clear
            self.messageHoldView.backgroundColor = .clear
            self.workHoldView.backgroundColor = .clear
        }
        hideContainer(hideView: addPostContainersView)
        isAddPostSelected = true // One to One tapped add post Button UI handler Flag
    }
    
    @IBAction func workButtonAction(_ sender: Any) {
        setupTabbarView(tabView: self.workHoldView)
        workIcon.image = UIImage(named: "ic_selected_work")
        hideContainer(hideView: workContainersView)
        isAddPostSelected = false
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RefreshWorkScreenData"), object: nil)
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
        if messageIcon.image == UIImage(named: "ic_selected_job") {
            return
        }
        NotificationCenter.default.post(name: NSNotification.Name("JobsTabbarClicked"), object: nil)
        setupTabbarView(tabView: self.messageHoldView)
//        messageIcon.image = UIImage(named: "ic_message_selected")
        messageIcon.image = UIImage(named: "ic_selected_job")
        hideContainer(hideView: messageContainerView)
        isAddPostSelected = false
    }
    
    @IBAction func profileButtonAction(_ sender: Any) {
        setupTabbarView(tabView: self.profileHoldVIew)
        profileIcon.image = UIImage(named: "ic_selected_profile")
        profileVC?.refreshProfileScreenData()
        hideContainer(hideView: profileContainerView)
        isAddPostSelected = false
    }
    
    @IBAction func homeButtonAction(_ sender: Any) {
        setupTabbarView(tabView: self.homeHoldView)
        homeIcon.image = UIImage(named: "ic_home_selected")
        hideContainer(hideView: homeContainerView)
        isAddPostSelected = false
    }
    
    func setupTabbarView(tabView: UIView) {
        profileIcon.image = UIImage(named: "ic_profile_unselected")
        homeIcon.image = UIImage(named: "ic_unselected_home")
        workIcon.image = UIImage(named: "ic_unselected_work")
//        messageIcon.image = UIImage(named: "ic_message_unselected")
        messageIcon.image = UIImage(named: "ic_unselected_job")
        UIView.animate(withDuration: 1.0) {
            self.homeHoldView.backgroundColor = .clear
            self.profileHoldVIew.backgroundColor = .clear
            self.messageHoldView.backgroundColor = .clear
            self.workHoldView.backgroundColor = .clear
            tabView.backgroundColor = .white.withAlphaComponent(0.1)
        }
    }
    
    // Hide Container View
    func hideContainer(hideView : UIView){
        homeContainerView.isHidden = true
        messageContainerView.isHidden = true
        workContainersView.isHidden = true
        profileContainerView.isHidden = true
        addPostContainersView.isHidden = true
        hideView.isHidden = false
    }
    
    func setTabbar(hidden: Bool, animated: Bool = true) {
        self.tabbarHoldViewHeight.constant = hidden == true ? -60 : 40
        if animated {
            UIView.animate(withDuration: 0.3) {
                self.tabbarHoldView.alpha = hidden ? 0 : 1
            } completion: { _ in
                self.tabbarHoldView.isHidden = hidden
            }
        } else {
            tabbarHoldView.isHidden = hidden
        }
    }
}

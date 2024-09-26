//
//  HomeViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 25/09/24.
//

import UIKit

class HomeViewController: UIViewController {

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
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        // Tabbar UI setup
        
        tabbarHoldView.layer.cornerRadius = self.tabbarHoldView.frame.height / 2
        homeHoldView.layer.cornerRadius = self.homeHoldView.frame.height / 2
        homeHoldView.backgroundColor = .white.withAlphaComponent(0.1)
        messageHoldView.layer.cornerRadius = self.messageHoldView.frame.height / 2
        profileHoldVIew.layer.cornerRadius = self.profileHoldVIew.frame.height / 2
        workHoldView.layer.cornerRadius = self.workHoldView.frame.height / 2
        
        homeLabel.text = "HOME".localized
        messageLabel.text = "MESSAGE".localized
        workLabel.text = "WORK".localized
        profileLabel.text = "PROFILE".localized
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
    
    @IBAction func addButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func workButtonAction(_ sender: Any) {
        setupTabbarView(tabView: self.workHoldView)
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
        setupTabbarView(tabView: self.messageHoldView)
    }
    
    @IBAction func profileButtonAction(_ sender: Any) {
        setupTabbarView(tabView: self.profileHoldVIew)
    }
    
    @IBAction func homeButtonAction(_ sender: Any) {
        setupTabbarView(tabView: self.homeHoldView)
    }
    
    func setupTabbarView(tabView: UIView) {
        UIView.animate(withDuration: 1.5) {
            self.homeHoldView.backgroundColor = .clear
            self.profileHoldVIew.backgroundColor = .clear
            self.messageHoldView.backgroundColor = .clear
            self.workHoldView.backgroundColor = .clear
            tabView.backgroundColor = .white.withAlphaComponent(0.1)
        }
    }
}

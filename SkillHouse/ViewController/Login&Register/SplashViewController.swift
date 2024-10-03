//
//  SplashViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 20/09/24.
//

import UIKit

class SplashViewController: UIViewController {

    @IBOutlet weak var getStartLabel: UILabel!
    @IBOutlet weak var getStartHoldView: UIView!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI() {
        self.subTitleLabel.text = "WELCOME_SUB_TITLE".localized
        self.titleLabel.text = "WELCOME_TITLE".localized
        self.getStartLabel.text = "GET_STARTED".localized
        
        self.getStartHoldView.layer.cornerRadius = getStartHoldView.frame.size.height / 2
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//            if let _ = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) {
//                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .HomeViewController) as? HomeViewController else {
//                    return
//                }
//                self.navigationController?.pushViewController(vc, animated: true)
//            } else {
                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .LoginViewController) as? LoginViewController else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
//            }
        }
    }
}


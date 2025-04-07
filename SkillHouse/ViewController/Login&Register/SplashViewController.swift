//
//  SplashViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 20/09/24.
//

import UIKit
import CoreLocation

class SplashViewController: UIViewController {

//    @IBOutlet weak var getStartLabel: UILabel!
//    @IBOutlet weak var getStartHoldView: UIView!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    
    var locationManagerHalper = LocationManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        locationManagerHalper.delegate = self
        locationManagerHalper.requestLocationPermission()
        locationManagerHalper.startUpdatingLocation()
    }

    func setupUI() {
        self.subTitleLabel.text = "WELCOME_SUB_TITLE".localized
        self.titleLabel.text = "WELCOME_TITLE".localized
        
        self.titleLabel.font = UIFont().Bold(for: FontSize.size_30)
        self.subTitleLabel.font = UIFont().semiBold(for: FontSize.size_18)
        
//        self.getStartLabel.text = "GET_STARTED".localized
        
//        self.getStartHoldView.layer.cornerRadius = getStartHoldView.frame.size.height / 2
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.email?.isEmpty == false {
                // User Profile Create
                var userDetails = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)
                if userDetails?.data?.status == 1 {
                    // User Profile Create and Verify & Done
                    if let skillInfo = userDetails?.data?.skill_id {
                        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TabbarViewController) as? TabbarViewController else {
                            return
                        }
                        self.navigationController?.pushViewController(vc, animated: true)
                    } else {
                        // User Profile Not Verify & Done
                        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .LoginViewController) as? LoginViewController else {
                            return
                        }
                        self.navigationController?.pushViewController(vc, animated: true)
                    }
                } else {
                    // User Profile Not Verify & Done
                    guard let vc = self.loadViewController(Storyboard: .main, ViewController: .LoginViewController) as? LoginViewController else {
                        return
                    }
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            } else {
                // User Profile not create (New User)
                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .LoginViewController) as? LoginViewController else {
                    return
                }
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
}


extension SplashViewController: LocationManagerDelegate {
    func locationUpdated(_ location: CLLocation) {
        
    }
}

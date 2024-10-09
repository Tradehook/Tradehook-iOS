//
//  MessageDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 08/10/24.
//

import UIKit

class MessageDetailsViewController: UIViewController {

    @IBOutlet weak var topHoldView: UIView!
    
    @IBOutlet weak var userProfileImage: UIImageView!
    @IBOutlet weak var onlineStatusImage: UIImageView!
    @IBOutlet weak var onlineStatusLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        userProfileImage.layer.cornerRadius = userProfileImage.frame.height / 2
        userNameLabel.text = "Ann Chovey"
        userNameLabel.font = UIFont().Bold(for: FontSize.size_16)
        onlineStatusLabel.font = UIFont().regular(for: FontSize.size_13)
        onlineStatusLabel.text = "Online"
        
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
    }

    @IBAction func threeDotButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
}

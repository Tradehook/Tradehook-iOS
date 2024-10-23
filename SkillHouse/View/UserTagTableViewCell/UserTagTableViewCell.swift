//
//  UserTagTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/10/24.
//

import UIKit

class UserTagTableViewCell: UITableViewCell {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var userTypeLabel: UILabel!
    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    
    }
    
    func setupUI () {
        holdView.layer.cornerRadius = 20
        profileImageView.layer.cornerRadius = profileImageView.frame.height / 2
        holdView.layer.borderColor = UIColor.borderColor?.cgColor
    }
    
    func userDetails(users:UsersListInfo) {
        
        if users.user_type == 3 {
            self.userTypeLabel.text = users.skill_id?.name
        } else if users.user_type == 2 {
            self.userTypeLabel.text = users.agency_name
        }
        
        self.profileNameLabel.text = (users.first_name ?? "") + " " + (users.last_name ?? "")
        if let image = users.logo {
            let placeholder = UIImage(named: "ic_profile")
            self.profileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
    }
    
}

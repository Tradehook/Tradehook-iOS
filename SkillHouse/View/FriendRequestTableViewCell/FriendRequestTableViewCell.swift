//
//  FriendRequestTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/11/24.
//

import UIKit

protocol FriendRequestTableViewCellEventDelegate: AnyObject {
    func didTapAcceptButton(connectionId: Int)
    func didTapClose(connectionId: Int)
}

class FriendRequestTableViewCell: UITableViewCell {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var inviteButton: UIButton!
    @IBOutlet weak var userSkillNameLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var profileImages: UIImageView!
    
    var delegate: FriendRequestTableViewCellEventDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.profileImages.layer.cornerRadius = self.profileImages.layer.frame.size.width / 2
        
        self.userNameLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.userSkillNameLabel.font = UIFont().regular(for: FontSize.size_13)
        self.inviteButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_14)
        self.inviteButton.layer.cornerRadius = self.inviteButton.layer.frame.size.height / 2
        
        self.holdView.layer.cornerRadius = 20
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setupUI(users:UsersListInfo) {
        self.userNameLabel.text = (users.first_name ?? "") + " " + (users.last_name ?? "")
        self.userSkillNameLabel.text = "ADD_CONNECTION_MESSAGE".localized
        if let image = users.profile_picture {
            let placeholder = UIImage(named: "ic_profile")
            self.profileImages.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
    }
    
    
    @IBAction func inviteButtonAction(_ sender: UIButton) {
        delegate?.didTapAcceptButton(connectionId: sender.tag)
    }
    
    @IBAction func closeButtonAction(_ sender: UIButton) {
        delegate?.didTapClose(connectionId: sender.tag)
    }
}

//
//  AddConnectionTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/11/24.
//

import UIKit

protocol AddConnectionTableViewCellDelegate: AnyObject {
    func didTapInviteButton(inviteConnectionId : Int)
}

class AddConnectionTableViewCell: UITableViewCell {

    @IBOutlet weak var widthConst: NSLayoutConstraint!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var inviteButton: UIButton!
    @IBOutlet weak var userSkillNameLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var profileImages: UIImageView!
    
    var delegate: AddConnectionTableViewCellDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.profileImages.layer.cornerRadius = self.profileImages.layer.frame.size.width / 2
        
        self.userNameLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.userSkillNameLabel.font = UIFont().regular(for: FontSize.size_13)
        self.inviteButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        self.inviteButton.layer.cornerRadius = self.inviteButton.layer.frame.size.height / 2
        
        self.holdView.layer.cornerRadius = 20
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setupUI(users:UsersListInfo) {
        self.userNameLabel.text = (users.first_name ?? "") + " " + (users.last_name ?? "")
        self.userSkillNameLabel.text = users.skill_id?.name ?? ""
        if let image = users.profile_picture {
            let placeholder = UIImage(named: "ic_profile")
            self.profileImages.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
        if users.is_friend == true {
            inviteButton.setTitle("", for: .normal)
            widthConst.constant = 0
            inviteButton.isEnabled = false
        } else if users.is_request_sent == true {
            inviteButton.setTitle("Already Sent", for: .normal)
            widthConst.constant = 115
            inviteButton.isEnabled = false
        } else {
            inviteButton.setTitle("Invite", for: .normal)
            widthConst.constant = 70
            inviteButton.isEnabled = true
        }
    }
    
    
    @IBAction func inviteButtonAction(_ sender: UIButton) {
        self.delegate?.didTapInviteButton(inviteConnectionId: sender.tag)
    }
}

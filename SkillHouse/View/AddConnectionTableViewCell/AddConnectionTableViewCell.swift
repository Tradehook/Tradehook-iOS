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
        self.inviteButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_14)
        self.inviteButton.layer.cornerRadius = self.inviteButton.layer.frame.size.height / 2
        
        self.holdView.layer.cornerRadius = 20
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setupUI(indexPath: IndexPath) {
        
    }
    
    
    @IBAction func inviteButtonAction(_ sender: Any) {
        self.delegate?.didTapInviteButton(inviteConnectionId: 0)
    }
}

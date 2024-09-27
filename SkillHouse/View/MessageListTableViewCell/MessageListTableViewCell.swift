//
//  MessageListTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class MessageListTableViewCell: UITableViewCell {

    @IBOutlet weak var messageNumberLabel: UILabel!
    @IBOutlet weak var messageTimeLabel: UILabel!
    @IBOutlet weak var userMessageLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    @IBOutlet weak var messageNumberHoldView: UIView!
    @IBOutlet weak var holdView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI() {
        self.messageNumberHoldView.layer.cornerRadius = messageNumberHoldView.frame.size.height / 2
        self.contentView.cornerRadius = 20
        self.holdView.cornerRadius = 20
    }
    
    func setupUI(indexPath: IndexPath) {
        
    }
    
}

//
//  NotificationListCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 24/10/24.
//

import UIKit

class NotificationListCell: UITableViewCell {

    @IBOutlet weak var holdView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI () {
        self.holdView.layer.cornerRadius = 20
        self.contentView.layer.cornerRadius = 20
    }
    
}

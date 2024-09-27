//
//  WorkListingTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class WorkListingTableViewCell: UITableViewCell {

    @IBOutlet weak var workTypeLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var companyDetailLabel: UILabel!
    @IBOutlet weak var companyLogoImageView: UIImageView!
    @IBOutlet weak var holdView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUIForCell()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUIForCell() {
        
        self.contentView.layer.cornerRadius = 20
        self.holdView.layer.cornerRadius = 20
    }
    
    func setupUI(indexPath: IndexPath) {
        
    }
}

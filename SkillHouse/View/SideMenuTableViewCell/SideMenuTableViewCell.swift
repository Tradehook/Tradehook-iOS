//
//  SideMenuTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 25/09/24.
//

import UIKit

class SideMenuTableViewCell: UITableViewCell {

    @IBOutlet weak var optionNameLabel: UILabel!
    @IBOutlet weak var iconImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI(indexPath: IndexPath) {
        self.iconImage.image = UIImage(named: sideMenuIcon[indexPath.row])
        self.optionNameLabel.text = sideMenuName[indexPath.row]
    }
}

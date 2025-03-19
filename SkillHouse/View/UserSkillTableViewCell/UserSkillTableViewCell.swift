//
//  UserTagTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/10/24.
//

import UIKit

class UserSkillTableViewCell: UITableViewCell {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var skillNameLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    
    }
    
    func setupUI () {
        holdView.layer.cornerRadius = 20
        holdView.layer.borderColor = UIColor.appBlue.cgColor
    }
    
    func userSkill(skill:UserPreferencesInfo) {
        
        self.skillNameLabel.text = skill.name ?? ""
    
    }
    
}

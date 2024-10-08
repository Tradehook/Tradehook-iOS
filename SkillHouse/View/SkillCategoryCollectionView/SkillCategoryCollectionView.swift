//
//  SkillCategoryCollectionView.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 08/10/24.
//

import UIKit

class SkillCategoryCollectionView: UICollectionViewCell {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var checkmarkImageView: UIImageView!
    @IBOutlet weak var categoryLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.categoryLabel.font = UIFont().regular(for: FontSize.size_16)
        self.holdView.layer.cornerRadius = 20
        self.holdView.layer.masksToBounds = true
        self.holdView.layer.borderColor = UIColor.borderColor?.cgColor
        self.holdView.layer.borderWidth = 1
    }

    func setupUI (categoryName: String,isSelected: Bool) {
        DispatchQueue.main.async {
            self.categoryLabel.text = categoryName
            self.checkmarkImageView.image = isSelected ? UIImage(named: "ic_round_selected") : UIImage(named: "ic_round_unselected")
        }
    }
}

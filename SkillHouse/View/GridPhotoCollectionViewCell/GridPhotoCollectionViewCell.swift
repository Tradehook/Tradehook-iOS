//
//  GridPhotoCollectionViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 04/10/24.
//

import UIKit

class GridPhotoCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var chooseProfileImage: UIButton!

    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.contentView.layer.cornerRadius = 20
        self.profileImage.layer.cornerRadius = 20
        
    }
    
    func setupImages(image: String) {
        let placeholder = UIImage(named: "ic_profile")
        self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
    }

}

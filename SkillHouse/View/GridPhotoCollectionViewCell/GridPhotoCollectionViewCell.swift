//
//  GridPhotoCollectionViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 04/10/24.
//

import UIKit

class GridPhotoCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var profileImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.contentView.layer.cornerRadius = 20
        self.profileImage.layer.cornerRadius = 20
        
    }

}

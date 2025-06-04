//
//  LikesTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/10/24.
//

import UIKit

protocol LikesTableViewCellDelegate: AnyObject {
    func postLikeTapped(indexPath: IndexPath)
}

class LikesTableViewCell: UITableViewCell {

    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    
    var delegate: LikesTableViewCellDelegate?
    var indexPath = IndexPath()
    var likeInfo = LikeInfo()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    func setupUI() {
        profileImageView.layer.cornerRadius = profileImageView.frame.size.height / 2
        profileImageView.layer.borderColor = UIColor.lightGray.cgColor
        profileImageView.layer.borderWidth = 0.5
        DispatchQueue.main.async {
            self.profileNameLabel.font = UIFont().Bold(for: FontSize.size_16)
        }
    }
    
    func setComment(likeInfo:LikeInfo,indexPath:IndexPath) {
        self.indexPath = indexPath
        self.likeInfo = likeInfo
        let placeholder = UIImage(named: "ic_profile")
        if let profile = likeInfo.profile_picture {
            self.profileImageView.sd_setImage(with: URL(string: profile), placeholderImage: placeholder, options: [], completed: nil)
        }
        profileNameLabel.text = likeInfo.user
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func likeUserButtonAction(_ sender: Any) {
        self.delegate?.postLikeTapped(indexPath: indexPath)
    }
}

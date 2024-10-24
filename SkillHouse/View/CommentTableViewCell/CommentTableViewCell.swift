//
//  CommentTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/10/24.
//

import UIKit

protocol CommentTableViewCellDelegate: AnyObject {
    func postLikeTapped(indexPath: IndexPath)
}

class CommentTableViewCell: UITableViewCell {

    @IBOutlet weak var likeUnlikeButton: UIButton!
    @IBOutlet weak var likeCounteLabel: UILabel!
    @IBOutlet weak var likeImages: UIImageView!
    @IBOutlet weak var userCommentLabel: UILabel!
    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    
    var delegate: CommentTableViewCellDelegate?
    var indexPath = IndexPath()
    var commentInfo = CommentInfo()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    func setupUI() {
        profileImageView.layer.cornerRadius = profileImageView.frame.size.height / 2
        DispatchQueue.main.async {
            self.profileNameLabel.font = UIFont().Bold(for: FontSize.size_15)
            self.userCommentLabel.font = UIFont().regular(for: FontSize.size_12)
            self.likeCounteLabel.font = UIFont().regular(for: FontSize.size_10)
        }
    }
    
    func setComment(commentInfo:CommentInfo,indexPath:IndexPath) {
        self.indexPath = indexPath
        self.commentInfo = commentInfo
        let placeholder = UIImage(named: "ic_profile")
        if let profile = commentInfo.profile_picture {
            self.profileImageView.sd_setImage(with: URL(string: profile), placeholderImage: placeholder, options: [], completed: nil)
        }
        profileNameLabel.text = commentInfo.user
        userCommentLabel.text = commentInfo.comment
        likeCounteLabel.text = "\(commentInfo.like_count ?? 0)"
        
        if commentInfo.user_like?.type == 1 {
            // Like
            likeImages.image = UIImage(named: "ic_like")
            likeUnlikeButton.isSelected = true
        } else {
            // Unlike
            likeImages.image = UIImage(named: "ic_unlike")
            likeUnlikeButton.isSelected = false
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func likeUnlikeButtonAction(_ sender: Any) {
        if likeUnlikeButton.isSelected == true {
            likeUnlikeButton.isSelected = false
            likeImages.image = UIImage(named: "ic_unlike")
            if let likeCount = commentInfo.like_count {
                likeCounteLabel.text = "\(likeCount - 1)"
            }
        } else {
            likeUnlikeButton.isSelected = true
            likeImages.image = UIImage(named: "ic_like")
            if let likeCount = commentInfo.like_count {
                likeCounteLabel.text = "\(likeCount + 1)"
            }
        }
        self.delegate?.postLikeTapped(indexPath: indexPath)
    }
}

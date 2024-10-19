//
//  CommentTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/10/24.
//

import UIKit

class CommentTableViewCell: UITableViewCell {

    @IBOutlet weak var likeUnlikeButton: UIButton!
    @IBOutlet weak var likeCounteLabel: UILabel!
    @IBOutlet weak var likeImages: UIImageView!
    @IBOutlet weak var userCommentLabel: UILabel!
    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    func setupUI() {
        profileImageView.layer.cornerRadius = profileImageView.frame.size.height / 2
        profileNameLabel.font = UIFont().Bold(for: FontSize.size_15)
        userCommentLabel.font = UIFont().regular(for: FontSize.size_12)
        likeCounteLabel.font = UIFont().regular(for: FontSize.size_10)
        
        profileNameLabel.text = "Rutvik Patel"
        userCommentLabel.text = "like Un lai ke But ton lai kae U nl aik e aBuat ton lik aeUn likeB utton like Unlike Button lik eUnl ikeBut ton"
        likeCounteLabel.text = "200"
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func likeUnlikeButtonAction(_ sender: Any) {
    }
}

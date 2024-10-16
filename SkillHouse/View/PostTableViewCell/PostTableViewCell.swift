//
//  PostTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class PostTableViewCell: UITableViewCell {

    @IBOutlet weak var likeButton: UIButton!
    @IBOutlet weak var postDescriptionLabel: UILabel!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var postHoldView: UIView!
    @IBOutlet weak var workTypeLabel: UILabel!
    @IBOutlet weak var postWorkTypeHoldView: UIView!
    @IBOutlet weak var postImageHoldView: UIView!
    @IBOutlet weak var userProfileImageView: UIImageView!
    @IBOutlet weak var postTimeLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    
    
    @IBOutlet weak var companyDetailHoldView: UIView!
    @IBOutlet weak var companyDetailLabel: UILabel!
    @IBOutlet weak var companyProfileImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUIForCell()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUIForCell(){
        postWorkTypeHoldView.layer.cornerRadius = postWorkTypeHoldView.frame.height / 2
        userProfileImageView.layer.cornerRadius = userProfileImageView.frame.height / 2
        companyProfileImageView.layer.cornerRadius = companyProfileImageView.frame.height / 2
        
        contentView.layer.cornerRadius = 30
        holdView.layer.cornerRadius = 30
    }
    
    func setupUI(indexPath: IndexPath,homeFeedDetails:HomeFeedDetailsModel) {
        if homeFeedDetails.type == 2 { // type == 2 ( Post ) || type == 1 ( Job )
            self.companyDetailHoldView.isHidden = true
            self.postHoldView.isHidden = false
            // Post
            self.postDescriptionLabel.text = homeFeedDetails.post?.short_description
            self.workTypeLabel.text = homeFeedDetails.post?.skill_id?.name ?? ""
            self.postTimeLabel.text = timeAgoSince(dateString: homeFeedDetails.post?.created_at ?? "")
            self.userNameLabel.text = (homeFeedDetails.post?.author?.first_name ?? "") + " " + (homeFeedDetails.post?.author?.last_name ?? "")
            
            if let image = homeFeedDetails.post?.author?.logo {
                let placeholder = UIImage(named: "ic_profile")
                self.userProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            }
            
            if homeFeedDetails.post?.user_like == 1 {
                // Like
                likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
            } else {
                // Unlike
                likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
            }
        } else {
//            Steel Bilders required 10 painters experience range from 2-4 years
            self.companyDetailHoldView.isHidden = false
            self.postHoldView.isHidden = true
            var description = ""
            description.append(" required ")
            description.append("\(homeFeedDetails.job?.number_of_employees ?? 0) ")
            description.append(homeFeedDetails.job?.skill_category ?? "")
            description.append(" experience range from ")
            description.append(homeFeedDetails.job?.experiance_range ?? "")
            
            let noEmployessLabelAttributedString = NSMutableAttributedString()
            noEmployessLabelAttributedString.appendBoldText(homeFeedDetails.job?.agency?.agency_name ?? "", size: .size_13,color: .black)
            noEmployessLabelAttributedString.appendNormalText(description, size: .size_13,color: .black)
            companyDetailLabel.attributedText = noEmployessLabelAttributedString
            if let image = homeFeedDetails.job?.agency?.logo {
                let placeholder = UIImage(named: "ic_profile")
                self.companyProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            }
            if homeFeedDetails.job?.user_like == 1 {
                // Like
                likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
            } else {
                // Unlike
                likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
            }
        }
    }
    
    // User Post UI Setup
    func userPostSetupUI(homeFeedDetails:HomeFeedPostDetails) {
        self.companyDetailHoldView.isHidden = true
        self.postHoldView.isHidden = false
        // Post
        self.postDescriptionLabel.text = homeFeedDetails.short_description
        self.workTypeLabel.text = homeFeedDetails.skill_id?.name ?? ""
        self.postTimeLabel.text = timeAgoSince(dateString: homeFeedDetails.created_at ?? "")
        self.userNameLabel.text = (homeFeedDetails.author?.first_name ?? "") + " " + (homeFeedDetails.author?.last_name ?? "")
        
        if let image = homeFeedDetails.author?.logo {
            let placeholder = UIImage(named: "ic_profile")
            self.userProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
        
        if homeFeedDetails.user_like == 1 {
            // Like
            likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
        } else {
            // Unlike
            likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
        }
    }
    
    @IBAction func shareButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func commentButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func likeButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func moreButtonAction(_ sender: Any) {
        
    }
}

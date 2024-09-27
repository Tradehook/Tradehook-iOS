//
//  PostTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class PostTableViewCell: UITableViewCell {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var postHoldView: UIView!
    @IBOutlet weak var workTypeLabel: UIView!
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
    
    func setupUI(indexPath: IndexPath) {
        if indexPath.row % 2 == 0 {
            self.companyDetailHoldView.isHidden = true
            self.postHoldView.isHidden = false
        } else {
            self.companyDetailHoldView.isHidden = false
            self.postHoldView.isHidden = true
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

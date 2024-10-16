//
//  PostDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class PostDetailsViewController: UIViewController {

    @IBOutlet weak var likeButton: UIButton!
    @IBOutlet weak var postImages: UIImageView!
    @IBOutlet weak var postUserProfileImageView: UIImageView!
    @IBOutlet weak var postTImeLabel: UILabel!
    @IBOutlet weak var postUserNameLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var postDescripationTextView: UITextView!
    @IBOutlet weak var postTItleLabel: UILabel!
    @IBOutlet weak var workTypeHoldView: UIView!
    @IBOutlet weak var workTypeLabel: UILabel!
    @IBOutlet weak var postImagesHoldView: UIView!
    @IBOutlet weak var endrosePostButton: UIButton!
    
    var homeFeedDetails = HomeFeedDetailsModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI () {
        self.endrosePostButton.setTitle("ENDROSE_POST".localized, for: .normal)
        self.endrosePostButton.layer.cornerRadius = self.endrosePostButton.frame.height / 2
        self.workTypeHoldView.layer.cornerRadius = self.workTypeHoldView.frame.height / 2
        self.postUserProfileImageView.layer.cornerRadius = self.postUserProfileImageView.frame.height / 2
        self.postImages.layer.cornerRadius = 20
        
        self.postTItleLabel.text = homeFeedDetails.post?.short_description
        self.postDescripationTextView.text = homeFeedDetails.post?.content
        self.workTypeLabel.text = homeFeedDetails.post?.skill_id?.name ?? ""
        self.postTImeLabel.text = timeAgoSince(dateString: homeFeedDetails.post?.created_at ?? "")
        self.postUserNameLabel.text = (homeFeedDetails.post?.author?.first_name ?? "") + " " + (homeFeedDetails.post?.author?.last_name ?? "")
        
        if let image = homeFeedDetails.post?.author?.logo {
            let placeholder = UIImage(named: "ic_profile")
            self.postUserProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
        locationLabel.text = homeFeedDetails.post?.location
        
        if homeFeedDetails.post?.user_like == 1 {
            // Like
            likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
        } else {
            // Unlike
            likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
    
    @IBAction func endrosePostButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func likeButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func commentButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func shareButtonAction(_ sender: Any) {
        
    }
}

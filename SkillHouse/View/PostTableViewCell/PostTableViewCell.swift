//
//  PostTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

protocol PostDetailsDelegate: AnyObject {
    func postOptionTapped(indexPath: IndexPath,moreButton: UIButton)
    func postLikeTapped(indexPath: IndexPath)
    func postCometTapped(indexPath: IndexPath)
    func postShareTapped(indexPath: IndexPath)
    func userProfileTapped(indexPath: IndexPath)
    
    func jobLikeTapped(indexPath: IndexPath)
    func jobCometTapped(indexPath: IndexPath)
    func jobShareTapped(indexPath: IndexPath)
    
    func tappebleButton(indexPath: IndexPath)
}

class PostTableViewCell: UITableViewCell {
    
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var userProfileTapped: UIButton!
    @IBOutlet weak var moreButton: UIButton!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var postPhotoGridCollectionView: UICollectionView!
    @IBOutlet weak var likeButton: UIButton!
    @IBOutlet weak var likeLabel: UILabel!
    @IBOutlet weak var postDescriptionLabel: UILabel!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var postHoldView: UIView!
    @IBOutlet weak var workTypeLabel: UILabel!
    @IBOutlet weak var postWorkTypeHoldView: UIView!
    @IBOutlet weak var postImageHoldView: UIView!
    @IBOutlet weak var userProfileImageView: UIImageView!
    @IBOutlet weak var postTimeLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var jobLocationLabel: UILabel!
    @IBOutlet weak var jobLikeButton: UIButton!
    @IBOutlet weak var jobLikeLabel: UILabel!
    @IBOutlet weak var companyDetailHoldView: UIView!
    @IBOutlet weak var companyDetailLabel: UILabel!
    @IBOutlet weak var companyProfileImageView: UIImageView!
    @IBOutlet weak var postHoldImageViewHeight : NSLayoutConstraint!
    @IBOutlet weak var postHoldViewHeight : NSLayoutConstraint!

    var homeFeedDetails = HomeFeedDetailsModel()
    var indexPath = IndexPath()
    var delegate:PostDetailsDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUIForCell()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUIForCell(){
        postHoldViewHeight.constant = UIDevice.current.userInterfaceIdiom == .pad ? 600 : 450
        postHoldImageViewHeight.constant = UIDevice.current.userInterfaceIdiom == .pad ? 450 : 300
        postWorkTypeHoldView.layer.cornerRadius = postWorkTypeHoldView.frame.height / 2
        userProfileImageView.layer.cornerRadius = userProfileImageView.frame.height / 2
        companyProfileImageView.layer.cornerRadius = companyProfileImageView.frame.height / 2
        
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_PHOTO_VIDEO_EMPTY_MESSAGE".localized
            
        self.postPhotoGridCollectionView.delegate = self
        self.postPhotoGridCollectionView.dataSource = self
        self.postPhotoGridCollectionView.register(cellId: .postMediaPlayerCollectionView)
        self.postPhotoGridCollectionView.layer.cornerRadius = 30
        self.postPhotoGridCollectionView.layer.borderColor = UIColor.borderColor?.cgColor
        self.postPhotoGridCollectionView.layer.borderWidth = 1
        self.jobLocationLabel.font = UIFont().regular(for: FontSize.size_12)
        
        contentView.layer.cornerRadius = 30
        holdView.layer.cornerRadius = 30
        
        pageController.currentPage = 0              // Start at the first page
        pageController.hidesForSinglePage = true
    }
    
    func setupUI(indexPath: IndexPath,homeFeedDetails:HomeFeedDetailsModel) {
        
        self.homeFeedDetails = homeFeedDetails
        self.indexPath = indexPath
        if homeFeedDetails.type == 2 { // type == 2 ( Post ) || type == 1 ( Job )
            self.likeLabel.isHidden = self.homeFeedDetails.post?.like_count ?? 0 > 0 ? false : true
            self.likeLabel.text = "\( self.homeFeedDetails.post?.like_count ?? 0)"
            self.companyDetailHoldView.isHidden = true
            self.postHoldView.isHidden = false
            // Post
            pageController.numberOfPages = homeFeedDetails.post?.galleries?.count ?? 0
            self.postDescriptionLabel.text = homeFeedDetails.post?.content
            if homeFeedDetails.post?.skill_id?.name?.isEmpty == false {
                self.workTypeLabel.text = homeFeedDetails.post?.skill_id?.name ?? ""
                self.workTypeLabel.isHidden = false
                self.postWorkTypeHoldView.isHidden = false
            } else {
                self.workTypeLabel.isHidden = true
                self.postWorkTypeHoldView.isHidden = true
            }
            self.postTimeLabel.text = timeAgoSince(dateString: homeFeedDetails.post?.created_at ?? "")
            
            var usersNameDisplay = ""
            
            if homeFeedDetails.post?.accepted_users?.isEmpty == false {
                usersNameDisplay = (homeFeedDetails.post?.author?.first_name ?? "") + " 🤝 "
                
                usersNameDisplay.append((homeFeedDetails.post?.accepted_users?.first?.first_name ?? ""))
                
                if (homeFeedDetails.post?.accepted_users?.count ?? 0) > 1 {
                    usersNameDisplay.append(" and " + "\((homeFeedDetails.post?.accepted_users?.count ?? 0) - 1) other")
                }
                print(usersNameDisplay)
            } else {
                usersNameDisplay = (homeFeedDetails.post?.author?.first_name ?? "")
                print(usersNameDisplay)
            }
            self.userNameLabel.text = usersNameDisplay
            
            if let image = homeFeedDetails.post?.author?.profile_picture {
                let placeholder = UIImage(named: "ic_profile")
                self.userProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            }
            
            if homeFeedDetails.post?.user_like?.type == 1 {
                // Like
                likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
                likeButton.isSelected = true
            } else {
                // Unlike
                likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
                likeButton.isSelected = false
            }
            self.postPhotoGridCollectionView.reloadData()
            if homeFeedDetails.post?.galleries?.count ?? 0 > 0 {
                errorLabel.isHidden = true
            } else {
                errorLabel.isHidden = false
            }
        } else {
            self.jobLikeLabel.isHidden = self.homeFeedDetails.job?.like_count ?? 0 > 0 ? false : true
            self.jobLikeLabel.text = "\( self.homeFeedDetails.job?.like_count ?? 0)"
//            Steel Bilders required 10 painters experience range from 2-4 years
            self.companyDetailHoldView.isHidden = false
            self.postHoldView.isHidden = true
            var description = ""
//            description.append(" required ")
            description.append(" is looking for ")
            description.append("\(homeFeedDetails.job?.number_of_employees ?? 0) ")
            description.append(homeFeedDetails.job?.skill_category ?? "")
//            description.append(" experience range from ")
            description.append(" with ")
            description.append(homeFeedDetails.job?.experiance_range ?? "")
            description.append(" experience.")
            
            let noEmployessLabelAttributedString = NSMutableAttributedString()
            noEmployessLabelAttributedString.appendBoldText(homeFeedDetails.job?.agency?.agency_name ?? "", size: .size_13,color: .black)
            noEmployessLabelAttributedString.appendNormalText(description, size: .size_13,color: .black)
            companyDetailLabel.attributedText = noEmployessLabelAttributedString
            if let image = homeFeedDetails.job?.agency?.logo {
                let placeholder = UIImage(named: "ic_profile")
                self.companyProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            }
            jobLocationLabel.text = homeFeedDetails.job?.location ?? ""
            if homeFeedDetails.job?.user_likes?.type == 1 {
                // Like
                jobLikeButton.setImage(UIImage(named: "ic_like"), for: .normal)
                jobLikeButton.isSelected = true
            } else {
                // Unlike
                jobLikeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
                jobLikeButton.isSelected = false
            }
        }
    }
    
    // User Post UI Setup
    func userPostSetupUI(homeFeedDetails:HomeFeedPostDetails,indexPath: IndexPath) {
        pageController.numberOfPages = homeFeedDetails.galleries?.count ?? 0
        self.homeFeedDetails.post = homeFeedDetails
        self.indexPath = indexPath
        self.likeLabel.isHidden = self.homeFeedDetails.post?.like_count ?? 0 > 0 ? false : true
        self.likeLabel.text = "\( self.homeFeedDetails.post?.like_count ?? 0)"
        self.companyDetailHoldView.isHidden = true
        self.postHoldView.isHidden = false
        // Post
        self.postDescriptionLabel.text = homeFeedDetails.content
        if homeFeedDetails.skill_id?.name?.isEmpty == false {
            self.workTypeLabel.text = homeFeedDetails.skill_id?.name ?? ""
            self.workTypeLabel.isHidden = false
            self.postWorkTypeHoldView.isHidden = false
        } else {
            self.workTypeLabel.isHidden = true
            self.postWorkTypeHoldView.isHidden = true
        }
        self.postTimeLabel.text = timeAgoSince(dateString: homeFeedDetails.created_at ?? "")
        
        var usersNameDisplay = ""
        
        if homeFeedDetails.accepted_users?.isEmpty == false {
            usersNameDisplay = (homeFeedDetails.author?.first_name ?? "") + " 🤝 "
            
            usersNameDisplay.append((homeFeedDetails.accepted_users?.first?.first_name ?? ""))
            
            if (homeFeedDetails.accepted_users?.count ?? 0) > 1 {
                usersNameDisplay.append(" and " + "\((homeFeedDetails.accepted_users?.count ?? 0) - 1) other")
            }
            print(usersNameDisplay)
        } else {
            usersNameDisplay = (homeFeedDetails.author?.first_name ?? "")
            print(usersNameDisplay)
        }
        
        self.userNameLabel.text = usersNameDisplay
        
//        self.userNameLabel.text = (homeFeedDetails.author?.first_name ?? "") + " " + (homeFeedDetails.author?.last_name ?? "")
        
        if let image = homeFeedDetails.author?.profile_picture {
            let placeholder = UIImage(named: "ic_profile")
            self.userProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
        
        if homeFeedDetails.user_like?.type == 1 {
            // Like
            likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
            likeButton.isSelected = true
        } else {
            // Unlike
            likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
            likeButton.isSelected = false
        }
        if homeFeedDetails.galleries?.count ?? 0 > 0 {
            errorLabel.isHidden = true
        } else {
            errorLabel.isHidden = false
        }
        self.postPhotoGridCollectionView.reloadData()
    }
    
    
    @IBAction func userProfileButtonAction(_ sender: Any) {
        delegate?.userProfileTapped(indexPath: indexPath)
    }
    
    // Post Action Handler
    @IBAction func shareButtonAction(_ sender: Any) {
        delegate?.postShareTapped(indexPath: indexPath)
    }
    
    @IBAction func commentButtonAction(_ sender: Any) {
        delegate?.postCometTapped(indexPath: indexPath)
    }
    
    @IBAction func likeButtonAction(_ sender: Any) {
        if likeButton.isSelected == true {
            likeButton.isSelected = false
            likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
            let likeCount = (self.homeFeedDetails.post?.like_count ?? 0) - 1
            if likeCount > 0 {
                self.likeLabel.text = "\(likeCount)"
                self.likeLabel.isHidden = false
                self.homeFeedDetails.post?.like_count = likeCount
            } else{
                self.likeLabel.text = "\(0)"
                self.likeLabel.isHidden = true
                self.homeFeedDetails.post?.like_count = 0
            }
        } else {
            likeButton.isSelected = true
            likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
            let likeCount = (self.homeFeedDetails.post?.like_count ?? 0) + 1
            self.likeLabel.text = "\(likeCount)"
            self.likeLabel.isHidden = false
            self.homeFeedDetails.post?.like_count = likeCount
        }
        delegate?.postLikeTapped(indexPath: indexPath)
    }
    
    // Job Action Handler
    @IBAction func jobShareButtonAction(_ sender: Any) {
        delegate?.jobShareTapped(indexPath: indexPath)
    }
    
    @IBAction func jobCommentButtonAction(_ sender: Any) {
        delegate?.jobCometTapped(indexPath: indexPath)
    }
    
    @IBAction func jobLikeButtonAction(_ sender: Any) {
        if jobLikeButton.isSelected == true {
            jobLikeButton.isSelected = false
            jobLikeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
            let likeCount = (self.homeFeedDetails.job?.like_count ?? 0) - 1
            if likeCount > 0 {
                self.jobLikeLabel.text = "\(likeCount)"
                self.jobLikeLabel.isHidden = false
                self.homeFeedDetails.job?.like_count = likeCount
            } else{
                self.jobLikeLabel.text = "\(0)"
                self.jobLikeLabel.isHidden = true
                self.homeFeedDetails.job?.like_count = 0
            }
        } else {
            jobLikeButton.isSelected = true
            jobLikeButton.setImage(UIImage(named: "ic_like"), for: .normal)
            let likeCount = (self.homeFeedDetails.job?.like_count ?? 0) + 1
            self.jobLikeLabel.text = "\(likeCount)"
            self.jobLikeLabel.isHidden = false
            self.homeFeedDetails.job?.like_count = likeCount
        }
        delegate?.jobLikeTapped(indexPath: indexPath)
    }
    
    // Post More Button Action
    @IBAction func moreButtonAction(_ sender: Any) {
        delegate?.postOptionTapped(indexPath: indexPath, moreButton: moreButton)
    }
}

extension PostTableViewCell: UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return homeFeedDetails.post?.galleries?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = postPhotoGridCollectionView.dequeue(cellId: .postMediaPlayerCollectionView, indexPath: indexPath) as! PostMediaPlayerCollectionView
        if let postMedia = homeFeedDetails.post?.galleries {
            cell.player.pause()
            cell.setupUI(postMedias: postMedia,indexPath: indexPath)
            cell.delegate = self
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: postPhotoGridCollectionView.frame.width, height: postPhotoGridCollectionView.frame.height)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageWidth = postPhotoGridCollectionView.frame.size.width
        let currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
        
        // Update the page control
        pageController.currentPage = currentPage
    }
}

extension PostTableViewCell: PostMediaPlayerCollectionViewDelegate {
    func tappebleButton() {
        delegate?.tappebleButton(indexPath: indexPath)
    }
}

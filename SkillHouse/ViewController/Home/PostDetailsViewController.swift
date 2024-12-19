//
//  PostDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

protocol PostDetailsViewControllerDeleaget:AnyObject {
    func updatedModel(_ model:HomeFeedDetailsModel)
}

class PostDetailsViewController: UIViewController {

    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var profileView: UIButton!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var postMediaCollectionView: UICollectionView!
    @IBOutlet weak var likeButton: UIButton!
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
    var postViewModule = PostViewModule()
    var delegate:PostDetailsViewControllerDeleaget?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI () {
        self.endrosePostButton.setTitle("ENDROSE_POST".localized, for: .normal)
        self.endrosePostButton.layer.cornerRadius = self.endrosePostButton.frame.height / 2
        self.workTypeHoldView.layer.cornerRadius = self.workTypeHoldView.frame.height / 2
        self.postUserProfileImageView.layer.cornerRadius = self.postUserProfileImageView.frame.height / 2
        self.postMediaCollectionView.delegate = self
        self.postMediaCollectionView.dataSource = self
        self.postMediaCollectionView.register(cellId: .postMediaPlayerCollectionView)
        self.postMediaCollectionView.layer.cornerRadius = 30
        self.postMediaCollectionView.layer.borderColor = UIColor.borderColor?.cgColor
        self.postMediaCollectionView.layer.borderWidth = 1
        
        self.postTItleLabel.text = homeFeedDetails.post?.title
        self.postDescripationTextView.text = homeFeedDetails.post?.content
        if homeFeedDetails.post?.skill_id?.name?.isEmpty == false {
            self.workTypeLabel.text = homeFeedDetails.post?.skill_id?.name ?? ""
            self.workTypeLabel.isHidden = false
            self.workTypeHoldView.isHidden = false
        } else {
            self.workTypeLabel.isHidden = true
            self.workTypeHoldView.isHidden = true
        }
        self.postTImeLabel.text = timeAgoSince(dateString: homeFeedDetails.post?.created_at ?? "")
        self.postUserNameLabel.text = (homeFeedDetails.post?.author?.first_name ?? "") + " " + (homeFeedDetails.post?.author?.last_name ?? "")
        
        if let image = homeFeedDetails.post?.author?.profile_picture {
            let placeholder = UIImage(named: "ic_profile")
            self.postUserProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
        locationLabel.text = homeFeedDetails.post?.location
        
        if homeFeedDetails.post?.user_like?.type == 1 {
            // Like
            likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
            likeButton.isSelected = true
        } else {
            // Unlike
            likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
            likeButton.isSelected = false
        }
        
        pageController.currentPage = 0              // Start at the first page
        pageController.hidesForSinglePage = true
        pageController.numberOfPages = homeFeedDetails.post?.galleries?.count ?? 0
        
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_PHOTO_VIDEO_EMPTY_MESSAGE".localized
        
        self.postMediaCollectionView.layer.borderColor = UIColor.borderColor?.cgColor
        self.postMediaCollectionView.layer.borderWidth = 1
        
        if homeFeedDetails.post?.galleries?.count != 0 {
            self.errorLabel.isHidden = true
//            self.postMediaCollectionView.isHidden = false
        } else {
            self.errorLabel.isHidden = false
//            self.postMediaCollectionView.isHidden = true
        }
    }
    
    // Like Unlike Post API
    func likeUnlikePost(postId:Int,type:Int){
        let param = ["post_id":postId,"type":type] as [String : Any]
        postViewModule.postLikeUnlike(params: param) { data, status, mes in
            if data?.status ?? false {
                if let likeDetails = data?.data {
                    if likeDetails.type == 1 {
                        // Like
                        self.likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
                        self.likeButton.isSelected = true
                    } else {
                        // Unlike
                        self.likeButton.setImage(UIImage(named: "ic_unlike"), for: .normal)
                        self.likeButton.isSelected = false
                    }
                    self.homeFeedDetails.post?.user_like?.type = type
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func profileViewButtonAction(_ sender: Any) {
        if let homeFeed = homeFeedDetails.post {
            if homeFeed.is_owner == false {
//                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
//                    return
//                }
//                vc.userProfileVisit = true
//                vc.userId = homeFeed.author?.id
//                self.navigationController?.pushViewController(vc, animated: true)
                
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
                    return
                }
//                vc.userProfileVisit = true
                vc.userId = homeFeed.author?.id ?? 0
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        delegate?.updatedModel(self.homeFeedDetails)
        popViewController()
    }
    
    @IBAction func endrosePostButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func likeButtonAction(_ sender: Any) {
        
        if let postId = homeFeedDetails.post?.id {
            if let type = homeFeedDetails.post?.user_like?.type {
                if type == 2 {
                    likeUnlikePost(postId: postId, type: 1)
                } else {
                    likeUnlikePost(postId: postId, type: 2)
                }
            } else {
                likeUnlikePost(postId: postId, type: 1)
            }
        }
    }
    
    @IBAction func commentButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .CommentViewController) as? CommentViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        if let postId = homeFeedDetails.post?.id {
            vc.postId = postId
        }
        present(vc, animated: false, completion: nil)
    }
    
    @IBAction func shareButtonAction(_ sender: Any) {
        
    }
}

extension PostDetailsViewController: UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return homeFeedDetails.post?.galleries?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = postMediaCollectionView.dequeue(cellId: .postMediaPlayerCollectionView, indexPath: indexPath) as! PostMediaPlayerCollectionView
        if let postMedia = homeFeedDetails.post?.galleries {
            cell.player.pause()
            cell.setupUI(postMedias: postMedia,indexPath: indexPath)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: postMediaCollectionView.frame.width, height: postMediaCollectionView.frame.height)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageWidth = postMediaCollectionView.frame.size.width
        let currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
        
        // Update the page control
        pageController.currentPage = currentPage
    }
}

//
//  ProfileViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class ProfileViewController: UIViewController {

    @IBOutlet weak var badgeLabel: UILabel!
    @IBOutlet weak var skillLabel: UILabel!
    @IBOutlet weak var postLabel: UILabel!
    @IBOutlet weak var connectLabel: UILabel!
    @IBOutlet weak var connectNumberLabel: UILabel!
    @IBOutlet weak var postNumberLabel: UILabel!
    @IBOutlet weak var skillTypeLabel: UILabel!
    @IBOutlet weak var badgeTypeLabel: UILabel!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var fiveStar: UIImageView!
    @IBOutlet weak var fourStar: UIImageView!
    @IBOutlet weak var threeStar: UIImageView!
    @IBOutlet weak var twoStar: UIImageView!
    @IBOutlet weak var oneStar: UIImageView!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var verifyIcon: UIImageView!
    
    @IBOutlet weak var postSectionLabel: UILabel!
    @IBOutlet weak var videoLabel: UILabel!
    @IBOutlet weak var photoLabel: UILabel!
    @IBOutlet weak var postHoldView: UIView!
    @IBOutlet weak var videoHoldView: UIView!
    @IBOutlet weak var photoHoldView: UIView!
    
    @IBOutlet weak var collectionViewHeightConst: NSLayoutConstraint!
    @IBOutlet weak var gridCollectionView: UICollectionView!
    @IBOutlet weak var postTableView: UITableView!
    
    var postViewModule = PostViewModule()
    var type = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        let layout = PinterestLayout()
        gridCollectionView.collectionViewLayout = layout
        gridCollectionView.backgroundColor = .clear
        gridCollectionView.delegate = self
        gridCollectionView.dataSource = self
        gridCollectionView.register(cellId: .GridPhotoCollectionViewCell)
        
        self.postTableView.delegate = self
        self.postTableView.dataSource = self
        postTableView.register(cellId: .postTableViewCell)
        postTableView.rowHeight = UITableView.automaticDimension
        postTableView.estimatedRowHeight = 100
        postTableView.showsVerticalScrollIndicator = false
        postTableView.showsHorizontalScrollIndicator = false
        
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        self.photoHoldView.layer.cornerRadius = self.photoHoldView.frame.height / 2
        self.videoHoldView.layer.cornerRadius = self.videoHoldView.frame.height / 2
        self.postHoldView.layer.cornerRadius = self.postHoldView.frame.height / 2
        self.profileImage.layer.cornerRadius = self.profileImage.frame.height / 2
        
        self.photoLabel.text = "PHOTO".localized
        self.videoLabel.text = "VIDEOS".localized
        self.postSectionLabel.text = "POSTS".localized
        
        self.badgeLabel.text = "BADGE".localized
        self.skillLabel.text = "SKILL".localized
        self.postLabel.text = "POST".localized
        self.connectLabel.text = "CONNECTIONS".localized
        self.ratingLabel.text = "RATING".localized
        
        DispatchQueue.main.async {
            let viewHeight = self.view.frame.size.height
            self.collectionViewHeightConst.constant = (viewHeight - 410)
            
            self.profileNameLabel.font = UIFont().Bold(for: FontSize.size_25)
            self.ratingLabel.font = UIFont().Bold(for: FontSize.size_16)
            
            self.badgeLabel.font = UIFont().regular(for: FontSize.size_13)
            self.skillLabel.font = UIFont().regular(for: FontSize.size_13)
            self.postLabel.font = UIFont().regular(for: FontSize.size_13)
            self.connectLabel.font = UIFont().regular(for: FontSize.size_13)
            self.badgeTypeLabel.font = UIFont().Bold(for: FontSize.size_16)
            self.skillTypeLabel.font = UIFont().Bold(for: FontSize.size_16)
            self.postNumberLabel.font = UIFont().Bold(for: FontSize.size_16)
            self.connectNumberLabel.font = UIFont().Bold(for: FontSize.size_16)
            
            self.photoLabel.font = UIFont().Bold(for: FontSize.size_13)
            self.videoLabel.font = UIFont().Bold(for: FontSize.size_13)
            self.postSectionLabel.font = UIFont().Bold(for: FontSize.size_13)
        }
        
        if let userData = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) {
            profileNameLabel.text = userData.data?.first_name ?? "" + " " + (userData.data?.last_name ?? "")
           
            if let image = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.profile_picture {
                let placeholder = UIImage(named: "ic_profile")
                self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            }
            
            // Verify Profile Tag
            if userData.data?.status != 0 {
                verifyIcon.isHidden = false
            } else {
                verifyIcon.isHidden = true
            }
        }
        
        getUserPosts()
        getUserMediaList(type: 2)
        getUserMediaList(type: 1)
    }
    
    func mapFilterSetup (isMap: Bool) {
        if isMap {
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .MapListingViewController) as? MapListingViewController else {
                return
            }
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.present(vc, animated: false, completion: nil)
        } else {
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingViewController) as? JobListingViewController else {
                return
            }
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.present(vc, animated: false, completion: nil)
        }
    }
    
    func setupTopTabbarUI (tabView: UIView,tabLabel: UILabel) {
        UIView.animate(withDuration: 1.0) {
            self.videoHoldView.backgroundColor = .white
            self.postHoldView.backgroundColor = .white
            self.photoHoldView.backgroundColor = .white
            tabView.backgroundColor = .appBlue
            
            self.videoLabel.textColor = .black
            self.postSectionLabel.textColor = .black
            self.photoLabel.textColor = .black
            
            tabLabel.textColor = .white
        }
    }
    
    func createLayout() -> UICollectionViewLayout {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        // Define group sizes: two different heights for items
        let groupSizeShort = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .absolute(200))
        let groupSizeTall = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .absolute(250))
        
        // Two different group types for variety
        let groupShort = NSCollectionLayoutGroup.vertical(layoutSize: groupSizeShort, subitems: [item])
        let groupTall = NSCollectionLayoutGroup.vertical(layoutSize: groupSizeTall, subitems: [item])
        
        // Combine into a section
        let section = NSCollectionLayoutSection(group: groupTall) // Example for taller group
        section.orthogonalScrollingBehavior = .none
        
        return UICollectionViewCompositionalLayout(section: section)
    }
    
    // Get User All Post
    func getUserPosts(){
        showLoder()
        let param = ["page":self.postViewModule.pageId,"page_size":self.postViewModule.pageLimit] as [String : Any]
        postViewModule.getPostList(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.postTableView.reloadData()
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Get User Media List Like - Video/Photo
    func getUserMediaList(type:Int){ // Type : 1 = image,2=video
        showLoder()
        var param = [:] as [String : Any]
        if type == 1 {
            param = ["type":type,"page":self.postViewModule.imagePageId,"page_size":postViewModule.imagePageLimit] as [String : Any]
        } else {
            param = ["type":type,"page":self.postViewModule.videoPageId,"page_size":postViewModule.videoPageLimit] as [String : Any]
        }
        postViewModule.getUserMediaListing(params: param, type: type) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.gridCollectionView.reloadData()
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Delete Post API
    func deletePost(postId:Int){
        showLoder()
        let param = ["post_id":postId] as [String : Any]
        postViewModule.deletePost(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.postTableView.reloadData()
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Delete Post API
    func likeUnlikePost(postId:Int,type:Int){
//        showLoder()
        let param = ["post_id":postId,"type":type] as [String : Any]
        postViewModule.postLikeUnlike(params: param) { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
                if let likeDetails = data?.data {
                    if let index = self.postViewModule.postDetails.data?.firstIndex(where: { $0.id == postId }) {
                        self.postViewModule.postDetails.data?[index].user_like?.type = likeDetails.type
//                        self.postTableView.reloadData()
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func editButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func chatMessageAction(_ sender: Any) {
        messageButtonTappedCloaser?()
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        mapFilterSetup(isMap: isMapSelected)
    }
    
    @IBAction func sideMenuButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .SideMenuViewController) as? SideMenuViewController else {
            return
        }
        let transition = CATransition()
        transition.duration = 0.3
        transition.type = CATransitionType.moveIn
        transition.subtype = CATransitionSubtype.fromLeft
        self.navigationController?.view.layer.add(transition, forKey: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func postButtonAction(_ sender: Any) {
        self.postTableView.isHidden = false
        self.gridCollectionView.isHidden = true
        setupTopTabbarUI(tabView: self.postHoldView,tabLabel: postSectionLabel)
    }
    
    @IBAction func videoButtonAction(_ sender: Any) {
        self.postTableView.isHidden = true
        self.gridCollectionView.isHidden = false
        setupTopTabbarUI(tabView: self.videoHoldView,tabLabel: videoLabel)
        type = 2
        self.gridCollectionView.reloadData()
    }
    
    @IBAction func photoButtonAction(_ sender: Any) {
        self.postTableView.isHidden = true
        self.gridCollectionView.isHidden = false
        setupTopTabbarUI(tabView: self.photoHoldView,tabLabel: photoLabel)
        type = 1
        self.gridCollectionView.reloadData()
    }
}

extension ProfileViewController: UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if type == 1 {
            return postViewModule.userImagesList.count
        } else {
            return postViewModule.userVideoList.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeue(cellId: .GridPhotoCollectionViewCell, indexPath: indexPath) as! GridPhotoCollectionViewCell
        if type == 1 {
            if let image = postViewModule.userImagesList[indexPath.row].path {
                cell.setupImages(image: image)
            }
            
            if !postViewModule.imageLastPage {
                if (indexPath.row + 1) == postViewModule.userImagesList.count {
                    postViewModule.imagePageId += 1
                    getUserMediaList(type: 1)
                }
            }
        } else {
            if let image = postViewModule.userVideoList[indexPath.row].path {
                cell.setupImages(image: image)
            }
            if !postViewModule.videoLastPage {
                if (indexPath.row + 1) == postViewModule.userVideoList.count {
                    postViewModule.videoPageId += 1
                    getUserMediaList(type: 2)
                }
            }
        }
        return cell
    }
}

extension ProfileViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return postViewModule.postDetails.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = postTableView.dequeue(cellId: .postTableViewCell, indexPath: indexPath) as! PostTableViewCell
        if let userPosts = postViewModule.postDetails.data?[indexPath.row] {
            cell.userPostSetupUI(homeFeedDetails: userPosts, indexPath: indexPath)
            cell.delegate = self
        }
        
        if !postViewModule.thisAPILastPage {
            if (indexPath.row + 1) == postViewModule.postDetails.data?.count {
                postViewModule.pageId += 1
                getUserPosts()
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
            return
        }
        if let homeFeed = postViewModule.postDetails.data?[indexPath.row] {
            vc.homeFeedDetails.post = homeFeed
        }
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension ProfileViewController:PostDetailsDelegate {
    func jobLikeTapped(indexPath: IndexPath) {
        
    }
    
    func jobCometTapped(indexPath: IndexPath) {
        
    }
    
    func jobShareTapped(indexPath: IndexPath) {
        
    }
    
    func postOptionTapped(indexPath: IndexPath,moreButton: UIButton) {
        print("Post Option Tapped")
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        let cancelAction = UIAlertAction(title: "COMAN_CANCEL".localized, style: .cancel, handler: { (alert: UIAlertAction!) -> Void in
            // cancelAction
        })
        
        let unFollowAction = UIAlertAction(title: "COMAN_UNFOLLOW".localized, style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // unFollowAction
        })
        
        let reportAction = UIAlertAction(title:  "COMAN_REPORT".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // unFollowAction
        })
        
        let editPostAction = UIAlertAction(title:  "COMAN_EDIT_POST".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // editPostAction
        })
        
        let deletePost = UIAlertAction(title:  "COMAN_DELETE_POST".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // deletePost
            if let homeFeed = self.postViewModule.postDetails.data?[indexPath.row] {
                if let postId = homeFeed.id{
//                    self.deletePost(postId: postId)
                }
            }
        })
        
        alertController.addAction(cancelAction)
        if let homeFeed = postViewModule.postDetails.data?[indexPath.row] {
            if homeFeed.is_owner == true {
                alertController.addAction(editPostAction)
                alertController.addAction(deletePost)
            } else {
                alertController.addAction(unFollowAction)
                alertController.addAction(reportAction)
            }
        }
        
        if let popoverController = alertController.popoverPresentationController {
            popoverController.sourceView = moreButton
        }
        
        self.present(alertController, animated: true, completion: nil)
    }
    
    func postLikeTapped(indexPath: IndexPath) {
        if let homeFeed = self.postViewModule.postDetails.data?[indexPath.row] {
            if let postId = homeFeed.id{
                // user_like = 1 :- Like
                // user_like = 2 :- Unlike
                if let userLike = homeFeed.user_like {
                    if userLike.type == 2 {
                        likeUnlikePost(postId: postId, type: 1)
                    } else {
                        likeUnlikePost(postId: postId, type: 2)
                    }
                } else {
                    likeUnlikePost(postId: postId, type: 1)
                }
            }
        }
    }
    
    func postCometTapped(indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .CommentViewController) as? CommentViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        if let postId = postViewModule.postDetails.data?[indexPath.row].id {
            vc.postId = postId
        }
        present(vc, animated: false, completion: nil)
    }
    
    func postShareTapped(indexPath: IndexPath) {
        print("Post Share Tapped")
    }
}

extension ProfileViewController:PostDetailsViewControllerDeleaget {
    func updatedModel(_ model: HomeFeedDetailsModel) {
        if let models = postViewModule.postDetails.data {
            for index in 0...(models.count - 1) {
                if models[index].id == model.post?.id {
                    if let post = model.post {
                        postViewModule.postDetails.data?[index] = post
                        postTableView.reloadData()
                    }
                }
            }
        }
    }
}

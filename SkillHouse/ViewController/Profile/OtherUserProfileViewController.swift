//
//  OtherUserProfileViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 18/12/24.
//

import UIKit

class OtherUserProfileViewController: UIViewController {

    @IBOutlet weak var errorLabel: UILabel!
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
    
    @IBOutlet weak var connectionsHoldView: UIView!
    @IBOutlet weak var connectionsClearView: UIView!
    @IBOutlet weak var connectionsInnerView: UIView!
    @IBOutlet weak var connectionTitleLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var connectionSearchTF: UITextField!
    @IBOutlet weak var connectionSearchHoldView: UIView!
    @IBOutlet weak var shareButton: UIButton!
    @IBOutlet weak var connectionErrorLabel: UILabel!
    @IBOutlet weak var sendMessageButton: UIButton!
    @IBOutlet weak var sendInvitationButton: UIButton!

    var connectionViewModule = ConnectionViewModule()
    
    var postViewModule = PostViewModule()
    var userViewModule = LoginViewModule()
    var type = 1
    var selectedType = 1
    var userId = 0
    let refreshControl = UIRefreshControl()
    let gridMediaControl = UIRefreshControl()
    var selectedPostIndex : Int? = nil
    var selectedConnections : [UsersListInfo] = []
    var sharedLinkType : String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getUserPosts()
        getUserMediaList(type: 2) // Image
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.getUserMediaList(type: 1) // Video
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        setupUI()
    }
    
    func setupUI() {
        let layout = PinterestLayout()
        gridCollectionView.collectionViewLayout = layout
        gridCollectionView.backgroundColor = .clear
        gridCollectionView.delegate = self
        gridCollectionView.dataSource = self
        gridCollectionView.register(cellId: .GridPhotoCollectionViewCell)
        gridCollectionView.register(cellId: .GridVideoCollectionViewCell)
        
        self.postTableView.delegate = self
        self.postTableView.dataSource = self
        postTableView.register(cellId: .postTableViewCell)
        postTableView.rowHeight = UITableView.automaticDimension
        postTableView.estimatedRowHeight = 100
        postTableView.showsVerticalScrollIndicator = false
        postTableView.showsHorizontalScrollIndicator = false
        
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        collectionView.register(ConnectionRecentCell.nib(), forCellWithReuseIdentifier: ConnectionRecentCell.reuseIdentifier)
        
        connectionsInnerView.layer.cornerRadius = 16.0
        connectionsInnerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        connectionSearchHoldView.layer.cornerRadius = 16.0
        connectionSearchHoldView.layer.masksToBounds = true
        self.shareButton.layer.cornerRadius = 16.0
        self.shareButton.layer.masksToBounds = true
        self.sendInvitationButton.layer.cornerRadius = 16.0
        self.sendInvitationButton.layer.masksToBounds = true
        self.sendMessageButton.layer.cornerRadius = 16.0
        self.sendMessageButton.layer.masksToBounds = true
        self.connectionTitleLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.connectionTitleLabel.text = "COMEN_CONNECTION_MESSAGE" .localized
        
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
        
        self.profileImage.layer.borderWidth = 1
        self.profileImage.layer.borderColor = UIColor.white.cgColor
        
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
            self.errorLabel.font = UIFont().regular(for: FontSize.size_18)
//            COMEN_PHOTOS_ERROR_MESSAGE
//            COMEN_VIDEOS_ERROR_MESSAGE
            
            
            self.photoLabel.font = UIFont().Bold(for: FontSize.size_13)
            self.videoLabel.font = UIFont().Bold(for: FontSize.size_13)
            self.postSectionLabel.font = UIFont().Bold(for: FontSize.size_13)
        }
        getUserDetails()
        connectionSearchTF.delegate = self

        setupRefreshControl()
        
        MediaPickerHelper.shared.delegate = self
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        connectionsClearView.addGestureRecognizer(tap)
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        self.connectionsHoldView.isHidden = true
    }
    
    func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        gridMediaControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        postTableView.refreshControl = refreshControl
        gridCollectionView.refreshControl = gridMediaControl
    }
    
    @objc private func refreshData(_ sender: Any) {
        if selectedType == 1 { // Photo
            postViewModule.otherClearPhotoData()
            getUserMediaList(type: 1,loaderShow: false)
        } else if selectedType == 2 { // Video
            postViewModule.otherClearVideoData()
            getUserMediaList(type: 2,loaderShow: false)
        } else { // Post
            postViewModule.clearOtherPostData()
            getUserPosts(loaderShow: false)
        }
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
        UIView.animate(withDuration: 0.5) {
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
    
    // Get User API
    func getUserDetails(){
//        showLoder()
        let param : [String : Any] = ["user_id" : userId ]
        userLoginModule.getUserProfile(params: param) { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
                if let userDetails = data?.data {
                    self.profileNameLabel.text = (userDetails.first_name ?? "") + " " + (userDetails.last_name ?? "")
                   
                    
                    let placeholder = UIImage(named: "ic_profile")
                    self.profileImage.sd_setImage(with: URL(string: userDetails.profile_picture ?? ""), placeholderImage: placeholder, options: [], completed: nil)
                    
                    self.badgeTypeLabel.text = userDetails.badge_id?.name ?? ""
                    self.skillTypeLabel.text = userDetails.skill_id?.name ?? ""
                    self.postNumberLabel.text = "\(userDetails.post_count ?? 0)"
                    self.connectNumberLabel.text = "\(userDetails.connect_count ?? 0)"
                    self.setRating(rating: userDetails.over_all_rating ?? "")
                    
                    // Verify Profile Tag
                    if userDetails.status != 0 {
                        self.verifyIcon.isHidden = true
                    } else {
                        self.verifyIcon.isHidden = true
                    }
                    if userDetails.is_friend == true {
                        self.sendInvitationButton.isHidden = true
                    } else if userDetails.is_request_sent == true {
                        self.sendInvitationButton.isHidden = true
                    } else {
                        self.sendInvitationButton.isHidden = false
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func setRating(rating: String) {
        let filledStar = UIImage(named: "ic_star") // Filled star image
        let unfilledStar = UIImage(named: "ic_unfill_start") // Unfilled star image
        let halfIcon = UIImage(named: "ic_half_icon") // Half-filled star image
        
        let ratingValue = (Double(rating) ?? 0).rounded(toNearest: 0.5)

        // Helper to assign stars
        func assignStars(stars: [UIImage?]) {
            oneStar.image = stars[0]
            twoStar.image = stars[1]
            threeStar.image = stars[2]
            fourStar.image = stars[3]
            fiveStar.image = stars[4]
        }

        // Assign stars based on rating value
        switch ratingValue {
        case 5.0:
            assignStars(stars: [filledStar, filledStar, filledStar, filledStar, filledStar])
        case 4.5:
            assignStars(stars: [filledStar, filledStar, filledStar, filledStar, halfIcon])
        case 4.0:
            assignStars(stars: [filledStar, filledStar, filledStar, filledStar, unfilledStar])
        case 3.5:
            assignStars(stars: [filledStar, filledStar, filledStar, halfIcon, unfilledStar])
        case 3.0:
            assignStars(stars: [filledStar, filledStar, filledStar, unfilledStar, unfilledStar])
        case 2.5:
            assignStars(stars: [filledStar, filledStar, halfIcon, unfilledStar, unfilledStar])
        case 2.0:
            assignStars(stars: [filledStar, filledStar, unfilledStar, unfilledStar, unfilledStar])
        case 1.5:
            assignStars(stars: [filledStar, halfIcon, unfilledStar, unfilledStar, unfilledStar])
        case 1.0:
            assignStars(stars: [filledStar, unfilledStar, unfilledStar, unfilledStar, unfilledStar])
        case 0.5:
            assignStars(stars: [halfIcon, unfilledStar, unfilledStar, unfilledStar, unfilledStar])
        default:
            assignStars(stars: [unfilledStar, unfilledStar, unfilledStar, unfilledStar, unfilledStar])
        }
    }
    
    // Get User All Post
    func getUserPosts(loaderShow:Bool = true){
        if loaderShow {
            showLoder()
        }
        let param = ["page":self.postViewModule.otherUserPageId,"page_size":self.postViewModule.otherUserPageLimit,"author_id":userId] as [String : Any]
        postViewModule.getOtherUserPostList(params: param) { data, status, mes in
            self.refreshControl.endRefreshing()
            if loaderShow {
                hideLoader()
            }
            if data?.status ?? false {
                if self.postViewModule.otherUserPostDetails.data?.count != 0 {
                    self.postTableView.reloadData()
                    if self.selectedType == 3 {
                        self.errorLabel.isHidden = true
                        self.postTableView.isHidden = false
                    }
                } else {
                    self.postTableView.isHidden = true
                    self.errorLabel.isHidden = false
                    self.errorLabel.text = "COMEN_POSTS_ERROR_MESSAGE".localized
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Get User Media List Like - Video/Photo
    func getUserMediaList(type:Int,loaderShow:Bool = true){ // Type : 1 = image,2=video
        if loaderShow {
            showLoder()
        }
        var param = [:] as [String : Any]
        if type == 1 {
            param = ["type":type,"user_id":userId] as [String : Any]
//            param = ["type":type,"page":self.postViewModule.imagePageId,"page_size":postViewModule.imagePageLimit] as [String : Any]
        } else {
            param = ["type":type,"user_id":userId] as [String : Any]
//            param = ["type":type,"page":self.postViewModule.videoPageId,"page_size":postViewModule.videoPageLimit] as [String : Any]
        }
        postViewModule.getOtherUserMediaListing(params: param, type: type) { data, status, mes in
            if loaderShow {
                hideLoader()
            }
            self.gridMediaControl.endRefreshing()
            if data?.status ?? false {
                if self.selectedType == 1 {
                    if self.postViewModule.otherUserImagesList.count != 0  {
                        self.gridCollectionView.reloadData()
                        self.errorLabel.isHidden = true
                        self.gridCollectionView.isHidden = false
                    } else {
                        self.gridCollectionView.isHidden = true
                        self.errorLabel.isHidden = false
                        self.errorLabel.text = "COMEN_PHOTOS_ERROR_MESSAGE".localized
                    }
                } else if self.selectedType == 2 {
                    if self.postViewModule.otherUserVideoList.count != 0  {
                        self.gridCollectionView.reloadData()
                        self.errorLabel.isHidden = true
                        self.gridCollectionView.isHidden = false
                    } else {
                        self.gridCollectionView.isHidden = true
                        self.errorLabel.isHidden = false
                        self.errorLabel.text = "COMEN_VIDEOS_ERROR_MESSAGE".localized
                    }
                }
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
                if let _ = self.postViewModule.otherUserPostDetails.data {
                    self.postViewModule.clearPostData()
                    self.getUserPosts()
                    self.getUserDetails()
                }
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
                    if let index = self.postViewModule.otherUserPostDetails.data?.firstIndex(where: { $0.id == postId }) {
                        self.postViewModule.otherUserPostDetails.data?[index].user_like?.type = likeDetails.type
//                        self.postTableView.reloadData()
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // User Profile Photo Upload API
    func userProfilePhotoUpload(imageData:Data){
        showLoder()
        userViewModule.userProfilePhotoUpload(imageData: imageData) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                var loginModel = LoginModel()
                loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                loginModel.data?.profile_picture = data?.data?.profile_picture
                UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
                
                if let image = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.profile_picture {
                    let placeholder = UIImage(named: "ic_profile")
                    self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Get Connection List
    func getConnectionList(statusValue:Int){
        showLoder()
        let params : [String: Any] = ["status":statusValue]
        connectionViewModule.getConnectionModule(params: params,status: statusValue) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if self.connectionViewModule.friendListDetails.data?.isEmpty == false {
                    self.collectionView.reloadData()
                    self.connectionErrorLabel.isHidden = true
                } else {
                    self.connectionErrorLabel.isHidden = false
                    self.connectionErrorLabel.text = "COMEN_FRIENDLIST_EMPTY_MESSAGE".localized
                }
            } else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
//        messageButtonTappedCloaser?()
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
//    @IBAction func profileImagesTapped(_ sender: Any) {
////        MediaPickerHelper.shared.presentCamera(on: self)
//    }
//    
//    @IBAction func editButtonAction(_ sender: Any) {
//        moveToAddPost?()
//        
//    }
//    
    @IBAction func chatMessageAction(_ sender: Any) {
//        messageButtonTappedCloaser?()
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func messageToOtherUserButtonAction(_ sender: Any) {
        // move to message details
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MessageDetailsViewController) as? MessageDetailsViewController else {
            return
        }
        vc.userId = userId
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
//    @IBAction func mapButtonAction(_ sender: Any) {
//        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
//            return
//        }
//        vc.isEditProfile = true
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
    
//    @IBAction func sideMenuButtonAction(_ sender: Any) {
//        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .SideMenuViewController) as? SideMenuViewController else {
//            return
//        }
//        let transition = CATransition()
//        transition.duration = 0.3
//        transition.type = CATransitionType.moveIn
//        transition.subtype = CATransitionSubtype.fromLeft
//        self.navigationController?.view.layer.add(transition, forKey: nil)
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
    
    @IBAction func postButtonAction(_ sender: Any) {
        postTableView.setContentOffset(CGPoint.zero, animated: true)
        selectedType = 3
        self.postTableView.isHidden = false
        self.gridCollectionView.isHidden = true
        setupTopTabbarUI(tabView: self.postHoldView,tabLabel: postSectionLabel)
        if self.postViewModule.otherUserPostDetails.data?.count != 0 {
            self.errorLabel.isHidden = true
            self.postTableView.isHidden = false
        } else {
            self.postTableView.isHidden = true
            self.errorLabel.isHidden = false
            self.errorLabel.text = "COMEN_POSTS_ERROR_MESSAGE".localized
        }
    }
    
    @IBAction func backButton(_ sender: Any) {
        popViewController()
    }
    
    @IBAction func videoButtonAction(_ sender: Any) {
        gridCollectionView.setContentOffset(.zero, animated: false)
        selectedType = 2
        self.postTableView.isHidden = true
        self.gridCollectionView.isHidden = true
        setupTopTabbarUI(tabView: self.videoHoldView,tabLabel: videoLabel)
        type = 2
        postViewModule.clearVideoData()
        postViewModule.clearPhotoData()
        self.gridCollectionView.reloadData()
//        if self.postViewModule.otherUserVideoList.count != 0 {
//            self.errorLabel.isHidden = true
//            self.gridCollectionView.isHidden = false
//            self.gridCollectionView.reloadData()
//        } else {
//            self.gridCollectionView.isHidden = true
//            self.errorLabel.isHidden = false
//            self.errorLabel.text = "COMEN_VIDEOS_ERROR_MESSAGE".localized
//        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.getUserMediaList(type: 2,loaderShow: false) // Video
        }
        self.setupUI()
    }
    
    @IBAction func photoButtonAction(_ sender: Any) {
        gridCollectionView.setContentOffset(.zero, animated: false)
        selectedType = 1
        self.postTableView.isHidden = true
        self.gridCollectionView.isHidden = true
        setupTopTabbarUI(tabView: self.photoHoldView,tabLabel: photoLabel)
        type = 1
        postViewModule.clearVideoData()
        postViewModule.clearPhotoData()
        self.gridCollectionView.reloadData()
//        if self.postViewModule.otherUserImagesList.count != 0 {
//            self.errorLabel.isHidden = true
//            self.gridCollectionView.isHidden = false
//            self.gridCollectionView.reloadData()
//        } else {
//            self.gridCollectionView.isHidden = true
//            self.errorLabel.isHidden = false
//            self.errorLabel.text = "COMEN_PHOTOS_ERROR_MESSAGE".localized
//        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.getUserMediaList(type: 1,loaderShow: false) // Image
        }
        self.setupUI()
    }
    
    @IBAction func sendInvitationButtonAction(_ sender: Any) {
        showLoder()
        let params: [String: Any] = ["connection_id":userId]
        connectionViewModule.addConnection(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.sendInvitationButton.isHidden = true
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func shareOptionButtonAction(_ sender: Any) {
        self.connectionsHoldView.isHidden = true
        
        if sharedLinkType == "Post" {
            if let postDetails = self.postViewModule.postDetails.data?[selectedPostIndex ?? 0] {
                if let postId = postDetails.id {
                    let postLink = APIUrl.baseUrl + "/api/post/" + "\(postId)"
                    shareLink(urlString: postLink, from: self)
                }
            }
        } else {
            if let jobDetails = self.postViewModule.postDetails.data?[selectedPostIndex ?? 0] {
                if let jobId = jobDetails.id {
                    let jobLink = APIUrl.baseUrl + "/api/job/" + "\(jobId)"
                    shareLink(urlString: jobLink, from: self)
                }
            }
        }
        
    }
    
    @IBAction func sendMessageButtonAction(_ sender: Any) {

        if let postDetails = self.postViewModule.postDetails.data?[selectedPostIndex ?? 0] {
            
            var sharedLinkString : String = ""
            if sharedLinkType == "Post" {
                let postId = postDetails.id ?? 0
                sharedLinkString = APIUrl.baseUrl + "/api/post/\(postId)"
            } else {
                let jobId = postDetails.id ?? 0
                sharedLinkString = APIUrl.baseUrl + "/api/job/" + "\(jobId)"
            }
            
            let totalUsers = selectedConnections.count  // Track total users
            var completedRequests = 0  // Track completed API calls
            
            guard totalUsers > 0 else { return } // No users selected, exit early
            
            showLoder() // Show loader before making API calls
            for user in selectedConnections {
                if let userId = user.id {
                    sendMessage(
                        file: Data(),
                        id: userId,
                        type: "user",
                        message: sharedLinkString,
                        temporaryMsgId: UUID().uuidString,
                        isVideo: false
                    ) { success in
                        // Increment completed requests count
                        completedRequests += 1
                        
                        // Hide loader only when all requests are completed
                        if completedRequests == totalUsers {
                            hideLoader()
                            self.connectionsHoldView.isHidden = true
                        }
                    }
                }
            }
        }
    }
    
    func shareWithConnection(selecteduserInfo : UsersListInfo) {
        
        if self.selectedConnections.count > 0 {
            let exists = selectedConnections.contains { $0.id == selecteduserInfo.id }
            if exists == true {
                // Check if it exists and remove
                selectedConnections.removeAll { dict in
                    if let id = dict.id {
                        return id == selecteduserInfo.id
                    }
                    return false
                }
            } else {
                selectedConnections.append(selecteduserInfo)
            }
        } else {
            selectedConnections.append(selecteduserInfo)
        }
        if self.selectedConnections.count > 0 {
            self.sendMessageButton.isHidden = false
        } else {
            self.sendMessageButton.isHidden = true
        }
        self.collectionView.reloadData()
    }
    
    
    
    // send Messages Point
    func sendMessage(file: Data, id: Int, type: String, message: String, temporaryMsgId: String, isVideo: Bool, completion: @escaping (Bool) -> Void) {
        let params: [String: Any] = ["id": id, "type": type, "message": message, "temporaryMsgId": temporaryMsgId]
        
        chatViewModule.sendMessage(params: params, file: file, isVideo: isVideo) { data, status, mes in
            if data?.status ?? false {
                completion(true)  // Notify success
            } else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "")
                completion(false) // Notify failure
            }
        }
    }
}

extension OtherUserProfileViewController: UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == self.collectionView {
            return connectionViewModule.friendListDetails.data?.count ?? 0
        } else {
            if type == 1 {
                return postViewModule.otherUserImagesList.count
            } else {
                return postViewModule.otherUserVideoList.count
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == self.collectionView {
            let cell = collectionView.dequeueCell(ConnectionRecentCell.self, withIdentifier: ConnectionRecentCell.reuseIdentifier, for: indexPath)
        
            if indexPath.row < connectionViewModule.friendListDetails.data?.count ?? 0 {
                if let connectionData = connectionViewModule.friendListDetails.data?[indexPath.row] {
                  
                    var isSelected : Bool = false
                    if self.selectedConnections.count > 0 {
                        let exists = selectedConnections.contains { $0.id == connectionData.id }
                        isSelected = exists
                    }
                    cell.setup(firstName: connectionData.first_name ?? "", lastName: connectionData.last_name ?? "", imageUrl: connectionData.profile_picture ?? "", isSelectd:isSelected)
                }
            }
            return cell
        } else {
            if type == 1 {
                let cell = collectionView.dequeue(cellId: .GridPhotoCollectionViewCell, indexPath: indexPath) as! GridPhotoCollectionViewCell
                if postViewModule.otherUserImagesList.isEmpty == false {
                    if let image = postViewModule.otherUserImagesList[indexPath.row].path {
                        cell.setupImages(image: image)
                    }
                }
                
                if !postViewModule.otherImageLastPage {
                    if (indexPath.row + 1) == postViewModule.otherUserImagesList.count {
                        postViewModule.otherImagePageLimit += 1
                        getUserMediaList(type: 1)
                    }
                }
                return cell
            } else {
                let cell = collectionView.dequeue(cellId: .GridVideoCollectionViewCell, indexPath: indexPath) as! GridVideoCollectionViewCell
                if postViewModule.otherUserVideoList.isEmpty == false {
                    if let video = postViewModule.otherUserVideoList[indexPath.row].path {
                        cell.player.pause()
                        cell.setupVideoView(videoURL: video)
                    }
                }
                if !postViewModule.otherVideoLastPage {
                    if (indexPath.row + 1) == postViewModule.otherUserVideoList.count {
                        postViewModule.otherVideoPageId += 1
                        getUserMediaList(type: 2)
                    }
                }
                return cell
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        
        if collectionView == self.collectionView {
            if indexPath.row < connectionViewModule.friendListDetails.data?.count ?? 0 {
                if let connectionData = connectionViewModule.friendListDetails.data?[indexPath.row] {
                    self.shareWithConnection(selecteduserInfo: connectionData)
                }
            }
         
            return true
        }
        return true
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
//        if collectionView == self.collectionView {
            if (UIDevice.current.userInterfaceIdiom == .pad) {
                return CGSize(width: (UIScreen.main.bounds.size.width - 72)/4 , height: (UIScreen.main.bounds.size.width - 72)/4 + 50)
            } else {
                return CGSize(width: (UIScreen.main.bounds.size.width - 72)/4 , height: (UIScreen.main.bounds.size.width - 72)/4 + 50)
            }
//        }

    }
}

extension OtherUserProfileViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return postViewModule.otherUserPostDetails.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Safely dequeue the cell and ensure it's the correct type
        guard let cell = postTableView.dequeue(cellId: .postTableViewCell, indexPath: indexPath) as? PostTableViewCell else {
            fatalError("Could not dequeue PostTableViewCell")
        }

        // Safely unwrap data and ensure index is within bounds
        if let posts = postViewModule.otherUserPostDetails.data, indexPath.row < posts.count {
            let userPosts = posts[indexPath.row]
            cell.userPostSetupUI(homeFeedDetails: userPosts, indexPath: indexPath)
            cell.delegate = self
        }

        // Trigger pagination only if more pages exist and we're at the end
        if let count = postViewModule.otherUserPostDetails.data?.count,
           (indexPath.row + 1) == count,
           !postViewModule.otherUserThisAPILastPage {
            postViewModule.otherUserPageId += 1
            getUserPosts()
        }
        return cell
        
//        let cell = postTableView.dequeue(cellId: .postTableViewCell, indexPath: indexPath) as! PostTableViewCell
//        if let userPosts = postViewModule.otherUserPostDetails.data?[indexPath.row] {
//            cell.userPostSetupUI(homeFeedDetails: userPosts, indexPath: indexPath)
//            cell.delegate = self
//        }
//        
//        if !postViewModule.otherUserThisAPILastPage {
//            if (indexPath.row + 1) == postViewModule.otherUserPostDetails.data?.count {
//                postViewModule.otherUserPageId += 1
//                getUserPosts()
//            }
//        }
//        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
            return
        }
        if let homeFeed = postViewModule.otherUserPostDetails.data?[indexPath.row] {
            vc.homeFeedDetails.post = homeFeed
        }
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension OtherUserProfileViewController:PostDetailsDelegate {
    func tappebleButton(indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
            return
        }
        if let homeFeed = postViewModule.otherUserPostDetails.data?[indexPath.row] {
            vc.homeFeedDetails.post = homeFeed
        }
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func userProfileTapped(indexPath: IndexPath) {
        func userProfileTapped(indexPath: IndexPath) {
            if let homeFeed = postViewModule.otherUserPostDetails.data?[indexPath.row] {
                if homeFeed.is_owner == false {
                    guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
                        return
                    }
                    vc.userProfileVisit = true
                    vc.userId = homeFeed.author?.id
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            }
        }
    }
    
    func jobLikeTapped(indexPath: IndexPath) {
        
    }
    
    func jobCometTapped(indexPath: IndexPath) {
        
    }
    
    func jobShareTapped(indexPath: IndexPath) {
        selectedConnections.removeAll()
        sharedLinkType = "Job"
        self.selectedPostIndex = indexPath.row
        self.sendMessageButton.isHidden = true
        self.connectionsHoldView.isHidden = false
        self.getConnectionList(statusValue: 1)
//        if let jobDetails = self.postViewModule.postDetails.data?[indexPath.row] {
//            if let jobId = jobDetails.id {
//                let jobLink = APIUrl.baseUrl + "/api/job/" + "\(jobId)"
//                shareLink(urlString: jobLink, from: self)
//            }
//        }
    }
    
    func postOptionTapped(indexPath: IndexPath,moreButton: UIButton) {
        print("Post Option Tapped")
        let style: UIAlertController.Style = UIDevice.current.userInterfaceIdiom == .pad ? .alert : .actionSheet
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: style)
        
        let cancelAction = UIAlertAction(title: "COMAN_CANCEL".localized, style: .cancel, handler: { (alert: UIAlertAction!) -> Void in
            // cancelAction
        })
        
        let unFollowAction = UIAlertAction(title: "COMAN_UNFOLLOW".localized, style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // unFollowAction
        })
        
        let reportAction = UIAlertAction(title:  "COMAN_REPORT".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
//            if let homeFeed = self.postViewModule.postDetails.data?[indexPath.row] {
//                if let postId = homeFeed.id{
//                    DispatchQueue.main.async {
//                        self.reportView.postId = postId
//                        self.reportHoldView.isHidden = false
//                    }
//                }
//            }
        })
        
        let editPostAction = UIAlertAction(title:  "COMAN_EDIT_POST".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            if let homeFeed = self.postViewModule.otherUserPostDetails.data?[indexPath.row] {
                var homeFeedDetailsModel = HomeFeedDetailsModel()
                homeFeedDetailsModel.post = homeFeed
                moveToEditPost(homeFeedDetailsModel, true)
            }
        })
        
        let deletePost = UIAlertAction(title:  "COMAN_DELETE_POST".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // deletePost
            if let homeFeed = self.postViewModule.otherUserPostDetails.data?[indexPath.row] {
                if let postId = homeFeed.id{
                    self.deletePost(postId: postId)
                }
            }
        })
        
        alertController.addAction(cancelAction)
        if let homeFeed = postViewModule.otherUserPostDetails.data?[indexPath.row] {
            if homeFeed.is_owner == true {
                if homeFeed.is_editable == true {
                    let postTimeAgo = postTimeAgoSince(dateString: homeFeed.created_at ?? "")
                    if postTimeAgo < 2 {
                        alertController.addAction(editPostAction)
                    }
                    alertController.addAction(deletePost)
                } else {
                    alertController.addAction(deletePost)
                }
            } else {
                if homeFeed.is_connection == true {
                    alertController.addAction(unFollowAction)
                }
                alertController.addAction(reportAction)
            }
        }
        
        if let popoverController = alertController.popoverPresentationController {
            popoverController.sourceView = moreButton
        }
        
        self.present(alertController, animated: true, completion: nil)
    }
    
    func postLikeTapped(indexPath: IndexPath) {
        if let homeFeed = self.postViewModule.otherUserPostDetails.data?[indexPath.row] {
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
        if let postId = postViewModule.otherUserPostDetails.data?[indexPath.row].id {
            vc.postId = postId
        }
        present(vc, animated: false, completion: nil)
    }
    
    func postLikeCountTapped(indexPath: IndexPath) {
        
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .LikesViewController) as? LikesViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        if let postId = postViewModule.otherUserPostDetails.data?[indexPath.row].id {
            vc.postId = postId
        }
        vc.didSelectUserLike = { userId in
            var loginModel = LoginModel()
            loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
            if userId == loginModel.data?.id ?? 0 {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ProfileViewController) as? ProfileViewController else {
                    return
                }
                vc.selectedUserId = userId
                self.navigationController?.pushViewController(vc, animated: true)
            } else if userId == self.userId  {
                
            } else {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
                    return
                }
                vc.userId = userId
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
        present(vc, animated: false, completion: nil)
        
    }
    
    func jobLikeCountTapped(indexPath: IndexPath) {

        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .LikesViewController) as? LikesViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        if let postId = postViewModule.otherUserPostDetails.data?[indexPath.row].id {
            vc.postId = postId
        }
        vc.didSelectUserLike = { userId in
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
                return
            }
            vc.userId = userId
            self.navigationController?.pushViewController(vc, animated: true)
        }
        present(vc, animated: false, completion: nil)
        
    }
    
    func postShareTapped(indexPath: IndexPath) {
        selectedConnections.removeAll()
        sharedLinkType = "Post"
        self.selectedPostIndex = indexPath.row
        self.sendMessageButton.isHidden = true
        self.connectionsHoldView.isHidden = false
        self.getConnectionList(statusValue: 1)
//        if let postDetails = self.postViewModule.postDetails.data?[indexPath.row] {
//            if let postId = postDetails.id {
//                let postLink = APIUrl.baseUrl + "/api/post/" + "\(postId)"
//                shareLink(urlString: postLink, from: self)
//            }
//        }
    }
}

extension OtherUserProfileViewController:PostDetailsViewControllerDeleaget {
    func updatedModel(_ model: HomeFeedDetailsModel) {
        if let models = postViewModule.otherUserPostDetails.data {
            for index in 0...(models.count - 1) {
                if models[index].id == model.post?.id {
                    if let post = model.post {
                        postViewModule.otherUserPostDetails.data?[index] = post
                        postTableView.reloadData()
                    }
                }
            }
        }
    }
}

extension OtherUserProfileViewController: MediaPickerDelegate {
    func selectedVideo(_ video: URL, fileName: String) {
        
    }
    
    func selectedImages(_ images: UIImage, fileName: String) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
            userProfilePhotoUpload(imageData: imageData)
        }
    }
    
    func selectedFile(_ file: URL) {
        do {
            let data = try Data(contentsOf: file)
//            tradeLicense = data
        } catch {
            print("Error loading data: \(error)")
        }
    }
}
extension OtherUserProfileViewController: UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .AddConnectionViewController) as? AddConnectionDetailsViewController else {
            return false
        }
        if connectionsHoldView.isHidden == false {
            connectionsHoldView.isHidden = true
        }
        vc.isSearchConnection = true
        self.navigationController?.pushViewController(vc, animated: true)
        
        return false
    }
}

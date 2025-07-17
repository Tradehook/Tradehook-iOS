//
//  ProfileViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class ProfileViewController: UIViewController {

    @IBOutlet weak var notificationCounterLabel: UILabel!
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var menuButton: UIButton!
    @IBOutlet weak var addPostButton: UIButton!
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
    
    var connectionViewModule = ConnectionViewModule()
    var postViewModule = PostViewModule()
    var userViewModule = LoginViewModule()
    var type = 1
    var selectedType = 1
    let refreshControl = UIRefreshControl()
    let gridMediaControl = UIRefreshControl()
    var selectedPostIndex : Int? = nil
    var selectedConnections : [UsersListInfo] = []
    var sharedLinkType : String = ""
    var selectedUserId = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getUserPosts(loaderShow: false)
        getUserMediaList(type: 2,loaderShow: false) // Image
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.getUserMediaList(type: 1,loaderShow: false) // Video
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if selectedUserId != 0 {
            self.menuButton.setImage(UIImage.init(named: "ic_backButton"), for: .normal)
            self.menuButton.setImage(UIImage.init(named: "ic_backButton"), for: .selected)
        } else {
            self.menuButton.setImage(UIImage.init(named: "ic_white_side_menu"), for: .normal)
            self.menuButton.setImage(UIImage.init(named: "ic_white_side_menu"), for: .selected)
        }
        setupUI()
    }
    
    func setupUI() {
        self.notificationCounterLabel.font = UIFont().Bold(for: .size_12)
        self.notificationCounterLabel.layer.cornerRadius = self.notificationCounterLabel.frame.height / 2
        self.notificationCounterLabel.layer.masksToBounds = true
        self.notificationCounterLabel.layer.borderColor = UIColor.white.cgColor
        self.notificationCounterLabel.layer.borderWidth = 1
        
        collectionView.register(ConnectionRecentCell.nib(), forCellWithReuseIdentifier: ConnectionRecentCell.reuseIdentifier)
        
        connectionsInnerView.layer.cornerRadius = 16.0
        connectionsInnerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        connectionSearchHoldView.layer.cornerRadius = 16.0
        connectionSearchHoldView.layer.masksToBounds = true
        self.shareButton.layer.cornerRadius = 16.0
        self.shareButton.layer.masksToBounds = true
        self.sendMessageButton.layer.cornerRadius = 16.0
        self.sendMessageButton.layer.masksToBounds = true
        self.connectionTitleLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.connectionTitleLabel.text = "COMEN_CONNECTION_MESSAGE" .localized
        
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
    
    func refreshProfileScreenData(){
        postViewModule.clearPhotoData()
        postViewModule.clearVideoData()
        postViewModule.clearPostData()
        gridCollectionView.delegate = nil
        gridCollectionView.dataSource = nil
        getUserPosts(loaderShow: false)
        getUserMediaList(type: 2,loaderShow: false) // Image
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.getUserMediaList(type: 1,loaderShow: false) // Video
        }
        self.setupUI()
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        self.connectionsHoldView.isHidden = true
    }
    
    func setupNavNotificationCount() {
        self.notificationCounterLabel.text = String(notificationCounter)
        self.notificationCounterLabel.isHidden = notificationCounter > 0 ? false : true
    }
    
    func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        gridMediaControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        postTableView.refreshControl = refreshControl
        gridCollectionView.refreshControl = gridMediaControl
    }
    
    @objc private func refreshData(_ sender: Any) {
        if selectedType == 1 { // Photo
            postViewModule.clearPhotoData()
            getUserMediaList(type: 1,loaderShow: false)
        } else if selectedType == 2 { // Video
            postViewModule.clearVideoData()
            getUserMediaList(type: 2,loaderShow: false)
        } else { // Post
            postViewModule.clearPostData()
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
        userViewModule.getUserProfile { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
                if let userDetails = data?.data {
                    self.profileNameLabel.text = (userDetails.first_name ?? "") + " " + (userDetails.last_name ?? "")
                   
                    if let image = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.profile_picture {
                        let placeholder = UIImage(named: "ic_profile")
                        self.profileImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                    }
                    self.badgeTypeLabel.text = userDetails.badge_id?.name ?? ""
                    self.skillTypeLabel.text = userDetails.skill_id?.name ?? ""
                    self.postNumberLabel.text = "\(userDetails.post_count ?? 0)"
                    self.connectNumberLabel.text = "\(userDetails.connect_count ?? 0)"
                    self.setRating(rating: userDetails.over_all_rating ?? "")
                    
                    var loginModel = LoginModel()
                    loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
                    loginModel.data?.isFeedbackSurvey = data?.data?.isFeedbackSurvey
                    loginModel.data?.notification_status = data?.data?.notification_status
                    UserDefaultsHelper.share.storeModelToUserDefault(userData: loginModel, key: .userDetail)
                    
                    // Verify Profile Tag
                    if userDetails.status != 0 {
                        self.verifyIcon.isHidden = true
                    } else {
                        self.verifyIcon.isHidden = true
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
        if loaderShow == true {
            showLoder()
        }
        let param = ["page":self.postViewModule.pageId,"page_size":self.postViewModule.pageLimit] as [String : Any]
        postViewModule.getPostList(params: param) { data, status, mes in
            self.refreshControl.endRefreshing()
            if loaderShow == true {
                hideLoader()
            }
            if data?.status ?? false {
                if self.postViewModule.postDetails.data?.count != 0 {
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
            param = ["type":type] as [String : Any]
//            param = ["type":type,"page":self.postViewModule.imagePageId,"page_size":postViewModule.imagePageLimit] as [String : Any]
        } else {
            param = ["type":type] as [String : Any]
//            param = ["type":type,"page":self.postViewModule.videoPageId,"page_size":postViewModule.videoPageLimit] as [String : Any]
        }
        postViewModule.getUserMediaListing(params: param, type: type) { data, status, mes in
            if loaderShow {
                hideLoader()
            }
            self.gridMediaControl.endRefreshing()
            if data?.status ?? false {
                if self.selectedType == 1 {
                    if self.postViewModule.userImagesList.count != 0  {
                        self.gridCollectionView.reloadData()
                        self.errorLabel.isHidden = true
                        self.gridCollectionView.isHidden = false
                    } else {
                        self.gridCollectionView.isHidden = true
                        self.errorLabel.isHidden = false
                        self.errorLabel.text = "COMEN_PHOTOS_ERROR_MESSAGE".localized
                    }
                } else if self.selectedType == 2 {
                    if self.postViewModule.userVideoList.count != 0  {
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
                if let _ = self.postViewModule.postDetails.data {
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
                    if let index = self.postViewModule.postDetails.data?.firstIndex(where: { $0.id == postId }) {
                        var userLikeDetails = UserLikeDetails()
                        userLikeDetails.type = likeDetails.type
                        userLikeDetails.user_id = likeDetails.user_id
                        userLikeDetails.id = likeDetails.id
                        if type == 2 {
                            let likeCount = (self.postViewModule.postDetails.data?[index].like_count ?? 0) - 1
                            if likeCount > 0 {
                                self.postViewModule.postDetails.data?[index].like_count = likeCount
                            } else{
                                self.postViewModule.postDetails.data?[index].like_count = 0
                            }
                        } else {
                            let likeCount = (self.postViewModule.postDetails.data?[index].like_count ?? 0) + 1
                            self.postViewModule.postDetails.data?[index].like_count = likeCount
                        }
                        self.postViewModule.postDetails.data?[index].user_like?.type = likeDetails.type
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
    
    @IBAction func profileImagesTapped(_ sender: Any) {
//        MediaPickerHelper.shared.presentCamera(on: self)
    }
    
    @IBAction func editButtonAction(_ sender: Any) {
        moveToAddPost?()
        
    }
    
    @IBAction func connectionListAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ConnectionListManageViewController) as? ConnectionListManageViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func chatMessageAction(_ sender: Any) {
//        messageButtonTappedCloaser?()
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
            return
        }
        vc.isEditProfile = true
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func sideMenuButtonAction(_ sender: Any) {
        
        if selectedUserId != 0 {
            self.navigationController?.popViewController(animated: true)
        } else {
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
    }
    
    @IBAction func postButtonAction(_ sender: Any) {
        postTableView.setContentOffset(CGPoint.zero, animated: true)
        selectedType = 3
        self.addPostButton.isHidden = false
        self.postTableView.isHidden = false
        self.gridCollectionView.isHidden = true
        setupTopTabbarUI(tabView: self.postHoldView,tabLabel: postSectionLabel)
        postViewModule.clearPostData()
        getUserPosts(loaderShow: false)
        if self.postViewModule.postDetails.data?.count != 0 {
            self.errorLabel.isHidden = true
            self.postTableView.isHidden = false
        } else {
            self.postTableView.isHidden = true
            self.errorLabel.isHidden = false
            self.errorLabel.text = "COMEN_POSTS_ERROR_MESSAGE".localized
        }
    }
    
    @IBAction func videoButtonAction(_ sender: Any) {
        gridCollectionView.setContentOffset(.zero, animated: false)
        selectedType = 2
        self.addPostButton.isHidden = true
        self.postTableView.isHidden = true
        self.gridCollectionView.isHidden = true
        setupTopTabbarUI(tabView: self.videoHoldView,tabLabel: videoLabel)
        type = 2
        postViewModule.clearVideoData()
        postViewModule.clearPhotoData()
        self.gridCollectionView.reloadData()
//        getUserMediaList(type: 2,loaderShow: false)
//        if self.postViewModule.userVideoList.count != 0 {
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
        self.addPostButton.isHidden = true
        self.postTableView.isHidden = true
        self.gridCollectionView.isHidden = true
        setupTopTabbarUI(tabView: self.photoHoldView,tabLabel: photoLabel)
        type = 1
        postViewModule.clearVideoData()
        postViewModule.clearPhotoData()
        self.gridCollectionView.reloadData()
//        getUserMediaList(type: 1,loaderShow: false)
//        if self.postViewModule.userImagesList.count != 0 {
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

extension ProfileViewController: UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == self.collectionView {
            return connectionViewModule.friendListDetails.data?.count ?? 0
        } else {
            if type == 1 {
                return postViewModule.userImagesList.count
            } else {
                return postViewModule.userVideoList.count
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
                if postViewModule.userImagesList.isEmpty == false {
                    if let image = postViewModule.userImagesList[indexPath.row].path {
                        cell.setupImages(image: image)
                    }
                    if let postId = postViewModule.userImagesList[indexPath.row].post_id {
                        cell.chooseProfileImage.tag = postId
                        cell.chooseProfileImage.addTarget(self, action: #selector(chooseProfileImageButton(_:)), for: .touchUpInside)
                    }
                }
                
                if !postViewModule.imageLastPage {
                    if (indexPath.row + 1) == postViewModule.userImagesList.count {
                        postViewModule.imagePageId += 1
                        getUserMediaList(type: 1)
                    }
                }
                return cell
            } else {
                let cell = collectionView.dequeue(cellId: .GridVideoCollectionViewCell, indexPath: indexPath) as! GridVideoCollectionViewCell
                if postViewModule.userVideoList.isEmpty == false {
                    if let video = postViewModule.userVideoList[indexPath.row].path {
                        cell.player.pause()
                        cell.setupVideoView(videoURL: video)
                    }
                    if let postId = postViewModule.userVideoList[indexPath.row].post_id {
                        cell.chooseProfileImage.tag = postId
                        cell.chooseProfileImage.addTarget(self, action: #selector(chooseProfileVideoButton(_:)), for: .touchUpInside)
                    }
                }
                if !postViewModule.videoLastPage {
                    if (indexPath.row + 1) == postViewModule.userVideoList.count {
                        postViewModule.videoPageId += 1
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
    
    @objc func chooseProfileImageButton(_ sender: UIButton) {
        let postId = sender.tag
        print("Button clicked for postId: \(postId)")
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
            return
        }
        vc.postId = postId
        vc.sourceView = "Profile"
//        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @objc func chooseProfileVideoButton(_ sender: UIButton) {
        let postId = sender.tag
        print("Button clicked for postId: \(postId)")
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
            return
        }
        vc.postId = postId
        vc.sourceView = "Profile"
//        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension ProfileViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return postViewModule.postDetails.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = postTableView.dequeue(cellId: .postTableViewCell, indexPath: indexPath) as? PostTableViewCell else {
            fatalError("Could not dequeue PostTableViewCell")
        }

        if let posts = postViewModule.postDetails.data, indexPath.row < posts.count {
            let userPosts = posts[indexPath.row]
            cell.userPostSetupUI(homeFeedDetails: userPosts, indexPath: indexPath)
            cell.delegate = self
        }

        if let count = postViewModule.postDetails.data?.count,
           (indexPath.row + 1) == count,
           !postViewModule.thisAPILastPage {
            postViewModule.pageId += 1
            getUserPosts()
        }
        return cell
        
//        let cell = postTableView.dequeue(cellId: .postTableViewCell, indexPath: indexPath) as! PostTableViewCell
//        if let userPosts = postViewModule.postDetails.data?[indexPath.row] {
//            cell.userPostSetupUI(homeFeedDetails: userPosts, indexPath: indexPath)
//            cell.delegate = self
//        }
//        
//        if !postViewModule.thisAPILastPage {
//            if (indexPath.row + 1) == postViewModule.postDetails.data?.count {
//                postViewModule.pageId += 1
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
        if let homeFeed = postViewModule.postDetails.data?[indexPath.row] {
            vc.homeFeedDetails.post = homeFeed
        }
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension ProfileViewController:PostDetailsDelegate {
    func tappebleButton(indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
            return
        }
        if let homeFeed = postViewModule.postDetails.data?[indexPath.row] {
            vc.homeFeedDetails.post = homeFeed
        }
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func userProfileTapped(indexPath: IndexPath) {
        func userProfileTapped(indexPath: IndexPath) {
            if let homeFeed = postViewModule.postDetails.data?[indexPath.row] {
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
            if let homeFeed = self.postViewModule.postDetails.data?[indexPath.row] {
                var homeFeedDetailsModel = HomeFeedDetailsModel()
                homeFeedDetailsModel.post = homeFeed
                moveToEditPost(homeFeedDetailsModel, true)
            }
        })
        
        let deletePost = UIAlertAction(title:  "COMAN_DELETE_POST".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // deletePost
            if let homeFeed = self.postViewModule.postDetails.data?[indexPath.row] {
                if let postId = homeFeed.id{
                    self.deletePost(postId: postId)
                }
            }
        })
        
        alertController.addAction(cancelAction)
        if let homeFeed = postViewModule.postDetails.data?[indexPath.row] {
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
    
    func postLikeCountTapped(indexPath: IndexPath) {

        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .LikesViewController) as? LikesViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        if let postId = postViewModule.postDetails.data?[indexPath.row].id {
            vc.postId = postId
        }
        vc.didSelectUserLike = { userId in
            var loginModel = LoginModel()
            loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
            if userId == loginModel.data?.id ?? 0 {
                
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
        if let postId = postViewModule.postDetails.data?[indexPath.row].id {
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

extension ProfileViewController: MediaPickerDelegate {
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

extension ProfileViewController: UITextFieldDelegate {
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

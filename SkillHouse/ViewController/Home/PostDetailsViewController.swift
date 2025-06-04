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

    @IBOutlet weak var descriptionHeightConts: NSLayoutConstraint!
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var profileView: UIButton!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var postMediaCollectionView: UICollectionView!
    @IBOutlet weak var likeButton: UIButton!
    @IBOutlet weak var likeCountButton: UIButton!
    @IBOutlet weak var commentCountButton: UIButton!

    
    @IBOutlet weak var postUserProfileImageView: UIImageView!
    @IBOutlet weak var postTImeLabel: UILabel!
    @IBOutlet weak var postUserNameLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var postDescripationTextView: UITextView!
    @IBOutlet weak var postTItleLabel: UILabel!
    @IBOutlet weak var workTypeHoldView: UIView!
    @IBOutlet weak var workTypeLabel: UILabel!
    @IBOutlet weak var postImagesHoldView: UIView!
    @IBOutlet weak var endorsePostButton: UIButton!
    @IBOutlet weak var locationHoldView: UIView!
    @IBOutlet weak var locationBottomView: UIView!
    @IBOutlet weak var rejectEndorsePostButton: UIButton!
    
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
    var homeFeedDetails = HomeFeedDetailsModel()
    var postViewModule = PostViewModule()
    var delegate:PostDetailsViewControllerDeleaget?
    var postId = 0
    var sourceView: String = ""
    var postCommentActivity: String = ""
    var selectedPostIndex : Int? = nil
    var selectedConnections : [UsersListInfo] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        if postId == 0 {
            setupUI()
        } else {
            if sourceView == "Profile" {
                self.endorsePostButton.isHidden = true
                self.rejectEndorsePostButton.isHidden = true
            } else {
                self.endorsePostButton.isHidden = false
                self.rejectEndorsePostButton.isHidden = false
            }
            postDetailsAPIs(postId: postId)
        }
    }
    
    func setupUI () {
        likeCountButton.contentEdgeInsets = UIEdgeInsets(top: 4, left: 2, bottom: 4, right: 2)
        commentCountButton.contentEdgeInsets = UIEdgeInsets(top: 4, left: 2, bottom: 4, right: 2)

        self.endorsePostButton.setTitle("ENDORSE_POST".localized, for: .normal)
        self.endorsePostButton.layer.cornerRadius = self.endorsePostButton.frame.height / 2
        self.rejectEndorsePostButton.setTitle("REJECT_ENDORSE_POST".localized, for: .normal)
        self.rejectEndorsePostButton.layer.cornerRadius = self.rejectEndorsePostButton.frame.height / 2
        
        self.workTypeHoldView.layer.cornerRadius = self.workTypeHoldView.frame.height / 2
        self.postUserProfileImageView.layer.cornerRadius = self.postUserProfileImageView.frame.height / 2
        self.postMediaCollectionView.delegate = self
        self.postMediaCollectionView.dataSource = self
        self.postMediaCollectionView.register(cellId: .postMediaPlayerCollectionView)
        self.postMediaCollectionView.layer.cornerRadius = 30
        self.postMediaCollectionView.layer.borderColor = UIColor.borderColor?.cgColor
        self.postMediaCollectionView.layer.borderWidth = 1
        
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
        self.connectionTitleLabel.text = "COMEN_CONNECTION_MESSAGE".localized
        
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
        self.likeCountButton.isHidden = self.homeFeedDetails.post?.like_count ?? 0 > 0 ? false : true
        self.likeCountButton.setTitle("\( self.homeFeedDetails.post?.like_count ?? 0)", for: .normal)
        self.likeCountButton.setTitle("\( self.homeFeedDetails.post?.like_count ?? 0)", for: .selected)
     
        self.commentCountButton.isHidden = self.homeFeedDetails.post?.comment_count ?? 0 > 0 ? false : true
        self.commentCountButton.setTitle("\( self.homeFeedDetails.post?.comment_count ?? 0)", for: .normal)
        self.commentCountButton.setTitle("\( self.homeFeedDetails.post?.comment_count ?? 0)", for: .selected)
        self.postTImeLabel.text = timeAgoSince(dateString: homeFeedDetails.post?.created_at ?? "")
        
        var usersNameDisplay = ""
        
        if homeFeedDetails.post?.accepted_users?.isEmpty == false {
            usersNameDisplay = (homeFeedDetails.post?.author?.first_name ?? "") + " 🤝 "
            
            usersNameDisplay.append((homeFeedDetails.post?.accepted_users?.first?.first_name ?? ""))
            
            if (homeFeedDetails.post?.accepted_users?.count ?? 0) > 1 {
                usersNameDisplay.append(" and " + "\((homeFeedDetails.post?.accepted_users?.count ?? 0) - 1) other")
            }
            postUserNameLabel.text = usersNameDisplay
        } else {
            usersNameDisplay = (homeFeedDetails.post?.author?.first_name ?? "")
            postUserNameLabel.text = usersNameDisplay
        }
        
        if let image = homeFeedDetails.post?.author?.profile_picture {
            let placeholder = UIImage(named: "ic_profile")
            self.postUserProfileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
        if let postlocation = homeFeedDetails.post?.location {
            locationLabel.text = homeFeedDetails.post?.location
            locationHoldView.isHidden = false
            locationBottomView.isHidden = false
        } else {
            locationHoldView.isHidden = true
            locationBottomView.isHidden = true
        }
        
        if homeFeedDetails.post?.user_like?.type == 1 {
            // Like
            likeButton.setImage(UIImage(named: "ic_like"), for: .normal)
            likeButton.isSelected = true
        } else {
            // Unlike
            likeButton.setImage(UIImage(named: "ic_heartWhite"), for: .normal)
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
        
        if homeFeedDetails.post?.is_tagged == true && homeFeedDetails.post?.is_owner == false {
            if self.homeFeedDetails.post?.is_endorsement == true {
                self.endorsePostButton.isHidden = true
                self.rejectEndorsePostButton.isHidden = true
            } else {
                self.endorsePostButton.isHidden = false
                self.rejectEndorsePostButton.isHidden = false
            }
        } else {
            self.endorsePostButton.isHidden = true
            self.rejectEndorsePostButton.isHidden = true
        }
//
        connectionSearchTF.delegate = self
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        connectionsClearView.addGestureRecognizer(tap)
        
        DispatchQueue.main.async {
            self.descriptionHeightConts.constant = self.calculateLabelHeight(text: self.postDescripationTextView.text ?? "", font: self.postDescripationTextView.font ?? UIFont(), width: self.postDescripationTextView.frame.size.width)
            self.view.layoutIfNeeded()
            
            if self.postCommentActivity == "YES" {
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .CommentViewController) as? CommentViewController else {
                    return
                }
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                if let postId = self.homeFeedDetails.post?.id {
                    vc.postId = postId
                }
                self.present(vc, animated: false, completion: nil)
            }
        }
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        self.connectionsHoldView.isHidden = true
    }
    
    func calculateLabelHeight(text: String, font: UIFont, width: CGFloat) -> CGFloat {
        let textView = UITextView()
        textView.font = font
        textView.text = text

        let size = textView.sizeThatFits(CGSize(width: width, height: CGFloat.greatestFiniteMagnitude))
        return size.height
    }
    
    // PostDetails APIs
    func postDetailsAPIs(postId:Int){
        postViewModule.getPostDetails(postId: postId) { data, status, mes in
            if data?.status ?? false {
                if let details = data?.data {
                    self.homeFeedDetails.post = details
                    
                    self.setupUI()
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // PostDetails APIs
    func setEndorsement(postId:Int,status:Int){
        showLoder()
        let param = ["post_id":postId,"status":status]
        postViewModule.setEndorsement(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.homeFeedDetails.post?.is_endorsement = true
                self.endorsePostButton.isHidden = true
                self.rejectEndorsePostButton.isHidden = true
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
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
                        let likeCount = (self.homeFeedDetails.post?.like_count ?? 0) + 1
                        self.likeCountButton.setTitle("\(likeCount)", for: .normal)
                        self.likeCountButton.setTitle("\(likeCount)", for: .selected)
                        self.likeCountButton.isHidden = false
                        self.homeFeedDetails.post?.like_count = likeCount
                    } else {
                        // Unlike
                        self.likeButton.setImage(UIImage(named: "ic_heartWhite"), for: .normal)
                        self.likeButton.isSelected = false
                        let likeCount = (self.homeFeedDetails.post?.like_count ?? 0) - 1
                        if likeCount > 0 {
                            self.likeCountButton.setTitle("\(likeCount)", for: .normal)
                            self.likeCountButton.setTitle("\(likeCount)", for: .selected)
                            self.likeCountButton.isHidden = false
                            self.homeFeedDetails.post?.like_count = likeCount
                        } else{
                            self.likeCountButton.setTitle("\(0)", for: .normal)
                            self.likeCountButton.setTitle("\(0)", for: .selected)
                            self.likeCountButton.isHidden = true
                            self.homeFeedDetails.post?.like_count = 0
                        }
                    }
                    self.homeFeedDetails.post?.user_like?.type = type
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
    
    @IBAction func endorsePostButtonAction(_ sender: Any) {
        if postId == 0 {
            setEndorsement(postId: homeFeedDetails.post?.id ?? 0, status: 1)
        } else {
            setEndorsement(postId: postId, status: 1)
        }
        
    }
    
    @IBAction func rejectEndorsePostButtonAction(_ sender: Any) {
        if postId == 0 {
            setEndorsement(postId: homeFeedDetails.post?.id ?? 0, status: 2)
        } else {
            setEndorsement(postId: postId, status: 2)
        }
        
    }
    @IBAction func likeCountButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .LikesViewController) as? LikesViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        
        if postId == 0 {
            vc.postId = homeFeedDetails.post?.id ?? 0
        } else {
            vc.postId = self.postId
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
    
    @IBAction func commentCountButtonAction(_ sender: Any) {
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
        selectedConnections.removeAll()
        self.selectedPostIndex = 1
        self.sendMessageButton.isHidden = true
        self.connectionsHoldView.isHidden = false
        self.getConnectionList(statusValue: 1)
        
//        if let postId = homeFeedDetails.post?.id {
//            let postLink = APIUrl.baseUrl + "/api/post/" + "\(postId)"
//            shareLink(urlString: postLink, from: self)
//        }
    }
    
    @IBAction func shareOptionButtonAction(_ sender: Any) {
        self.connectionsHoldView.isHidden = true

        if let postId = homeFeedDetails.post?.id {
            let postLink = APIUrl.baseUrl + "/api/post/" + "\(postId)"
            shareLink(urlString: postLink, from: self)
        }
       
    }
    
    @IBAction func sendMessageButtonAction(_ sender: Any) {

        if let postId = self.homeFeedDetails.post?.id {
            
            var sharedLinkString : String = ""
            sharedLinkString = APIUrl.baseUrl + "/api/post/\(postId)"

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

extension PostDetailsViewController: UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == self.collectionView {
            return connectionViewModule.friendListDetails.data?.count ?? 0
        } else {
            return homeFeedDetails.post?.galleries?.count ?? 0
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
            let cell = postMediaCollectionView.dequeue(cellId: .postMediaPlayerCollectionView, indexPath: indexPath) as! PostMediaPlayerCollectionView
            if let postMedia = homeFeedDetails.post?.galleries {
                cell.player.pause()
                cell.setupUI(postMedias: postMedia,indexPath: indexPath)
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if collectionView == self.collectionView {
            if (UIDevice.current.userInterfaceIdiom == .pad) {
                return CGSize(width: (UIScreen.main.bounds.size.width - 72)/4 , height: (UIScreen.main.bounds.size.width - 72)/4 + 50)
            } else {
                return CGSize(width: (UIScreen.main.bounds.size.width - 72)/4 , height: (UIScreen.main.bounds.size.width - 72)/4 + 50)
            }
        } else {
            return CGSize(width: postMediaCollectionView.frame.width, height: postMediaCollectionView.frame.height)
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
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageWidth = postMediaCollectionView.frame.size.width
        let currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
        
        // Update the page control
        pageController.currentPage = currentPage
    }
}

extension PostDetailsViewController: UITextFieldDelegate {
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

//
//  AddPostViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit
import iOSDropDown
import PhotosUI
import AVFoundation
import GooglePlaces


class AddPostViewController: UIViewController {
    
    @IBOutlet weak var tagCollectionTopConst: NSLayoutConstraint!
    @IBOutlet weak var tagUserHoldViewHeightConst: NSLayoutConstraint!
    @IBOutlet weak var imageOrvideoErrorLabel: UILabel!
    @IBOutlet weak var addPostButton: UIButton!
    @IBOutlet weak var tagAgencyErrorLabel: UILabel!
    @IBOutlet weak var skillErrorLabel: UILabel!
    @IBOutlet weak var locationErrorLabel: UILabel!
    @IBOutlet weak var postDescriptionErrorLabel: UILabel!
    @IBOutlet weak var postTitleErrorLabel: UILabel!
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var postMediaCollectionView: UICollectionView!
    @IBOutlet weak var tagCollectionHoldView: UIView!
    @IBOutlet weak var collectionViewHeightConst: NSLayoutConstraint!
    @IBOutlet weak var tagUserDisplayCollectionView: UICollectionView!
    
    @IBOutlet weak var tagAddButton: UIButton!
    @IBOutlet weak var addPhotoButton: UIButton!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var postTitleHoldView: UIView!
    @IBOutlet weak var postTitleTF: UITextField!
    @IBOutlet weak var postTitleLabel: UILabel!
    
    //    @IBOutlet weak var tagAgencyTF: UITextField!
    @IBOutlet weak var tagAgencyHoldView: UIView!
    @IBOutlet weak var tagAgencyLabel: UILabel!
    
    @IBOutlet weak var skillTF: DropDown!
    @IBOutlet weak var skillHoldView: UIView!
    @IBOutlet weak var skillLabel: UILabel!
    
    @IBOutlet weak var locationTF: UITextField!
    @IBOutlet weak var locationHoldView: UIView!
    @IBOutlet weak var locationLabel: UILabel!
    
    @IBOutlet weak var postDescriptionTF: UITextView!
    @IBOutlet weak var postDescriptionHoldView: UIView!
    @IBOutlet weak var postDescriptionLabel: UILabel!
    @IBOutlet weak var addPhotoHoldView: UIView!
    
    @IBOutlet weak var otherSkillView: UIView!
    @IBOutlet weak var otherSkillHoldView: UIView!
    @IBOutlet weak var otherSkillTF: UITextField!
    @IBOutlet weak var otherSkillErrorLabel: UILabel!
    @IBOutlet weak var otherSkillViewHeightConst: NSLayoutConstraint!
    @IBOutlet weak var otherSkillViewTopConst: NSLayoutConstraint!

    var postViewModule = PostViewModule()
    var userViewModule = LoginViewModule()
    var imagesData = [Data]()
    var displayImages = [UIImage]()
    var userPickedMedia: [UserPickedMedia] = []
    var videoData = [Data]()
    var skillId = 0
    var selectedUser = [UsersListInfo]()
    var isEditPost = false
    var mediaType = MediaPickerHelper()
    var isEditScreenToMove = false
    var selectedSkillText = ""
    var userSkillCategory: [Int] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        DispatchQueue.main.async {
            self.setupUI()
        }
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "RefreshAddPostScreen"), object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(RefreshAddPostScreen(notification:)),
                                               name: NSNotification.Name(rawValue: "RefreshAddPostScreen"),
                                               object: nil)
    }
    
    func setupUI () {
        self.selectedSkillText = ""
        self.otherSkillTF.text = ""
        self.otherSkillView.isHidden = true
        self.otherSkillViewTopConst.constant = 13
        self.otherSkillViewHeightConst.constant = 0
        addPhotoHoldView.layer.cornerRadius = 30
        
        saveButton.setTitle("COMEN_SAVE".localized, for: .normal)
        saveButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        saveButton.layer.cornerRadius = saveButton.frame.size.height / 2
        
        addPostButton.setTitle("COMEN_ADD_POST".localized, for: .normal)
        addPostButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_18)
        addPostButton.layer.cornerRadius = addPostButton.frame.size.height / 2
        
        postTitleLabel.text = "POST_TITLE".localized
        postTitleTF.placeholder = "POST_TITLE_PLACEHOLDER".localized
        postTitleTF.delegate = self
        postTitleTF.font = UIFont().Bold(for: FontSize.size_16)
        postTitleLabel.font = UIFont().regular(for: FontSize.size_16)
        postTitleHoldView.layer.cornerRadius = postTitleHoldView.frame.size.height / 2
        
        tagAgencyLabel.text = "TAG_ENDORESMENT".localized
        tagAddButton.setTitle("TAG_ENDORESMENT_PLACEHOLDER".localized, for: .normal)
        tagAddButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_16)
        tagAddButton.setTitleColor(UIColor.appGray.withAlphaComponent(0.7), for: .normal)
        tagAgencyLabel.font = UIFont().regular(for: FontSize.size_16)
        tagAgencyHoldView.layer.cornerRadius = tagAgencyHoldView.frame.size.height / 2
        
        skillLabel.text = "SKILL".localized
        skillTF.placeholder = "SKILL_PLACEHOLDER".localized
        skillTF.delegate = self
        skillTF.font = UIFont().Bold(for: FontSize.size_16)
        skillLabel.font = UIFont().regular(for: FontSize.size_16)
        skillHoldView.layer.cornerRadius = skillHoldView.frame.size.height / 2
        
        locationLabel.text = "LOCATION".localized
        locationTF.placeholder = "LOCATION_PLACEHOLDER".localized
        locationTF.delegate = self
        locationTF.font = UIFont().Bold(for: FontSize.size_16)
        locationLabel.font = UIFont().regular(for: FontSize.size_16)
        locationHoldView.layer.cornerRadius = locationHoldView.frame.size.height / 2
        
        otherSkillTF.placeholder = "COMAN_ENTER_OTHER_SKILL".localized
        otherSkillTF.delegate = self
        otherSkillTF.font = UIFont().Bold(for: FontSize.size_16)
        otherSkillHoldView.layer.cornerRadius = locationHoldView.frame.size.height / 2
        
        postDescriptionLabel.text = "POST_DESCRIPTION".localized
        postDescriptionLabel.font = UIFont().regular(for: FontSize.size_16)
        postDescriptionHoldView.layer.cornerRadius = 20
        
        addPhotoButton.layer.cornerRadius = 20
        addPhotoButton.borderWidth = 1
        addPhotoButton.layer.borderColor = UIColor.borderColor?.cgColor
        
        deleteButton.layer.cornerRadius = 20
        deleteButton.borderWidth = 1
        deleteButton.layer.borderColor = UIColor.borderColor?.cgColor
        
        
        fatchSetting()
        
        // Create the collection view layout
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        
        // Initialize collection view
        tagUserDisplayCollectionView.collectionViewLayout = layout
        tagUserDisplayCollectionView.delegate = self
        tagUserDisplayCollectionView.dataSource = self
        tagUserDisplayCollectionView.register(cellId: .SkillCategoryCollectionView)
        
        tagCollectionHoldView.layer.cornerRadius = 20
        
        self.postMediaCollectionView.delegate = self
        self.postMediaCollectionView.dataSource = self
        self.postMediaCollectionView.register(cellId: .postMediaPlayerCollectionView)
        self.postMediaCollectionView.register(cellId: .GridPhotoCollectionViewCell)
        self.postMediaCollectionView.register(cellId: .GridVideoCollectionViewCell)
        self.postMediaCollectionView.layer.cornerRadius = 30
        self.postMediaCollectionView.layer.borderColor = UIColor.borderColor?.cgColor
        self.postMediaCollectionView.layer.borderWidth = 1
        
        pageController.currentPage = 0              // Start at the first page
        pageController.hidesForSinglePage = true
        pageController.numberOfPages = 0
        self.isEditPost = false
        userPickedMedia.removeAll()
        
        mediaType.delegate = self
        
        postDescriptionTF.delegate = self
        postDescriptionTF.text = "POST_DESCRTIPTION_PLACEHOLDER".localized
        postDescriptionTF.font = UIFont().Bold(for: FontSize.size_16)
        postDescriptionTF.textColor = UIColor.grayText.withAlphaComponent(0.7)
        
        self.postTitleErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.postDescriptionErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.locationErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.skillErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.tagAgencyErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.imageOrvideoErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.otherSkillErrorLabel.font = UIFont().regular(for: FontSize.size_12)
//        @objc func openSearch() {
//            let autocompleteController = GMSAutocompleteViewController()
//            autocompleteController.delegate = self
//            present(autocompleteController, animated: true, completion: nil)
//        }
    }
    
    @objc func RefreshAddPostScreen(notification: NSNotification) {
        freshPostDetailsSetup()
    }
    
    func freshPostDetailsSetup() {
        skillTF.selectedIndex = nil
        fatchSetting()
        self.selectedSkillText = ""
        self.otherSkillTF.text = ""
        self.otherSkillView.isHidden = true
        self.otherSkillViewTopConst.constant = 13
        self.otherSkillViewHeightConst.constant = 0
        self.postTitleTF.text = ""
        self.postDescriptionTF.text = "POST_DESCRTIPTION_PLACEHOLDER".localized
        postDescriptionTF.textColor = UIColor.grayText.withAlphaComponent(0.7)
        self.postTitleErrorLabel.text = ""
        self.postDescriptionErrorLabel.text = ""
        self.locationErrorLabel.text = ""
        self.skillErrorLabel.text = ""
        self.tagAgencyErrorLabel.text = ""
        self.imagesData.removeAll()
        self.videoData.removeAll()
        self.locationTF.text = ""
        self.skillTF.text = ""
        self.backButton.isHidden = true
        self.selectedUser.removeAll()
        self.collectionViewHeightConst.constant = 0
        self.tagCollectionHoldView.isHidden = true
        self.tagUserDisplayCollectionView.isHidden = true
        self.tagUserHoldViewHeightConst.constant = 44
        self.tagAgencyHoldView.isHidden = false
        self.isEditPost = false
        pageController.currentPage = 0              // Start at the first page
        pageController.hidesForSinglePage = true
        pageController.numberOfPages = 0
        userPickedMedia.removeAll()
        self.tagUserDisplayCollectionView.reloadData()
        self.postMediaCollectionView.reloadData()
        self.imageOrvideoErrorLabel.text = ""
        saveButton.setTitle("COMEN_SAVE".localized, for: .normal)
        addPostButton.setTitle("COMEN_ADD_POST".localized, for: .normal)
        self.deleteButton.isHidden = true
        self.skillId = 0
    }
    
    func setupEditPostDetails(homeFeed:HomeFeedDetailsModel) {
        if let postId = homeFeed.post?.id {
            self.saveButton.setTitle("COMEN_EDIT".localized, for: .normal)
            self.addPostButton.setTitle("COMEN_EDIT".localized, for: .normal)
            getPostDetails(postId: postId)
        }
    }
    
    func editScreenToMove(){
        isEditScreenToMove = true
        backButton.isHidden = false
    }
    
    // Fatch Setting API
    func fatchSetting(){
        //        showLoder()
        userLoginModule.fatchSetting { data, status, mes in
            //            hideLoader()
            if data?.status ?? false {
                
                let skillsValue = data?.data?.skills?.map { $0.name }
                let skillsIds = data?.data?.skills?.map { $0.id }
                if let userSkillsIds = data?.data?.skills?.compactMap({ $0.id }) {
                    self.userSkillCategory = userSkillsIds
                }
                self.skillTF.placeholder = "COMEN_ENTER_SKILL".localized
                if let value = skillsValue {
                    self.skillTF.optionArray = value.compactMap { $0 } // The options to display
                }
                self.skillTF.rowBackgroundColor = .white
                self.skillTF.selectedRowColor = .lightGray
                self.skillTF.arrowSize = 12 // Optional: Change the size of the arrow
                self.skillTF.rowHeight = 40
                self.skillTF.delegate = self
                // Handle selection
                self.skillTF.didSelect { selectedText, index, id in
                    if let skillId = skillsIds?[index] {
                        self.skillId = skillId
                        self.skillErrorLabel.text = ""
                        print("Experience ID: \(skillId)")
                        self.selectedSkillText = selectedText
                        if selectedText == "Others" || selectedText == "others" {
                            self.otherSkillView.isHidden = false
                            self.otherSkillViewTopConst.constant = 15
                            self.otherSkillViewHeightConst.constant = 60
                        } else {
                            self.otherSkillView.isHidden = true
                            self.otherSkillViewTopConst.constant = 13
                            self.otherSkillViewHeightConst.constant = 0
                        }
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Add New Post
    func addNewPost(imageData:[Data],title:String,content:String,location:String,skill_id:Int,status:Int,users:String,otherSkill:String,videoData:[Data]){
        showLoder()
        var param = [String : Any]()
        
        if skill_id != 0 && users.isEmpty == false {
            param  = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":users]
        } else if skill_id == 0  && users.isEmpty == false{
            param  = ["title":title,"content":content,"location":location,"status":status,"users":users]
        } else if skill_id != 0  && users.isEmpty == true{
            param  = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":""]
        } else {
            param = ["title":title,"content":content,"location":location,"status":status,"users":""]
        }
        
        if otherSkill != "" {
            param["other_skill"] = otherSkill
        }
        
        postViewModule.addNewPost(params: param, imageData: imageData, videoData: videoData) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.addPostButton.isUserInteractionEnabled = true
                self.freshPostDetailsSetup()
//                self.showAlert(title: "COMEN_SUCCESS".localized, message: "COMEN_POST_ADDED_SUCCESS".localized) {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "COMEN_POST_ADDED_SUCCESS".localized) {
                    if self.isEditScreenToMove == false {
                        moveToHome?()
                    } else {
                        moveToProfile?()
                    }
                }
            }else {
                self.addPostButton.isUserInteractionEnabled = true
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Update Post
    func updatePost(imageData:[Data],title:String,content:String,location:String,skill_id:Int,status:Int,users:String,otherSkill:String,videoData:[Data],postId:Int){
        showLoder()
        var param = [String : Any]()
        if skill_id != 0 && users.isEmpty == false {
            param  = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":users]
        } else if skill_id == 0  && users.isEmpty == false{
            param  = ["title":title,"content":content,"location":location,"status":status,"users":users]
        } else if skill_id != 0  && users.isEmpty == true{
            param  = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":""]
        } else {
            param = ["title":title,"content":content,"location":location,"status":status,"users":""]
        }
        if otherSkill != "" {
            param["other_skill"] = otherSkill
        }
        postViewModule.updatePost(params: param, imageData: imageData, videoData: videoData, postId: postId) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.addPostButton.isUserInteractionEnabled = true
                if let homeFeed = data?.data {
                    self.setPostDetails(homeFeed: homeFeed)
                }
//                self.showAlert(title: "COMEN_SUCCESS".localized, message: "COMEN_POST_UPDATE_SUCCESS".localized ) {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "COMEN_POST_UPDATE_SUCCESS".localized ) {
                    if self.isEditScreenToMove == false {
                        moveToHome?()
                    } else {
                        moveToProfile?()
                    }
                }
            }else {
                self.addPostButton.isUserInteractionEnabled = true
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Remove Media
    func removeMediaInPost(mediaId: Int,postId:Int){
        showLoder()
        let param = ["post_id":postId,"gallery_id":mediaId] as [String : Any]
        postViewModule.removePostInMedia(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.postViewModule.postDetail.data?.galleries?.remove(at: self.pageController.currentPage)
                self.postMediaCollectionView.reloadData()
                self.imageOrvideoErrorLabel.text = ""
                self.pageController.numberOfPages = self.postViewModule.postDetail.data?.galleries?.count ?? 0
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Update Post
    func getPostDetails(postId:Int){
        showLoder()
        postViewModule.getPostDetails(postId: postId) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if let homeFeed = data?.data {
                    self.setPostDetails(homeFeed: homeFeed)
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func setPostDetails(homeFeed : HomeFeedPostDetails) {
        self.postTitleTF.text = homeFeed.title
        self.postDescriptionTF.text = homeFeed.content
        self.locationTF.text = homeFeed.location
        self.skillTF.text = homeFeed.skill_id?.name
        self.skillId = homeFeed.skill_id?.id ?? 0
        if let index = self.userSkillCategory.firstIndex(of: self.skillId ) {
            self.skillTF.selectedIndex = index
        } else {
            print("Value not found")
            self.skillTF.selectedIndex = nil
        }
        self.isEditPost = true
        self.postMediaCollectionView.reloadData()
        self.imageOrvideoErrorLabel.text = ""
        self.pageController.currentPage = 0              // Start at the first page
        self.pageController.hidesForSinglePage = true
        self.pageController.numberOfPages = homeFeed.galleries?.count ?? 0
        self.backButton.isHidden = false
        if let userList = homeFeed.users, homeFeed.users?.isEmpty == false{
            var dummyUser = UsersListInfo()
            dummyUser.first_name = "COMAN_ADD_MORE".localized
            selectedUser = userList
            selectedUser.append(dummyUser)
            tagUserDisplayCollectionView.reloadData()
            self.tagUserDisplayCollectionView.reloadData()
            self.collectionViewHeightConst.constant = 100
            self.tagUserDisplayCollectionView.isHidden = false
            self.tagCollectionHoldView.isHidden = false
            tagUserHoldViewHeightConst.constant = 0
            tagCollectionTopConst.constant = 0
            tagAgencyHoldView.isHidden = true
        } else {
            self.collectionViewHeightConst.constant = 0
            self.tagUserDisplayCollectionView.isHidden = true
            self.tagCollectionHoldView.isHidden = true
            tagUserHoldViewHeightConst.constant = 44
            tagAgencyHoldView.isHidden = false
        }
        
        if let _ = homeFeed.galleries {
            self.deleteButton.isHidden = false
        }
    }
    
    func presentTwoStepActionSheet(from viewController: UIViewController) {
        let style: UIAlertController.Style = UIDevice.current.userInterfaceIdiom == .pad ? .alert : .actionSheet
        let alertController = UIAlertController(title: nil, message: "Please select attachment type", preferredStyle: style)

        var isVideoAttachementRequired: Bool = true
        
        if self.isEditPost == false {
            var medias = [UserPickedMedia]()
            for media in userPickedMedia {
                if media.type == 2 {
                    medias.append(media)
                    if medias.isEmpty == false {
                        isVideoAttachementRequired = false
                    } else {
                        isVideoAttachementRequired = true
                    }
                }
            }
           
        } else {
            if let galleries = self.postViewModule.postDetail.data?.galleries {
                var medias = [UserMediaInfo]()
                for media in galleries {
                    if media.type == 2 {
                        medias.append(media)
                        if medias.isEmpty == false {
                            isVideoAttachementRequired = false
                        } else {
                            isVideoAttachementRequired = true
                        }
                    }
                }
                
//                let videos = galleries.map({ $0.type == 2 })
//                if videos.isEmpty == false {
//                    isVideoAttachementRequired = false
//                } else {
//                    isVideoAttachementRequired = true
//                }
            }
        }
        let cancelAction = UIAlertAction(title: "COMAN_CANCEL".localized, style: .cancel, handler: { (alert: UIAlertAction!) -> Void in
            // cancelAction
        })
        
        let photoAction = UIAlertAction(title: "Take Photo", style: .default, handler: { (alert: UIAlertAction!) -> Void in
            self.mediaType.viewController = viewController
            if isVideoAttachementRequired == true {
                self.mediaType.openCameraWithVideos()
            } else {
                self.mediaType.openCamera()
            }
        })
        
        let videoLibraryAction = UIAlertAction(title: "Choose Video", style: .default, handler: { (alert: UIAlertAction!) -> Void in
            if #available(iOS 14.0, *) {
                if isVideoAttachementRequired == true {
                    var configuration = PHPickerConfiguration()
                    configuration.selectionLimit = 1 // 0 means no limit on selection (infinite)
                    configuration.filter = .any(of: [.videos]) // Allow both photos and videos
                    
                    let picker = PHPickerViewController(configuration: configuration)
                    picker.delegate = self
                    self.present(picker, animated: true, completion: nil)
                } else {
                    self.showAlert(title: "COMEN_ALERT".localized, message: "COMEN_ADD_VIDEO_VALIDATION".localized)
                }
            } else {
                //            MediaPickerHelper.shared.presentCamera(on: self,isBothSelecred: true)
            }
        })
        
        let photoLibraryAction = UIAlertAction(title: "Choose Photos", style: .default, handler: { (alert: UIAlertAction!) -> Void in
            if #available(iOS 14.0, *) {
                var configuration = PHPickerConfiguration()
                configuration.selectionLimit = 0 // 0 means no limit on selection (infinite)
                configuration.filter = .any(of: [.images]) // Allow both photos and videos
                
                let picker = PHPickerViewController(configuration: configuration)
                picker.delegate = self
                self.present(picker, animated: true, completion: nil)
            } else {
                //            MediaPickerHelper.shared.presentCamera(on: self,isBothSelecred: true)
            }
        })
        

        
        alertController.addAction(cancelAction)
        alertController.addAction(photoAction)
        alertController.addAction(videoLibraryAction)
        alertController.addAction(photoLibraryAction)
        if let popoverController = alertController.popoverPresentationController {
            popoverController.sourceView = addPhotoButton
        }
        self.present(alertController, animated: true, completion: nil)
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        if isEditScreenToMove == false {
            moveToHome?()
        } else {
            moveToProfile?()
        }
    }
    
    @IBAction func tagUserButtonAction(_ sender: Any) {
        self.tagAgencyErrorLabel.text = ""
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TagUserViewController) as? TagUserViewController else {
            return
        }
        vc.delegate = self
        if self.selectedUser.isEmpty == false {
            self.selectedUser.removeLast()
        }
        vc.selectedUser = self.selectedUser
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func deleteButtonAction(_ sender: Any) {
        if isEditPost == false {
            if userPickedMedia.isEmpty == false {
                userPickedMedia.remove(at: self.pageController.currentPage)
                postMediaCollectionView.reloadData()
                self.imageOrvideoErrorLabel.text = ""
                self.pageController.numberOfPages = userPickedMedia.count
                if userPickedMedia.isEmpty == true {
                    deleteButton.isHidden = true
                } else {
                    deleteButton.isHidden = false
                }
            } else {
                postMediaCollectionView.reloadData()
                self.imageOrvideoErrorLabel.text = ""
                self.pageController.numberOfPages = userPickedMedia.count
            }
        } else {
            if postViewModule.postDetail.data?.galleries?.isEmpty == false {
                if postViewModule.postDetail.data?.galleries?[pageController.currentPage].pickedImage == true {
                    if postViewModule.postDetail.data?.galleries?.count == 1 {
                        showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHOTO_VIDEO_ERROR_MESSAGE".localized)
                    }  else {
                        self.postViewModule.postDetail.data?.galleries?.remove(at: self.pageController.currentPage)
                        self.postMediaCollectionView.reloadData()
                        self.imageOrvideoErrorLabel.text = ""
                        self.pageController.numberOfPages = self.postViewModule.postDetail.data?.galleries?.count ?? 0
                    }
                } else {
                    if postViewModule.postDetail.data?.galleries?.count == 1 {
                        showAlert(title: "COMEN_ALERT".localized, message: "COMEN_PHOTO_VIDEO_ERROR_MESSAGE".localized)
                    } else {
                        if let id = postViewModule.postDetail.data?.galleries?[pageController.currentPage].id {
                            removeMediaInPost(mediaId: id,postId: postViewModule.postDetail.data?.id ?? 0)
                        }
                    }
                }
            }
        }
    }
    
    @IBAction func addPhotoButtonAction(_ sender: Any) {
        presentTwoStepActionSheet(from: self)
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        if postTitleTF.text?.isEmpty == true {
            postTitleErrorLabel.text = "POST_TITLE_VALIDATION".localized
        } else {
            postTitleErrorLabel.text = ""
        }
        
        if postDescriptionTF.text?.isEmpty == true || postDescriptionTF.text == "POST_DESCRTIPTION_PLACEHOLDER".localized{
            postDescriptionErrorLabel.text = "POST_DESCRIOTION_VALIDATION".localized
        } else {
            postDescriptionErrorLabel.text = ""
        }
        
//        if locationTF.text?.isEmpty == true {
//            locationErrorLabel.text = "POST_LOCATION_VALIDATION".localized
//        } else {
//            locationErrorLabel.text = ""
//        }
        
//        if skillId == 0 {
//            skillErrorLabel.text = "POST_SKILL_VALIDATION".localized
//        } else {
//            skillErrorLabel.text = ""
//        }
        
        if skillId == 0 {
//            skillErrorLabel.text = "POST_SKILL_VALIDATION".localized
        } else {
            skillErrorLabel.text = ""
            if selectedSkillText == "Others" || selectedSkillText == "others" {
                if otherSkillTF.text?.isEmpty == true {
                    self.otherSkillErrorLabel.text = "COMEN_OTHERSKILL_EMPTY" .localized
                } else {
                    self.otherSkillErrorLabel.text = ""
                }
            }
        }
        
//        if selectedUser.isEmpty {
//            tagAgencyErrorLabel.text = "POST_AGENCY_VALIDATION".localized
//        } else {
//            tagAgencyErrorLabel.text = ""
//        }
        
        if isEditPost == false {
            for userMedia in userPickedMedia {
                if userMedia.type == 1 {
                    if let compressedData = userMedia.photo?.jpegData(compressionQuality: 0.5) {
                        self.imagesData.append(compressedData)
                    }
                } else {
                    do {
                        if let media = userMedia.media {
                            let videoData = try Data(contentsOf: userMedia.media ?? media)
                            self.videoData.append(videoData)
                        }
                    } catch {
                        print("Error loading video data: \(error.localizedDescription)")
                    }
                }
            }
        } else {
            if let galleries = postViewModule.postDetail.data?.galleries {
                for userMedia in galleries {
                    if userMedia.pickedImage == true {
                        if userMedia.type == 1 {
                            if let compressedData = UIImage(data: userMedia.photoData ?? Data())?.jpegData(compressionQuality: 0.5) {
                                self.imagesData.append(compressedData)
                            }
                        } else {
                            do {
                                if let media = userMedia.media {
                                    let videoData = try Data(contentsOf: userMedia.media ?? media)
                                    self.videoData.append(videoData)
                                }
                            } catch {
                                print("Error loading video data: \(error.localizedDescription)")
                            }
                        }
                    }
                }
            }
        }
        
        if isEditPost == false {
            if self.imagesData.isEmpty && self.videoData.isEmpty {
                self.imageOrvideoErrorLabel.text = "COMEN_PHOTO_VIDEO_ERROR_MESSAGE".localized
            } else {
                self.imageOrvideoErrorLabel.text = ""
            }
        }
        
//        if postTitleErrorLabel.text?.isEmpty == false || postDescriptionErrorLabel.text?.isEmpty == false || locationErrorLabel.text?.isEmpty == false || skillErrorLabel.text?.isEmpty == false || tagAgencyErrorLabel.text?.isEmpty == false || imageOrvideoErrorLabel.text?.isEmpty == false {
//            return
//        }
        
        if postTitleErrorLabel.text?.isEmpty == false || postDescriptionErrorLabel.text?.isEmpty == false || locationErrorLabel.text?.isEmpty == false || imageOrvideoErrorLabel.text?.isEmpty == false || otherSkillErrorLabel.text?.isEmpty == false {
            return
        }
        
        var tagsUserString = ""
        if selectedUser.isEmpty == false {
            let tagUserId = selectedUser.map { $0.id }
            tagsUserString  = tagUserId.compactMap { $0 }.map { String($0) }.joined(separator: ",")
        }
        addPostButton.isUserInteractionEnabled = false
        
        if !isEditPost {
            addNewPost(imageData: self.imagesData, title: self.postTitleTF.text ?? "", content: postDescriptionTF.text ?? "", location: locationTF.text ?? "", skill_id: skillId, status: 1, users: tagsUserString, otherSkill: otherSkillTF.text ?? "", videoData: self.videoData)
        } else {
            updatePost(imageData: self.imagesData, title: self.postTitleTF.text ?? "", content: postDescriptionTF.text ?? "", location: locationTF.text ?? "", skill_id: skillId, status: 1, users: tagsUserString, otherSkill: otherSkillTF.text ?? "", videoData: self.videoData, postId: postViewModule.postDetail.data?.id ?? 0)
        }
    }
}

extension AddPostViewController: TagUserViewControllerDelegate {
    func didSelectUser(_ user: [UsersListInfo]) {
        if !user.isEmpty {
            var dummyUser = UsersListInfo()
            dummyUser.first_name = "COMAN_ADD_MORE".localized
            selectedUser = user
            selectedUser.append(dummyUser)
            tagUserDisplayCollectionView.reloadData()
            self.collectionViewHeightConst.constant = 100
            tagUserDisplayCollectionView.isHidden = false
            tagCollectionHoldView.isHidden = false
            tagUserHoldViewHeightConst.constant = 0
            tagCollectionTopConst.constant = 0
            tagAgencyHoldView.isHidden = true
        } else {
            collectionViewHeightConst.constant = 0
            tagUserDisplayCollectionView.isHidden = true
            tagCollectionHoldView.isHidden = true
            tagUserHoldViewHeightConst.constant = 44
            tagAgencyHoldView.isHidden = false
        }
    }
}

extension AddPostViewController: UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if postMediaCollectionView == collectionView {
            if isEditPost {
                return postViewModule.postDetail.data?.galleries?.count ?? 0
            } else {
                return userPickedMedia.count
            }
        } else {
            return selectedUser.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if postMediaCollectionView == collectionView {
            let cell = postMediaCollectionView.dequeue(cellId: .postMediaPlayerCollectionView, indexPath: indexPath) as! PostMediaPlayerCollectionView
            if isEditPost {
                if let postMedia = postViewModule.postDetail.data?.galleries {
                    cell.player.pause()
                    cell.setupUI(postMedias: postMedia,indexPath: indexPath)
                }
                return cell
            } else {
                cell.player.pause()
                cell.setupUI(indexPath: indexPath,isPickMedia: true,pickedMedia: userPickedMedia[indexPath.item])
                return cell
            }
        } else {
            let cell = collectionView.dequeue(cellId: .SkillCategoryCollectionView, indexPath: indexPath) as! SkillCategoryCollectionView
            
            if indexPath.item == selectedUser.count - 1 {
                cell.categoryLabel.text = "COMAN_ADD_MORE".localized
                cell.checkmarkImageView.image = UIImage(named: "ic_user_tag_added")
            } else {
                cell.categoryLabel.text = selectedUser[indexPath.item].first_name
                cell.checkmarkImageView.image = UIImage(named: "ic_remove_tag")
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if postMediaCollectionView == collectionView {
            return CGSize(width: postMediaCollectionView.frame.width, height: postMediaCollectionView.frame.height)
        } else {
            // Calculate dynamic size based on text content
            let name = selectedUser[indexPath.item].first_name
            let width = (name?.size(withAttributes: [NSAttributedString.Key.font : UIFont().regular(for: FontSize.size_16)]).width ?? 0) + 60 // Add padding to the cell
            return CGSize(width: width, height: 40)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if tagUserDisplayCollectionView == collectionView {
            if indexPath.row == selectedUser.count - 1 {
                self.tagAgencyErrorLabel.text = ""
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TagUserViewController) as? TagUserViewController else {
                    return
                }
                vc.delegate = self
                if self.selectedUser.isEmpty == false {
                    self.selectedUser.removeLast()
                }
                vc.selectedUser = self.selectedUser
                self.navigationController?.pushViewController(vc, animated: true)
            } else {
                if selectedUser.isEmpty == false {
                    selectedUser.remove(at: indexPath.row)
                    self.tagUserDisplayCollectionView.reloadData()
                    if selectedUser.count == 1 {
                        selectedUser.removeAll()
                        collectionViewHeightConst.constant = 0
                        tagUserDisplayCollectionView.isHidden = true
                        tagCollectionHoldView.isHidden = true
                        tagUserHoldViewHeightConst.constant = 44
                        tagAgencyHoldView.isHidden = false
                    }
                }
            }
        }
    }
    
    // Set the minimum spacing between cells
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        if postMediaCollectionView != collectionView {
            return 10 // Space between items in the same row
        } else {
            return 0
        }
    }
    
    // Set the minimum line spacing (vertical) between rows
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        if postMediaCollectionView != collectionView {
            return 10 // Space between rows
        } else {
            return 0
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageWidth = postMediaCollectionView.frame.size.width
        let currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
        
        // Update the page control
        pageController.currentPage = currentPage
    }
}

extension AddPostViewController: PHPickerViewControllerDelegate {
    @available(iOS 14.0, *)
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        // Dismiss the picker when done
        picker.dismiss(animated: true, completion: nil)
        showLoder()
        // Process the selected items
        for result in results {
            // If the selected item is an image or video
            result.itemProvider.loadFileRepresentation(forTypeIdentifier: "public.image") { url, error in
                if let url = url {
                    do {
                        if self.isEditPost == false { //  New Post Added
                            var media = UserPickedMedia()
                            let imageData = try Data(contentsOf: url)
                            if let image = UIImage(data: imageData) {
                                media.photo = image
                            }
                            media.type = 1
                            self.userPickedMedia.append(media)
                            DispatchQueue.main.async {
                                hideLoader()
                                self.postMediaCollectionView.reloadData()
                                self.imageOrvideoErrorLabel.text = ""
                                self.pageController.numberOfPages = self.userPickedMedia.count
                                self.deleteButton.isHidden = false
                            }
                        } else {
                            var media = UserMediaInfo()
                            let imageData = try Data(contentsOf: url)
                            media.photoData = imageData
                            media.type = 1
                            media.pickedImage = true
                            self.postViewModule.postDetail.data?.galleries?.append(media)
                            DispatchQueue.main.async {
                                hideLoader()
                                self.postMediaCollectionView.reloadData()
                                self.imageOrvideoErrorLabel.text = ""
                                self.pageController.numberOfPages = self.postViewModule.postDetail.data?.galleries?.count ?? 0
                                self.deleteButton.isHidden = false
                            }
                        }
                    } catch {
                        print("Error loading image from URL: \(error)")
                    }
                }
            }
            
            result.itemProvider.loadFileRepresentation(forTypeIdentifier: "public.movie") { url, error in
                if let url = url {
                    print("Picked video URL: \(url)")
                    do {
                        // Load the image from the URL
                        print("Picked video URL: \(url)")
                        let outputMp4URL = self.getDocumentsDirectory().appendingPathComponent("\(UUID().uuidString) output.mp4")
                        self.convertMovToMp4(inputURL: url, outputURL: outputMp4URL) { success, error in
                            do {
                                if success {
                                    if self.isEditPost == false { // Add Post
                                        var media = UserPickedMedia()
                                        media.media = outputMp4URL
                                        media.type = 2
                                        print("Rutvik URL: \(outputMp4URL)")
                                        self.userPickedMedia.append(media)
                                        DispatchQueue.main.async {
                                            hideLoader()
                                            self.postMediaCollectionView.reloadData()
                                            self.imageOrvideoErrorLabel.text = ""
                                            self.pageController.numberOfPages = self.userPickedMedia.count
                                            self.deleteButton.isHidden = false
                                        }
                                    } else {
                                        var media = UserMediaInfo()
                                        media.media = outputMp4URL
                                        media.type = 2
                                        media.pickedImage = true
                                        print("Rutvik URL: \(outputMp4URL)")
                                        self.postViewModule.postDetail.data?.galleries?.append(media)
                                        DispatchQueue.main.async {
                                            hideLoader()
                                            self.postMediaCollectionView.reloadData()
                                            self.imageOrvideoErrorLabel.text = ""
                                            self.pageController.numberOfPages = self.postViewModule.postDetail.data?.galleries?.count ?? 0
                                            self.deleteButton.isHidden = false
                                        }
                                    }
                                } else if let error = error {
                                    hideLoader()
                                    print("Error converting video: \(error.localizedDescription)")
                                }
                            } catch {
                                hideLoader()
                                print("Error loading video data: \(error.localizedDescription)")
                            }
                        }
                    } catch {
                        hideLoader()
                        print("Error loading image from URL: \(error)")
                    }
                }
            }
        }
    }
    
    func convertMovToMp4(inputURL: URL, outputURL: URL, completion: @escaping (Bool, Error?) -> Void) {
        let fileSize = getFileSize(for: inputURL)
        
        // Check if the file size is greater than 25 MB (10 * 1024 * 1024 bytes)
        if fileSize > 25 * 1024 * 1024 {
            DispatchQueue.main.async {
                hideLoader()
                self.showAlert(title: "COMEN_ALERT".localized , message: "VIDEO_SIZE_LIMIT_ERROR".localized)
            }
            completion(false, nil) // Call completion with failure
            return
        }
        
        
        let asset = AVAsset(url: inputURL)

        // Check if the asset is playable
        if !asset.isPlayable {
            hideLoader()
            print("The asset is not playable, check the file format")
            completion(false, nil)
            return
        }
        // AVAssetExportPresetLowQuality  AVAssetExportPresetMediumQuality  AVAssetExportPreset1920x1080` (for HD)   AVAssetExportPreset1280x720` (for a balance of quality and size)
        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPreset1280x720) else {
            hideLoader()
            print("Could not create AVAssetExportSession")
            completion(false, nil)
            return
        }

        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mp4
        exportSession.shouldOptimizeForNetworkUse = false // Optional, set to true if needed

        // Remove existing file if necessary
        if FileManager.default.fileExists(atPath: outputURL.path) {
            do {
                try FileManager.default.removeItem(at: outputURL)
            } catch {
                hideLoader()
                print("Error removing existing file: \(error.localizedDescription)")
            }
        }

        exportSession.exportAsynchronously {
            switch exportSession.status {
            case .completed:
                print("Conversion successful!")
                completion(true, nil)
            case .failed:
                if let error = exportSession.error {
                    print("Conversion failed with error: \(error.localizedDescription)")
                    completion(false, error)
                }
            case .cancelled:
                print("Conversion cancelled")
                completion(false, nil)
            default:
                break
            }
        }
    }
    
    // Helper function to get the file size
    func getFileSize(for url: URL) -> Int64 {
        do {
            let fileAttributes = try FileManager.default.attributesOfItem(atPath: url.path)
            if let fileSize = fileAttributes[FileAttributeKey.size] as? Int64 {
                return fileSize
            } else {
                return 0
            }
        } catch {
            print("Error retrieving file size: \(error.localizedDescription)")
            return 0
        }
    }
    
    // Helper function to get the documents directory
    func getDocumentsDirectory() -> URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0]
    }
}

extension AddPostViewController: MediaPickerDelegate {
    func selectedVideo(_ video: URL, fileName: String) {
        if video != nil {
            print("Picked video URL: \(video)")
            do {
                // Load the image from the URL
                print("Picked video URL: \(video)")
                let outputMp4URL = self.getDocumentsDirectory().appendingPathComponent("\(UUID().uuidString) output.mp4")
                self.convertMovToMp4(inputURL: video, outputURL: outputMp4URL) { success, error in
                    do {
                        if success {
                            if self.isEditPost == false { // Add Post
                                var media = UserPickedMedia()
                                media.media = outputMp4URL
                                media.type = 2
                                self.userPickedMedia.append(media)
                                DispatchQueue.main.async {
                                    hideLoader()
                                    self.postMediaCollectionView.reloadData()
                                    self.imageOrvideoErrorLabel.text = ""
                                    self.pageController.numberOfPages = self.userPickedMedia.count
                                    self.deleteButton.isHidden = false
                                }
                            } else {
                                var media = UserMediaInfo()
                                media.media = outputMp4URL
                                media.type = 2
                                media.pickedImage = true
                                self.postViewModule.postDetail.data?.galleries?.append(media)
                                DispatchQueue.main.async {
                                    hideLoader()
                                    self.postMediaCollectionView.reloadData()
                                    self.imageOrvideoErrorLabel.text = ""
                                    self.pageController.numberOfPages = self.postViewModule.postDetail.data?.galleries?.count ?? 0
                                    self.deleteButton.isHidden = false
                                }
                            }
                        } else if let error = error {
                            hideLoader()
                            print("Error converting video: \(error.localizedDescription)")
                        }
                    } catch {
                        hideLoader()
                        print("Error loading video data: \(error.localizedDescription)")
                    }
                }
            } catch {
                hideLoader()
                print("Error loading image from URL: \(error)")
            }
        }
    }
    
    
    func selectedImages(_ images: UIImage, fileName: String) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
            if self.isEditPost == false { //  New Post Added
                var media = UserPickedMedia()
                if let image = UIImage(data: imageData) {
                    media.photo = image
                }
                media.type = 1
                self.userPickedMedia.append(media)
                DispatchQueue.main.async {
                    self.postMediaCollectionView.reloadData()
                    self.imageOrvideoErrorLabel.text = ""
                    self.pageController.numberOfPages = self.userPickedMedia.count
                    self.deleteButton.isHidden = false
                }
            } else {
                var media = UserMediaInfo()
                media.photoData = imageData
                media.type = 1
                media.pickedImage = true
                self.postViewModule.postDetail.data?.galleries?.append(media)
                DispatchQueue.main.async {
                    self.postMediaCollectionView.reloadData()
                    self.imageOrvideoErrorLabel.text = ""
                    self.pageController.numberOfPages = self.postViewModule.postDetail.data?.galleries?.count ?? 0
                    self.deleteButton.isHidden = false
                }
            }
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

extension AddPostViewController : UITextViewDelegate {
    // UITextViewDelegate method called when the user begins editing
    func textViewDidBeginEditing(_ textView: UITextView) {
        // Remove placeholder text when the user starts typing
        if postDescriptionTF == textView {
            postDescriptionErrorLabel.text = ""
        }
        
        if postDescriptionTF.text == "POST_DESCRTIPTION_PLACEHOLDER".localized {
            postDescriptionTF.text = ""
            postDescriptionTF.textColor = UIColor.appGray
        }
    }
    
    // UITextViewDelegate method called when the user finishes editing
    func textViewDidEndEditing(_ textView: UITextView) {
        // If the text view is empty, display the placeholder
        if postDescriptionTF.text?.isEmpty == true {
            postDescriptionTF.text = "POST_DESCRTIPTION_PLACEHOLDER".localized
            postDescriptionTF.textColor = UIColor.grayText.withAlphaComponent(0.7)
        }
    }
    
}

extension AddPostViewController : UITextFieldDelegate {
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if skillTF == textField{
            // Return false to prevent the text field from becoming the first responder
            return false
        } else if locationTF == textField {
            let autocompleteController = GMSAutocompleteViewController()
            autocompleteController.delegate = self
            present(autocompleteController, animated: true, completion: nil)
            return false
        } else {
            return true
        }
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if postTitleTF == textField{
            self.postTitleErrorLabel.text = ""
        } else if skillTF == textField{
            skillErrorLabel.text = ""
        } else if locationTF == textField{
            locationErrorLabel.text = ""
        }
    }
}

extension AddPostViewController: GMSAutocompleteViewControllerDelegate {
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        dismiss(animated: true, completion: nil)
        locationErrorLabel.text = ""
        locationTF.text = place.formattedAddress ?? ""
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: any Error) {
        dismiss(animated: true, completion: nil)
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        dismiss(animated: true, completion: nil)
    }
}

//
//  HomeViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit
import CoreLocation

class HomeViewController: UIViewController {

    @IBOutlet weak var notificationCounterLabel: UILabel!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var searchHoldView: UIView!
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var reportHoldView: UIView!
    @IBOutlet weak var reportView: ReportView!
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
    @IBOutlet weak var findJobsButton: UIButton!

    @IBOutlet weak var feedbackHoldView: UIView!
    @IBOutlet weak var feedbackView: FeedbackView!
    @IBOutlet weak var closeFeedbackViewButton: UIButton!

    var chatViewModule = ChatViewModule()
    var homeModule = JobViewModule()
    var postViewModule = PostViewModule()
    var connectionViewModule = ConnectionViewModule()
    let refreshControl = UIRefreshControl()
    var locationManagerHalper = LocationManager()
    var selectedPostIndex : Int? = nil
    var selectedConnections : [UsersListInfo] = []
    var sharedLinkType : String = ""
    var isViewDidLoad : Bool = false

    override func viewDidLoad() {
        super.viewDidLoad()
        isViewDidLoad = true
        setupUI()
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "RefreshHomeFeedData"), object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(RefreshHomeFeedData(notification:)),
                                               name: NSNotification.Name(rawValue: "RefreshHomeFeedData"),
                                               object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        jobNeedToComplated()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewWillAppear(animated)
        isViewDidLoad = false
    }
    
    func setupUI () {
        showLoder()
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
        self.connectionTitleLabel.text = "COMEN_CONNECTION_MESSAGE".localized
        
        self.findJobsButton.layer.cornerRadius = 16.0
        self.findJobsButton.layer.masksToBounds = true
        
        self.postTableView.delegate = self
        self.postTableView.dataSource = self
        postTableView.register(cellId: .postTableViewCell)
        postTableView.rowHeight = UITableView.automaticDimension
        postTableView.estimatedRowHeight = 100
        postTableView.showsVerticalScrollIndicator = false
        postTableView.showsHorizontalScrollIndicator = false
        
//        filterTypeHandlerAndPresent = { isMap, skils, coordinates, address in
//            if let coordinates = coordinates {
//                self.mapFilterSetup(isMap: isMap, skils: skils, coordinates: coordinates, address: address)
//            } else {
//                self.mapFilterSetup(isMap: isMap, skils: skils)
//            }
//        }
        
        // Feedback View Setup
        self.feedbackView.layer.cornerRadius = 10
        feedbackView.dismiss =  {
            self.feedbackHoldView.isHidden = true
        }
        
        feedbackView.submitTapped =  { rateusComment , rating in
            self.userAppFeedback(resone: rateusComment, rating: rating)
        }
        
        self.reportView.layer.cornerRadius = 10
        reportView.dismiss =  {
            self.reportHoldView.isHidden = true
        }
        
        reportView.submitTapped =  { reportComment , postId in
            self.userPostReport(modelId: postId, reportComment: reportComment)
        }
        
        setupRefreshControl()
        locationManagerHalper.delegate = self
        locationManagerHalper.requestLocationPermission()
        locationManagerHalper.startUpdatingLocation()
        
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_HOMEFEED_EMPTY_MESSAGE".localized
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.getHomeFeed()
        }
        
        self.searchHoldView.layer.cornerRadius = self.searchHoldView.frame.height / 2
        self.searchHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        self.searchHoldView.layer.borderWidth = 1
        searchTF.attributedPlaceholder = NSAttributedString(
            string: "SEARCH_CONNECTION_PLACEHOLDER".localized,
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.black]
        )
        searchTF.delegate = self
        connectionSearchTF.delegate = self
//        jobNeedToComplated()
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        connectionsClearView.addGestureRecognizer(tap)
    }
    
    @objc func RefreshHomeFeedData(notification: NSNotification) {
        homeModule.homeFeedClearData()
        getHomeFeed(loaderShow: false)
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
        postTableView.refreshControl = refreshControl
    }
    
    @objc private func refreshData(_ sender: Any) {
        homeModule.homeFeedClearData()
        getHomeFeed(loaderShow: false)
    }
    
    func mapFilterSetup (isMap: Bool,skils:[FatchSettingSubInfo],coordinates: Coordinates = Coordinates(),address: String = "") {
        if isMap {
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MapListingViewController) as? MapListingViewController else {
                return
            }
//            vc.modalPresentationStyle = .overFullScreen
//            vc.modalTransitionStyle = .coverVertical
            vc.skils = skils
            vc.coordinates = coordinates
            vc.locationAddress = address
//            self.present(vc, animated: false, completion: nil)
            self.navigationController?.pushViewController(vc, animated: true)
        } else {
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingViewController) as? JobListingViewController else {
                return
            }
//            vc.modalPresentationStyle = .overFullScreen
//            vc.modalTransitionStyle = .coverVertical
            vc.skils = skils
            vc.coordinates = coordinates
            vc.locationAddress = address
//            self.present(vc, animated: false, completion: nil)
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    // Home Feed Get API
    func getHomeFeed(loaderShow:Bool = true){
        if let location = locationManagerHalper.currentLocation {
            if loaderShow {
                showLoder()
            }
            let param = ["latitude":location.coordinate.latitude,"logitude":location.coordinate.longitude,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit] as [String : Any]
            homeModule.homeFeed(params: param) { data, status, mes in
                self.refreshControl.endRefreshing()
                hideLoader()
                if data?.status ?? false {
                    if let _ = self.homeModule.homeFeedDetails.data {
                        self.postTableView.reloadData()
                        self.errorLabel.isHidden = true
                        self.postTableView.isHidden = false
                    } else {
                        self.errorLabel.isHidden = false
                        self.postTableView.isHidden = true
                    }
                }else {
                    hideLoader()
                    self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
                }
            }
        } else {
            hideLoader()
            self.refreshControl.endRefreshing()
        }
    }
    
    // Delete Post API
    func deletePost(postId:Int){
        showLoder()
        let param = ["post_id":postId] as [String : Any]
        postViewModule.deletePost(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.homeModule.homeFeedClearData()
                self.getHomeFeed()
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Delete Post API
    func jobNeedToComplated(){
        postViewModule.jobNeedToComplated() { data, status, mes in
            if data?.status ?? false {
                if let jobDetails = data?.data {
                    self.showAlert(title: "COMEN_ALERT".localized, message: "JOB_NEED_TO_COMPLATED".localized) {
                        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingDetailsViewController) as? JobListingDetailsViewController else {
                            return
                        }
                        vc.jobId = jobDetails.id ?? 0
                        vc.jobDetails = jobDetails
                        vc.sourceViewScreen = "HomeFeed"
                        self.navigationController?.pushViewController(vc, animated: true)
                    }
                }
            }else {
//                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
            
            if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.isFeedbackSurvey == true && self.isViewDidLoad == true{
                self.feedbackHoldView.isHidden = false
            }
        }
    }
    
    
    // remove Connection
    func removeConnection(connection_id:Int){
        showLoder()
        let params: [String: Any] = ["id":connection_id]
        connectionViewModule.removeConnection(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_ALERT".localized, message: data?.message ?? "") {
                    self.homeModule.homeFeedClearData()
                    self.getHomeFeed()
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // User Post Report
    func userPostReport(modelId:Int,reportComment:String){
        showLoder()
        let param = ["model_id":modelId,"type":1,"comment":reportComment] as [String : Any]
        postViewModule.userPostReport(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.reportHoldView.isHidden = true
                self.reportView.reportTextView.text = ""
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "" )
            }else {
                self.reportHoldView.isHidden = true
                self.reportView.reportTextView.text = ""
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // User App Feeback
    func userAppFeedback(resone:String,rating:Double){
        showLoder()
        let param = ["rating":rating,"comment":resone] as [String : Any]
        postViewModule.feedbackForApp(params: param) { data, status, mes in
            hideLoader()
            self.feedbackHoldView.isHidden = true
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
//                    self.feedbackHoldView.isHidden = true
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Like / Unlike Post API
    func likeUnlikePost(postId:Int,type:Int){
        let param = ["post_id":postId,"type":type] as [String : Any]
        postViewModule.postLikeUnlike(params: param) { data, status, mes in
            if data?.status ?? false {
                if let likeDetails = data?.data {
                    if let index = self.homeModule.homeFeedDetails.data?.firstIndex(where: { $0.post?.id == postId }) {
                        var userLikeDetails = UserLikeDetails()
                        userLikeDetails.type = likeDetails.type
                        userLikeDetails.user_id = likeDetails.user_id
                        userLikeDetails.id = likeDetails.id
                        if type == 2 {
                            let likeCount = (self.homeModule.homeFeedDetails.data?[index].post?.like_count ?? 0) - 1
                            if likeCount > 0 {
                                self.homeModule.homeFeedDetails.data?[index].post?.like_count = likeCount
                            } else{
                                self.homeModule.homeFeedDetails.data?[index].post?.like_count = 0
                            }
                        } else {
                            let likeCount = (self.homeModule.homeFeedDetails.data?[index].post?.like_count ?? 0) + 1
                            self.homeModule.homeFeedDetails.data?[index].post?.like_count = likeCount
                        }
                        self.homeModule.homeFeedDetails.data?[index].post?.user_like = userLikeDetails
//                        self.postTableView.reloadData()
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Like / Unlike Job API
    func likeUnlikeJob(jobId:Int,type:Int){
        let param = ["job_id":jobId,"type":type] as [String : Any]
        postViewModule.jobLikeUnlike(params: param) { data, status, mes in
            if data?.status ?? false {
                if let likeDetails = data?.data {
                    if let index = self.homeModule.homeFeedDetails.data?.firstIndex(where: { $0.job?.id == jobId }) {
                        var userLikeDetails = UserLikeDetails()
                        userLikeDetails.type = likeDetails.type
                        userLikeDetails.user_id = likeDetails.user_id
                        userLikeDetails.id = likeDetails.id
                        if type == 2 {
                            let likeCount = (self.homeModule.homeFeedDetails.data?[index].job?.like_count ?? 0) - 1
                            if likeCount > 0 {
                                self.homeModule.homeFeedDetails.data?[index].job?.like_count = likeCount
                            } else{
                                self.homeModule.homeFeedDetails.data?[index].job?.like_count = 0
                            }
                        } else {
                            let likeCount = (self.homeModule.homeFeedDetails.data?[index].job?.like_count ?? 0) + 1
                            self.homeModule.homeFeedDetails.data?[index].job?.like_count = likeCount
                        }
                        self.homeModule.homeFeedDetails.data?[index].job?.user_likes = userLikeDetails
//                        self.postTableView.reloadData()
                    }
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
    
    @IBAction func findJobsButtonAction(_ sender: Any) {
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "MoveToJobsScreenTab"), object: nil)

    }
    
    @IBAction func closeFeedbackViewButtonAction(_ sender: Any) {
        self.feedbackHoldView.isHidden = true
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
//        messageButtonTappedCloaser?()
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
//        mapFilterSetup(isMap: isMapSelected, skils: [FatchSettingSubInfo]())
        
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MessageViewController) as? MessageViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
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
    
    @IBAction func shareOptionButtonAction(_ sender: Any) {
        self.connectionsHoldView.isHidden = true
        
        if sharedLinkType == "Post" {
            if let postDetails = self.homeModule.homeFeedDetails.data?[selectedPostIndex ?? 0] {
                if let postId = postDetails.post?.id {
                    let postLink = APIUrl.baseUrl + "/api/post/" + "\(postId)"
                    shareLink(urlString: postLink, from: self)
                }
            }
        } else {
            if let jobDetails = self.homeModule.homeFeedDetails.data?[selectedPostIndex ?? 0] {
                if let jobId = jobDetails.job?.id {
                    let jobLink = APIUrl.baseUrl + "/api/job/" + "\(jobId)"
                    shareLink(urlString: jobLink, from: self)
                }
            }
        }
        
    }
    
    @IBAction func sendMessageButtonAction(_ sender: Any) {

        if let postDetails = self.homeModule.homeFeedDetails.data?[selectedPostIndex ?? 0] {
            
            var sharedLinkString : String = ""
            if sharedLinkType == "Post" {
                let postId = postDetails.post?.id ?? 0
                sharedLinkString = APIUrl.baseUrl + "/api/post/\(postId)"
            } else {
                let jobId = postDetails.job?.id ?? 0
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

extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  homeModule.homeFeedDetails.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = postTableView.dequeue(cellId: .postTableViewCell, indexPath: indexPath) as! PostTableViewCell
        if let homeFeed = homeModule.homeFeedDetails.data?[indexPath.row] {
            cell.setupUI(indexPath: indexPath,homeFeedDetails: homeFeed)
            cell.delegate = self
        }
        
        if !homeModule.thisAPILastPage {
            if (indexPath.row + 1) == homeModule.homeFeedDetails.data?.count {
                homeModule.pageId += 1
                getHomeFeed()
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if homeModule.homeFeedDetails.data?[indexPath.row].type == 2 {  // type == 2 ( Post ) || type == 1 ( Job )
            
            // Post
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
                return
            }
            if let homeFeed = homeModule.homeFeedDetails.data?[indexPath.row] {
                vc.homeFeedDetails = homeFeed
            }
            vc.delegate = self
            self.navigationController?.pushViewController(vc, animated: true)
        } else {
            
            // Job
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingDetailsViewController) as? JobListingDetailsViewController else {
                return
            }
            if let homeFeed = homeModule.homeFeedDetails.data?[indexPath.row].job {
                vc.jobId = homeFeed.id ?? 0
                vc.jobDetails = homeFeed
                vc.sourceViewScreen = "HomeFeed"
            }
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}

extension HomeViewController:PostDetailsDelegate {
    func tappebleButton(indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
            return
        }
        if let homeFeed = homeModule.homeFeedDetails.data?[indexPath.row] {
            vc.homeFeedDetails = homeFeed
        }
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func userProfileTapped(indexPath: IndexPath) {
        if let homeFeed = homeModule.homeFeedDetails.data?[indexPath.row] {
            if homeFeed.post?.is_owner == false {
//                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
//                    return
//                }
//                vc.userProfileVisit = true
//                vc.userId = homeFeed.post?.author?.id
//                self.navigationController?.pushViewController(vc, animated: true)
                
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
                    return
                }
//                vc.userProfileVisit = true
                vc.userId = homeFeed.post?.author?.id ?? 0
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
    
    func jobLikeTapped(indexPath: IndexPath) {
        if let homeFeed = self.homeModule.homeFeedDetails.data?[indexPath.row] {
            if let jobId = homeFeed.job?.id{
                // user_like = 1 :- Like
                // user_like = 2 :- Unlike
                if let userLike = homeFeed.job?.user_likes {
                    if userLike.type == 2 {
                        likeUnlikeJob(jobId: jobId, type: 1)
                    } else {
                        likeUnlikeJob(jobId: jobId, type: 2)
                    }
                } else {
                    likeUnlikeJob(jobId: jobId, type: 1)
                }
            }
        }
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
        
//        if let jobDetails = self.homeModule.homeFeedDetails.data?[indexPath.row] {
//            if let jobId = jobDetails.job?.id {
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
            if let homeFeed = self.homeModule.homeFeedDetails.data?[indexPath.row] {
                if let userId = homeFeed.post?.author?.id{
                    self.removeConnection(connection_id: userId)
                }
            }
        })
        
        let reportAction = UIAlertAction(title:  "COMAN_REPORT".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // Report Action
           
            if let homeFeed = self.homeModule.homeFeedDetails.data?[indexPath.row] {
                if let postId = homeFeed.post?.id{
                    DispatchQueue.main.async {
                        self.reportView.postId = postId
                        self.reportHoldView.isHidden = false
                    }
                }
            }
        })
        
        let editPostAction = UIAlertAction(title:  "COMAN_EDIT_POST".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // editPostAction
            if let homeFeed = self.homeModule.homeFeedDetails.data?[indexPath.row] {
                moveToEditPost(homeFeed, false)
            }
        })
        
        let deletePost = UIAlertAction(title:  "COMAN_DELETE_POST".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // deletePost
            if let homeFeed = self.homeModule.homeFeedDetails.data?[indexPath.row] {
                if let postId = homeFeed.post?.id{
                    self.deletePost(postId: postId)
                }
            }
        })
        
        alertController.addAction(cancelAction)
        if let homeFeed = homeModule.homeFeedDetails.data?[indexPath.row] {
            if homeFeed.post?.is_owner == true {
                if homeFeed.post?.is_editable == true {
                    let postTimeAgo = postTimeAgoSince(dateString: homeFeed.post?.created_at ?? "")
                    if postTimeAgo < 2 {
                        alertController.addAction(editPostAction)
                    }
                    alertController.addAction(deletePost)
                } else {
                    alertController.addAction(deletePost)
                }
            } else {
                if homeFeed.post?.is_connection == true {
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
        if let homeFeed = self.homeModule.homeFeedDetails.data?[indexPath.row] {
            if let postId = homeFeed.post?.id{
                // user_like = 1 :- Like
                // user_like = 2 :- Unlike
                if let userLike = homeFeed.post?.user_like {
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
        if let postId = homeModule.homeFeedDetails.data?[indexPath.row].post?.id {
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
        if let postId = homeModule.homeFeedDetails.data?[indexPath.row].post?.id {
            vc.postId = postId
        }
        vc.didSelectUserLike = { userId in
            var loginModel = LoginModel()
            loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
            if userId == loginModel.data?.id ?? 0 {
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "MoveToProfileScreenTab"), object: nil)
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
        if let postId = homeModule.homeFeedDetails.data?[indexPath.row].post?.id {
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
//        if let postDetails = self.homeModule.homeFeedDetails.data?[indexPath.row] {
//            if let postId = postDetails.post?.id {
//                let postLink = APIUrl.baseUrl + "/api/post/" + "\(postId)"
//                shareLink(urlString: postLink, from: self)
//            }
//        }
    }
}

extension HomeViewController:PostDetailsViewControllerDeleaget {
    func updatedModel(_ model: HomeFeedDetailsModel) {
        if let models = homeModule.homeFeedDetails.data {
            for index in 0...(models.count - 1) {
                if models[index].post?.id == model.post?.id {
                    homeModule.homeFeedDetails.data?[index] = model
                    postTableView.reloadData()
                }
            }
        }
    }
}

extension HomeViewController: LocationManagerDelegate {
    func locationUpdated(_ location: CLLocation) {
        
    }
}

extension HomeViewController: UITextFieldDelegate {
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

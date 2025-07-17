//
//  PostViewModule.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 11/10/24.
//

import Foundation
class PostViewModule{
    
    //MARK: - Variables
    static let shared = PostViewModule()
    
    var postDetails = UserPostFeedModel()
    var otherUserPostDetails = UserPostFeedModel()
    var notifyDetails = [NotificationInfo]()
    var userImagesList = [UserMediaInfo]()
    var otherUserImagesList = [UserMediaInfo]()
    var userVideoList = [UserMediaInfo]()
    var otherUserVideoList = [UserMediaInfo]()
    var postLikeDetails = PostLikesModel()
    var allCommentDetails = AllCommentModel()
    var allLikesDetails = AllLikesModel()
    var postDetail = AddPostFeedModel()
    
    init() {
        
    }
    
    var pageId = 1
    var pageLimit = 10
    var thisAPILastPage:Bool = false
    
    var imagePageId = 1
    var imagePageLimit = 10
    var imageLastPage:Bool = false
    
    var videoPageId = 1
    var videoPageLimit = 10
    var videoLastPage:Bool = false
    
    var otherUserPageId = 1
    var otherUserPageLimit = 10
    var otherUserThisAPILastPage:Bool = false
    
    var otherImagePageId = 1
    var otherImagePageLimit = 10
    var otherImageLastPage:Bool = false
    
    var otherVideoPageId = 1
    var otherVideoPageLimit = 10
    var otherVideoLastPage:Bool = false
    
    var notifyPageId = 1
    var notifyPageLimit = 10
    var notifyLastPage:Bool = false
    
    func clearPostData() {
        pageId = 1
        thisAPILastPage = false
        postDetails = UserPostFeedModel()
    }
    
    func clearOtherPostData() {
        otherUserPageId = 1
        otherUserThisAPILastPage = false
        otherUserPostDetails = UserPostFeedModel()
    }
    
    func clearPhotoData() {
        imagePageId = 1
        imageLastPage = false
        userImagesList.removeAll()
    }
    
    func clearVideoData() {
        videoPageId = 1
        videoLastPage = false
        userVideoList.removeAll()
    }
    
    func otherClearPhotoData() {
        imagePageId = 1
        imageLastPage = false
        otherUserImagesList.removeAll()
    }
    
    func otherClearVideoData() {
        videoPageId = 1
        videoLastPage = false
        otherUserVideoList.removeAll()
    }
    
    func clearNotificaionDetails() {
        notifyPageId = 1
        notifyLastPage = false
        notifyDetails.removeAll()
    }
    
    //MARK: - Get Post List API
    func getPostList(params: [String: Any], completion: @escaping ( UserPostFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.getPostListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : false
                if self.pageId == 1 {
                    self.postDetails = response
                    self.postDetails.data?.removeAll()
                    self.postDetails.data = response.data ?? [HomeFeedPostDetails]()
                } else {
                    if let result = response.data {
                        self.postDetails.data?.append(contentsOf: result)
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get Other User Post List API
    func getOtherUserPostList(params: [String: Any], completion: @escaping ( UserPostFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.getPostListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.otherUserThisAPILastPage = response.data?.count != self.otherUserPageLimit ? true : false
                if self.otherUserPageId == 1 {
                    self.otherUserPostDetails = response
                    self.otherUserPostDetails.data?.removeAll()
                    self.otherUserPostDetails.data = response.data ?? [HomeFeedPostDetails]()
                } else {
                    if let result = response.data {
                        self.otherUserPostDetails.data?.append(contentsOf: result)
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get User All Video Photo List
    func getPostDetails(postId: Int, completion: @escaping ( AddPostFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.getPostDetails(postId: postId) { (response) in
            switch response {
            case .success(let response) :
                self.postDetail = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get User All Video Photo List
    func getUserMediaListing(params: [String: Any],type:Int, completion: @escaping ( UserMediaDetailModel? ,String? , String?) -> Void) {
        NetworkManager.share.getUserMediaListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                if type == 1 { // Images
                    if let images = response.data {
                        self.imageLastPage = response.data?.count != self.imagePageLimit ? true : false
                        if self.imagePageId == 1 {
                            self.userImagesList.removeAll()
                            self.userImagesList = images
                            self.userImagesList = response.data ?? [UserMediaInfo]()
                        } else {
                            if let result = response.data {
                                self.userImagesList.append(contentsOf: result)
                            }
                        }
                    }
                } else { // Video
                    if let video = response.data {
                        self.videoLastPage = response.data?.count != self.videoPageLimit ? true : false
                        if self.videoPageId == 1 {
                            self.userVideoList.removeAll()
                            self.userVideoList = video
                            self.userVideoList = response.data ?? [UserMediaInfo]()
                        } else {
                            if let result = response.data {
                                self.userVideoList.append(contentsOf: result)
                            }
                        }
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get Other User All Video Photo List
    func getOtherUserMediaListing(params: [String: Any],type:Int, completion: @escaping ( UserMediaDetailModel? ,String? , String?) -> Void) {
        NetworkManager.share.getOtherUserMediaListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                if type == 1 { // Images
                    if let images = response.data {
                        self.otherImageLastPage = response.data?.count != self.otherImagePageLimit ? true : false
                        if self.otherImagePageId == 1 {
                            self.otherUserImagesList.removeAll()
                            self.otherUserImagesList = images
                            self.otherUserImagesList = response.data ?? [UserMediaInfo]()
                        } else {
                            if let result = response.data {
                                self.otherUserImagesList.append(contentsOf: result)
                            }
                        }
                    }
                } else { // Video
                    if let video = response.data {
                        self.otherVideoLastPage = response.data?.count != self.otherVideoPageLimit ? true : false
                        if self.otherVideoPageId == 1 {
                            self.otherUserVideoList.removeAll()
                            self.otherUserVideoList = video
                            self.otherUserVideoList = response.data ?? [UserMediaInfo]()
                        } else {
                            if let result = response.data {
                                self.otherUserVideoList.append(contentsOf: result)
                            }
                        }
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Add Post API
    func addNewPost(params: [String: Any],imageData:[Data],videoData:[Data], completion: @escaping ( AddPostFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.addNewPost(params: params, imageData: imageData, videoData: videoData){ (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Update Post API
    func updatePost(params: [String: Any],imageData:[Data],videoData:[Data],postId:Int, completion: @escaping ( AddPostFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.updateNewPost(params: params, imageData: imageData,postId: postId, videoData: videoData){ (response) in
            switch response {
            case .success(let response) :
                self.postDetail = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Delete Post API
    func deletePost(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.deletePostAPI(params: params){ (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Set Endorsement Post API
    func setEndorsement(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.setEndorsement(params: params){ (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - POST Like Unlike API
    func postLikeUnlike(params: [String: Any], completion: @escaping ( PostLikesModel? ,String? , String?) -> Void) {
        NetworkManager.share.postLikeUnlike(params: params){ (response) in
            switch response {
            case .success(let response):
                self.postLikeDetails = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Job Like Unlike API
    func jobLikeUnlike(params: [String: Any], completion: @escaping ( PostLikesModel? ,String? , String?) -> Void) {
        NetworkManager.share.jobLikeUnlike(params: params){ (response) in
            switch response {
            case .success(let response):
                self.postLikeDetails = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - add Comment in Post
    func addPostComment(params: [String: Any], completion: @escaping ( AddCommentModel? ,String? , String?) -> Void) {
        NetworkManager.share.addPostComment(params: params){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get Comment in Post
    func getPostComment(postId: Int, completion: @escaping ( AllCommentModel? ,String? , String?) -> Void) {
        NetworkManager.share.getPostComment(postId: postId){ (response) in
            switch response {
            case .success(let response):
                self.allCommentDetails = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get Likes in Post
    func getPostLikes(postId: Int, completion: @escaping ( AllLikesModel? ,String? , String?) -> Void) {
        NetworkManager.share.getPostLikes(postId: postId){ (response) in
            switch response {
            case .success(let response):
                self.allLikesDetails = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Comment Like Unlike in Post
    func commentLikeUnlikeInPost(params: [String: Any], completion: @escaping ( AddCommentModel? ,String? , String?) -> Void) {
        NetworkManager.share.postCommentLikeUnlike(params: params){ (response) in
            switch response {
            case .success(let response):
                
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User Post Report
    func userPostReport(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.userPostReport(params: params){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Post In remove Media
    func removePostInMedia(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.postInRemoveMedia(params: params){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get All Notification List
    func getAllNotificationList(params: [String: Any],completion: @escaping ( NotificationListModel? ,String? , String?) -> Void) {
        NetworkManager.share.getAllNotification(params: params){ (response) in
            switch response {
            case .success(let response):
                if let details = response.data {
                    self.notifyLastPage = response.data?.count != self.notifyPageLimit ? true : false
                    if self.notifyPageId == 1 {
                        self.notifyDetails = details
                        self.notifyDetails.removeAll()
                        self.notifyDetails = details
                    } else {
                        if let result = response.data {
                            self.notifyDetails.append(contentsOf: result)
                        }
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Remove Notification
    func removeNotification(reference_id: Int, completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.removeNotification(reference_id: reference_id){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User Notification Mark Read
    func notificationMarkRead(notificationId:Int,completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.notificationMarkRead(notificationId: notificationId) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Notification Mark UnRead Counter
    func notificationMarkUnReadCounter(completion: @escaping ( NotificationCounterInfo? ,String? , String?) -> Void) {
        NetworkManager.share.notificationMarkUnReadCounter { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - WithDrow Jobs
    func withdrowJobs(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.withdrowJobs(params: params){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - complated Job Rateus
    func complatedJobRateus(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.complatedJobRateus(params: params){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Feedback For App
    func feedbackForApp(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.feedbackForApp(params: params){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Mark Complated Job Rateus
    func markComplatedJob(jobId: Int, completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.markComplatedJob(jobId: jobId){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Mark Extended Job request
    func markExtendedJob(jobId: Int, status: Int,completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        let params : [String:Any] = ["job_id": jobId, "status": status]
        NetworkManager.share.markExtendedJob(params: params){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Mark Complated Job Rateus
    func jobNeedToComplated(completion: @escaping ( JobDetais? ,String? , String?) -> Void) {
        NetworkManager.share.jobNeedToComplated(){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
}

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
    var userImagesList = [UserMediaInfo]()
    var userVideoList = [UserMediaInfo]()
    var postLikeDetails = PostLikesModel()
    var allCommentDetails = AllCommentModel()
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
    
    func clearPostData() {
        pageId = 1
        thisAPILastPage = false
        postDetails = UserPostFeedModel()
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
                        self.imageLastPage = response.data?.count != self.imagePageId ? true : false
                        if self.imagePageId == 1 {
                            self.userImagesList = images
                            self.userImagesList.removeAll()
                            self.userImagesList = response.data ?? [UserMediaInfo]()
                        } else {
                            if let result = response.data {
                                self.userImagesList.append(contentsOf: result)
                            }
                        }
                    }
                } else { // Video
                    if let video = response.data {
                        self.videoLastPage = response.data?.count != self.videoPageId ? true : false
                        if self.videoPageId == 1 {
                            self.userVideoList = video
                            self.userVideoList.removeAll()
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
    func updatePost(params: [String: Any],imageData:[Data],videoData:[Data],postId:Int, completion: @escaping ( FatchSettingModel? ,String? , String?) -> Void) {
        NetworkManager.share.updateNewPost(params: params, imageData: imageData,postId: postId, videoData: videoData){ (response) in
            switch response {
            case .success(let response) :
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
    func removePostInMedia(mediaId: Int, completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.postInRemoveMedia(mediaId: mediaId){ (response) in
            switch response {
            case .success(let response):
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
}

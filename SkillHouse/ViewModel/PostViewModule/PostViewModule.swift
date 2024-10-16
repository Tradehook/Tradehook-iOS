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
    init() {
        
    }
    
    var pageId = 1
    var pageLimit = 10
    var thisAPILastPage:Bool = false
    
    //MARK: - Get Post List API
    func getPostList(params: [String: Any], completion: @escaping ( UserPostFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.getPostListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : false
                self.postDetails = response
                if self.pageId == 1 {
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
    
    //MARK: - Add Post API
    func addNewPost(params: [String: Any],imageData:[Data],videoData:[Data], completion: @escaping ( FatchSettingModel? ,String? , String?) -> Void) {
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
}

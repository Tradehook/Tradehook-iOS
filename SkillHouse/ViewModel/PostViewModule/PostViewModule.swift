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
    
    //MARK: - Get Post List API
    func getPostList(params: [String: Any], completion: @escaping ( UserPostFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.getPostListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.postDetails = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Add Post API
    func addNewPost(params: [String: Any],imageData:Data, completion: @escaping ( FatchSettingModel? ,String? , String?) -> Void) {
        NetworkManager.share.addNewPost(params: params, imageData: imageData){ (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Update Post API
    func updatePost(params: [String: Any],imageData:Data,postId:Int, completion: @escaping ( FatchSettingModel? ,String? , String?) -> Void) {
        NetworkManager.share.updateNewPost(params: params, imageData: imageData,postId: postId){ (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
}

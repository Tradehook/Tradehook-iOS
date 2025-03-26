//
//  ChatViewModule.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 05/12/24.
//

import Foundation

class ChatViewModule {
    
    //MARK: - Variables
    static let shared = ChatViewModule()
    
    var pageId = 1
    var pageLimit = 20
    var thisAPILastPage:Bool = false
    var fatchMessageModel = FatchMessageModel()
    
    var chatWithFrdListpageId = 1
    var chatWithFrdListpageLimit = 10
    var chatWithFrdListAPILastPage:Bool = false
    var chatWithFrdList = FatchMessageModel()
    
    func clearData() {
        self.pageId = 1
        thisAPILastPage = false
        fatchMessageModel = FatchMessageModel()
    }
    
    func clearDatachatWithFrdList() {
        self.chatWithFrdListpageId = 1
        chatWithFrdListAPILastPage = false
        chatWithFrdList = FatchMessageModel()
    }
    
    
    //MARK: - Auth EndPoint Module
    func authEndpoint(params: [String:Any], completion: @escaping ( AuthEndPointModel? ,String? , String?) -> Void) {
        NetworkManager.share.authEndpoint(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Set Active Status
    func setActiveStatus(params: [String:Any], completion: @escaping ( ActiveModel? ,String? , String?) -> Void) {
        NetworkManager.share.setActiveStatus(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Set Online Status
    func setOnlineStatus(params: [String:Any], completion: @escaping ( ActiveModel? ,String? , String?) -> Void) {
        NetworkManager.share.setOnlineStatus(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Send Message Module
    func sendMessage(params: [String:Any],file:Data,isVideo: Bool, completion: @escaping ( SendMessageModel? ,String? , String?) -> Void) {
        NetworkManager.share.sendMessage(params: params, file: file, isVideo: isVideo) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Fetch Messages Module
    func fetchMessages(params: [String:Any], completion: @escaping ( FatchMessageModel? ,String? , String?) -> Void) {
        NetworkManager.share.fetchMessages(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : false
                if self.pageId == 1 {
                    self.fatchMessageModel.data?.removeAll()
                    self.fatchMessageModel = FatchMessageModel()
                    self.fatchMessageModel.data = response.data?.reversed()
                } else {
                    if let result = response.data {
                        self.fatchMessageModel.data?.insert(contentsOf: result.reversed(), at: 0)
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    func fetchRefreshMessages(params: [String:Any], completion: @escaping ( FatchMessageModel? ,String? , String?) -> Void) {
        NetworkManager.share.fetchMessages(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : true
                if self.pageId == 1 {
                    if let result = response.data {
                        let countIndex = self.fatchMessageModel.data?.count ?? 0
                            self.fatchMessageModel.data?.insert(contentsOf: result.reversed(), at: countIndex)
                    }
                } else {
                    if let result = response.data {
                        let countIndex = self.fatchMessageModel.data?.count ?? 0
                        self.fatchMessageModel.data?.insert(contentsOf: result.reversed(), at: countIndex)
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Make Seen Module
    func makeSeen(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.makeSeen(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Delete Conversation Module
    func deleteConversation(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.deleteConversation(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Block User Module
    func blockUser(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.blockUser(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Chat With Friend UserList
    func chatWithFriendUserList(params: [String:Any], completion: @escaping ( FatchMessageModel? ,String? , String?) -> Void) {
        NetworkManager.share.chatWithFriendUserList(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.chatWithFrdList.data?.removeAll()
                self.chatWithFrdList = FatchMessageModel()
                self.chatWithFrdList.data = response.data
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
}

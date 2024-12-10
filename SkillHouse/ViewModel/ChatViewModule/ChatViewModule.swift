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
    var pageLimit = 10
    var thisAPILastPage:Bool = false
    var fatchMessageModel = FatchMessageModel()
    
    func clearData() {
        self.pageId = 1
        thisAPILastPage = false
        fatchMessageModel = FatchMessageModel()
    }
    
    
    //MARK: - Auth EndPoint Module
    func authEndpoint(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.authEndpoint(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Send Message Module
    func sendMessage(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.sendMessage(params: params) { (response) in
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
}

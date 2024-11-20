//
//  ConnectionViewModule.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 07/11/24.
//

import Foundation

class ConnectionViewModule {
    
    //MARK: - Variables
    static let shared = ConnectionViewModule()
    
    var pageId = 1
    var pageLimit = 10
    var thisAPILastPage:Bool = false
    var allUserDetails = UsersListModel()
    
    func clearData() {
        self.pageId = 1
        thisAPILastPage = false
        allUserDetails = UsersListModel()
    }
    
    var friendListPageId = 1
    var friendListPageLimit = 10
    var friendListThisAPILastPage:Bool = false
    var friendListDetails = UsersListModel()
    
    func friendListClearData() {
        self.friendListPageId = 1
        friendListThisAPILastPage = false
        friendListDetails = UsersListModel()
    }
    
    var friendRequestListPageId = 1
    var friendRequestListPageLimit = 10
    var friendRequestListThisAPILastPage:Bool = false
    var friendRequestListDetails = UsersListModel()
    
    func friendRequestListClearData() {
        self.friendRequestListPageId = 1
        friendRequestListThisAPILastPage = false
        friendRequestListDetails = UsersListModel()
    }
    
    
    //MARK: - Trader Search Connection Module
    func traderSearchList(params: [String:Any], completion: @escaping ( UsersListModel? ,String? , String?) -> Void) {
        NetworkManager.share.traderSearchList(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : false
//                self.allUserDetails = response
                if self.pageId == 1 {
                    self.allUserDetails.data?.removeAll()
                    self.allUserDetails = UsersListModel()
                    self.allUserDetails.data = response.data
                } else {
                    if let result = response.data {
                        self.allUserDetails.data?.append(contentsOf: result)
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get Connection Module
    func getConnectionModule(params: [String:Any],status : Int = 0, completion: @escaping ( UsersListModel? ,String? , String?) -> Void) {
        NetworkManager.share.getConnectionList(params: params) { (response) in
            switch response {
            case .success(let response) :
                if status == 1 {
                    self.friendListThisAPILastPage = response.data?.count != self.friendListPageLimit ? true : false
                    if self.friendListPageId == 1 {
                        self.friendListDetails.data?.removeAll()
                        self.friendListDetails = UsersListModel()
                        self.friendListDetails.data = response.data
                    } else {
                        if let result = response.data {
                            self.friendListDetails.data?.append(contentsOf: result)
                        }
                    }
                } else {
                    self.friendRequestListThisAPILastPage = response.data?.count != self.friendRequestListPageLimit ? true : false
                    if self.friendRequestListPageId == 1 {
                        self.friendRequestListDetails.data?.removeAll()
                        self.friendRequestListDetails = UsersListModel()
                        self.friendRequestListDetails.data = response.data
                    } else {
                        if let result = response.data {
                            self.friendRequestListDetails.data?.append(contentsOf: result)
                        }
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get Connection Module
    func connectionAcceptOrRejected(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.connectionAcceptOrRejected(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Remove Connection Module
    func removeConnection(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.removeConnection(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Add Connection Module
    func addConnection(params: [String:Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.addConnection(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
}

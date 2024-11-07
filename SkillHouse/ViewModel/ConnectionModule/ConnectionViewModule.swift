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
    
    //MARK: - Get Connection Module
    func getConnectionModule( completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.getConnectionList { (response) in
            switch response {
            case .success(let response) :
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

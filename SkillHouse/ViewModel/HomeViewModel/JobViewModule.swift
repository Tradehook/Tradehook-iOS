//
//  JobViewModule.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 09/10/24.
//

import Foundation
class JobViewModule{
    
    //MARK: - Variables
    static let shared = JobViewModule()
    
    var jobLists =  JobListModel()
    
    init() {
        
    }
    
    //MARK: - Job Listing API
    func jobListing(params: [String: Any], completion: @escaping ( JobListModel? ,String? , String?) -> Void) {
        NetworkManager.share.jobListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.jobLists = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Home Feed API
    func homeFeed(params: [String: Any], completion: @escaping ( FatchSettingModel? ,String? , String?) -> Void) {
        NetworkManager.share.homeFeed(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
}


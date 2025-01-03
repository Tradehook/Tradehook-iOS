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
    var homeFeedDetails =  HomeFeedModel()
    var jobListDetails =  [JobListDetails]()
    
    // Using Working Page
    var onGoingJobListDetails =  [JobListDetails]()
    var upComingJobListDetails =  [JobListDetails]()
    var newJobListDetails =  [JobListDetails]()
    var complatedJobListDetails =  [JobListDetails]()
    
    var onGoingJobPageId = 1
    var upComingJobPageId = 1
    var newJobPageId = 1
    var complatedJobPageId = 1
    
    var onGoingJobAPILastPage:Bool = false
    var upComingAPILastPage:Bool = false
    var newJobAPILastPage:Bool = false
    var complatedAPILastPage:Bool = false
    
    var pageId = 1
    var pageLimit = 10
    var thisAPILastPage:Bool = false
    
    var jobDetails = JobListDetails()
    
    func clearData() {
        pageId = 1
        thisAPILastPage = false
        self.jobListDetails.removeAll()
    }
    
    func homeFeedClearData() {
        homeFeedDetails =  HomeFeedModel()
        pageId = 1
        thisAPILastPage = false
    }
    
    func onGoingClearData() {
        onGoingJobListDetails.removeAll()
        onGoingJobPageId = 1
        onGoingJobAPILastPage = false
    }
    
    func newClearData() {
        newJobListDetails.removeAll()
        newJobPageId = 1
        newJobAPILastPage = false
    }
    
    func upcomingClearData() {
        upComingJobListDetails.removeAll()
        upComingJobPageId = 1
        upComingAPILastPage = false
    }
    
    func complatedClearData() {
        complatedJobListDetails.removeAll()
        complatedJobPageId = 1
        complatedAPILastPage = false
    }
    
    init() {
        
    }
    
    //MARK: - Job Listing API
    func jobListing(params: [String: Any],statusType:workType = .completed, completion: @escaping ( JobListModel? ,String? , String?) -> Void) {
        NetworkManager.share.jobListing(params: params) { (response) in
            switch response {
            case .success(let response) :
                // Work Flow
                if statusType == .ongoing {
                    self.onGoingJobAPILastPage = response.data?.count != self.pageLimit ? true : false
                    if self.onGoingJobPageId == 1 {
                        self.onGoingJobListDetails.removeAll()
                        self.onGoingJobListDetails = response.data ?? [JobListDetails]()
                    } else {
                        if let result = response.data {
                            self.onGoingJobListDetails.append(contentsOf: result)
                        }
                    }
                } else if statusType == .upcomimg {
                    self.upComingAPILastPage = response.data?.count != self.pageLimit ? true : false
                    if self.upComingJobPageId == 1 {
                        self.upComingJobListDetails.removeAll()
                        self.upComingJobListDetails = response.data ?? [JobListDetails]()
                    } else {
                        if let result = response.data {
                            self.upComingJobListDetails.append(contentsOf: result)
                        }
                    }
                } else if statusType == .new {
                    self.newJobAPILastPage = response.data?.count != self.pageLimit ? true : false
                    if self.newJobPageId == 1 {
                        self.newJobListDetails.removeAll()
                        self.newJobListDetails = response.data ?? [JobListDetails]()
                    } else {
                        if let result = response.data {
                            self.newJobListDetails.append(contentsOf: result)
                        }
                    }
                } else {
                    self.complatedAPILastPage = response.data?.count != self.pageLimit ? true : false
                    self.jobLists = response
                    if self.complatedJobPageId == 1 {
                        self.complatedJobListDetails.removeAll()
                        self.complatedJobListDetails = response.data ?? [JobListDetails]()
                    } else {
                        if let result = response.data {
                            self.complatedJobListDetails.append(contentsOf: result)
                        }
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Job Listing For Map
    func jobListingForMap(params: [String: Any],statusType:workType = .completed, completion: @escaping ( JobListModel? ,String? , String?) -> Void) {
        NetworkManager.share.jobListingForMap(params: params) { (response) in
            switch response {
            case .success(let response) :
                // Normal Flow
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : false
                self.jobLists = response
                if self.pageId == 1 {
                    self.jobListDetails.removeAll()
                    self.jobListDetails = response.data ?? [JobListDetails]()
                } else {
                    if let result = response.data {
                        self.jobListDetails.append(contentsOf: result)
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Home Feed API
    func homeFeed(params: [String: Any], completion: @escaping ( HomeFeedModel? ,String? , String?) -> Void) {
        NetworkManager.share.homeFeed(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : false
                if self.pageId == 1 {
                    self.homeFeedDetails = response
                    self.homeFeedDetails.data?.removeAll()
                    self.homeFeedDetails.data = response.data ?? [HomeFeedDetailsModel]()
                } else {
                    if let result = response.data {
                        self.homeFeedDetails.data?.append(contentsOf: result)
                    }
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Apply Job API
    func applyJob(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.applyJob(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Job Details
    func getJobDetails(jobId: Int, completion: @escaping ( JobDetais? ,String? , String?) -> Void) {
        NetworkManager.share.getJobDetails(jobId: jobId) { (response) in
            switch response {
            case .success(let response) :
                if let jobDetails = response.data {
                    self.jobDetails = jobDetails
                }
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
}


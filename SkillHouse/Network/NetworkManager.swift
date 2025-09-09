

import UIKit
import Moya
import Alamofire

/// Network Manager class
/// Manage API call and callback with models
class NetworkManager: NSObject {

    static let share = NetworkManager()
    let provider = MoyaProvider<API>()

    /// Initialiser to setup the network manager
    /**
     Temporarily disabled the custom SSL Pinning
     */
    /*override init() {
        let evaluator = PublicKeysTrustEvaluator()
        let serverTrustManager = ServerTrustManager(evaluators: [APIUrl.serverDomian: evaluator])
        let session = Session(startRequestsImmediately: false, serverTrustManager: serverTrustManager)
        provider = MoyaProvider<API>(session: session)
    }*/

    //MARK: - Initiate the API call with help of Moya
    /// - Parameters:
    ///   - api: API in string
    ///   - aliasName: aliasName in string
    func send<T>(api: API, aliasName:String, completion: @escaping (Result<T,Error>)->Void) where T: Codable {
        if isInternetAvailable() {
            provider.request(api) { (result) in
                self.handleDecode(result: result, aliasName: aliasName, valueToDecode: completion)
            }
        } else {
            let error = MoyaError.underlying(NSError(domain: NSURLErrorDomain, code: NSURLErrorNotConnectedToInternet, userInfo: nil), nil)
            self.handleDecode(result: .failure(error), aliasName: aliasName, valueToDecode: completion)
        }
    }

    //MARK: - UserLogin API
    func requestLogin(params: [String:Any], completion:@escaping(Result<LoginModel,Error>)->Void) {
        provider.request(.login(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "login", valueToDecode: completion)
        }
    }
    
    //MARK: - UpdateUserDeviceInfo API
    func updateUserDeviceInfo(params: [String:Any], completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.updateUserDeviceInfo(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "UpdateUserDeviceInfo", valueToDecode: completion)
        }
    }
    
    //MARK: - Logout API
    func requestLogout( completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.logout) { (result) in
            self.handleDecode(result: result, aliasName: "Logout", valueToDecode: completion)
        }
    }
    
    //MARK: - Register API
    func requestRegister(params: [String:Any], completion:@escaping(Result<LoginModel,Error>)->Void) {
        provider.request(.register(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "register", valueToDecode: completion)
        }
    }
    
    //MARK: - User Profile Edit API
    func userProfileEdit(params: [String:Any],imageData: Data,isEditProfile:Bool,experienceCertificate:[Data], completion:@escaping(Result<UserModel,Error>)->Void) {
        provider.request(.userProfileEdit(params: params,imageData: imageData, isEditProfile: isEditProfile, experienceCertificate: experienceCertificate)) { (result) in
            self.handleDecode(result: result, aliasName: "userProfileEdit", valueToDecode: completion)
        }
    }
    
    //MARK: - User Profile Photo Upload
    func userProfilePhotoUpload(imageData: Data, completion:@escaping(Result<ProfilePhotoUploadModel,Error>)->Void) {
        provider.request(.userProfileImageUpload(imageData: imageData)) { (result) in
            self.handleDecode(result: result, aliasName: "userProfilePhotoUpload", valueToDecode: completion)
        }
    }
    
    //MARK: - Forget Password API
    func forgetPasswordOTPRequest(params: [String:Any], completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.forgetPasswordOTPRequest(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "forgetPasswordOTPRequest", valueToDecode: completion)
        }
    }
    
    //MARK: - OTP Verify API
    func otpVerify(params: [String:Any], completion:@escaping(Result<UserModel,Error>)->Void) {
        provider.request(.otpVerify(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "otpVerify", valueToDecode: completion)
        }
    }
    
    //MARK: - Email OTP Verify API
    func emailOTPVerify(params: [String:Any], completion:@escaping(Result<UserModel,Error>)->Void) {
        provider.request(.emailOTPVerify(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "emailOTPVerify", valueToDecode: completion)
        }
    }
    
    //MARK: - Get User Profile API
    func getUserProfile(params: [String:Any],completion:@escaping(Result<UserModel,Error>)->Void) {
        provider.request(.getUserProfile(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "getUserProfileAPI", valueToDecode: completion)
        }
    }
    
    //MARK: - Forget Password
    func forgetpassword(params: [String:Any], completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.forgetpassword(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "updatePassword", valueToDecode: completion)
        }
    }
    
    //MARK: - User Account DeActivate
    func userAccountDeActivate(completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.userAccountDeActivate) { (result) in
            self.handleDecode(result: result, aliasName: "userAccountDeActivate", valueToDecode: completion)
        }
    }
    
    //MARK: - User Notification Preferences
    func userNotificationPreferences(completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.userNotificationPreferences) { (result) in
            self.handleDecode(result: result, aliasName: "userNotificationPreferences", valueToDecode: completion)
        }
    }
    
    //MARK: - Update Password
    func updatePassword(params: [String:Any], completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.updatePassword(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "updatePassword", valueToDecode: completion)
        }
    }
    
    //MARK: - Fatch Setting API
    func fatchSetting( completion:@escaping(Result<FatchSettingModel,Error>)->Void) {
        provider.request(.fatchSetting) { (result) in
            self.handleDecode(result: result, aliasName: "fatchSetting", valueToDecode: completion)
        }
    }
    
    //MARK: - Fatch User preference API
    func fatchUserPreference( completion:@escaping(Result<UserPreferencesModel,Error>)->Void) {
        provider.request(.fatchUserPreference) { (result) in
            self.handleDecode(result: result, aliasName: "fatchUserPreference", valueToDecode: completion)
        }
    }
    
    //MARK: - Update User preference API
    func updateUserPreference(params: [String:Any], completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.updateUserPreference(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "updateUserPreference", valueToDecode: completion)
        }
    }
    
    //MARK: - Job Listing API
    func jobListing( params: [String:Any],completion:@escaping(Result<JobListModel,Error>)->Void) {
        provider.request(.jobListing(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "jobListing", valueToDecode: completion)
        }
    }
    
    //MARK: - Job For Map Listing API
    func jobListingForMap( params: [String:Any],completion:@escaping(Result<JobListModel,Error>)->Void) {
        provider.request(.jobListingForMap(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "jobListing", valueToDecode: completion)
        }
    }
    
    //MARK: - Apply Job API
    func applyJob( params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.applyJob(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "applyJob", valueToDecode: completion)
        }
    }
    
    //MARK: - Home Feed API
    func homeFeed( params: [String:Any],completion:@escaping(Result<HomeFeedModel,Error>)->Void) {
        provider.request(.homeFeed(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "homeFeed", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Post Listing
    func getPostListing(params: [String:Any],completion:@escaping(Result<UserPostFeedModel,Error>)->Void) {
        provider.request(.getPostListing(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "getPostListing", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Post Details
    func getPostDetails(postId: Int,completion:@escaping(Result<AddPostFeedModel,Error>)->Void) {
        provider.request(.getPostDetails(postId: postId)) { (result) in
            self.handleDecode(result: result, aliasName: "getPostDetails", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Job Details
    func getJobDetails(jobId: Int,completion:@escaping(Result<JobDetais,Error>)->Void) {
        provider.request(.getJobDetails(jobId: jobId)) { (result) in
            self.handleDecode(result: result, aliasName: "getJobDetails", valueToDecode: completion)
        }
    }
    
    //MARK: - Add New Post
    func addNewPost(params: [String:Any],imageData: [Data],videoData:[Data],completion:@escaping(Result<AddPostFeedModel,Error>)->Void) {
        provider.request(.addNewPost(params: params, imageData: imageData,videoData:videoData)) { (result) in
            self.handleDecode(result: result, aliasName: "addNewPost", valueToDecode: completion)
        }
    }
    
    //MARK: - Update New Post
    func updateNewPost( params: [String:Any],imageData: [Data],postId:Int,videoData:[Data],completion:@escaping(Result<AddPostFeedModel,Error>)->Void) {
        provider.request(.updateNewPost(params: params, imageData: imageData,videoData:videoData, postId: postId)) { (result) in
            self.handleDecode(result: result, aliasName: "updateNewPost", valueToDecode: completion)
        }
    }
    
    //MARK: - Delete Post API
    func deletePostAPI( params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.deletePost(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "deletePostAPI", valueToDecode: completion)
        }
    }
    
    //MARK: - Post Like/Unlike API
    func postLikeUnlike( params: [String:Any],completion:@escaping(Result<PostLikesModel,Error>)->Void) {
        provider.request(.postLikeUnlike(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "postLikeUnlike", valueToDecode: completion)
        }
    }
    
    //MARK: - Job Like/Unlike API
    func jobLikeUnlike( params: [String:Any],completion:@escaping(Result<PostLikesModel,Error>)->Void) {
        provider.request(.jobLikeUnlike(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "jobLikeUnlike", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Users List
    func getUserList( params: [String:Any],completion:@escaping(Result<UsersListModel,Error>)->Void) {
        provider.request(.getUsersList(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "getUserList", valueToDecode: completion)
        }
    }
    
    //MARK: - Get User Video/Photo Lists
    func getUserMediaListing( params: [String:Any],completion:@escaping(Result<UserMediaDetailModel,Error>)->Void) {
        provider.request(.getUserMediaListing(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "getUserMediaListing", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Other User Video/Photo Lists
    func getOtherUserMediaListing( params: [String:Any],completion:@escaping(Result<UserMediaDetailModel,Error>)->Void) {
        provider.request(.getOtherUserMediaListing(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "getOtherUserMediaListing", valueToDecode: completion)
        }
    }
    
    //MARK: - Add Post Comment
    func addPostComment( params: [String:Any],completion:@escaping(Result<AddCommentModel,Error>)->Void) {
        provider.request(.addPostComment(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "addPostComment", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Post Comment
    func getPostComment( postId: Int,completion:@escaping(Result<AllCommentModel,Error>)->Void) {
        provider.request(.getPostCommentList(postId: postId)) { (result) in
            self.handleDecode(result: result, aliasName: "getPostCommentList", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Post Likes
    func getPostLikes( postId: Int,completion:@escaping(Result<AllLikesModel,Error>)->Void) {
        provider.request(.getPostLikesList(postId: postId)) { (result) in
            self.handleDecode(result: result, aliasName: "getPostLikesList", valueToDecode: completion)
        }
    }
    
    //MARK: - Post Comment Like or Unlike
    func postCommentLikeUnlike( params: [String:Any],completion:@escaping(Result<AddCommentModel,Error>)->Void) {
        provider.request(.commentLikeDislike(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "postCommentLikeUnlike", valueToDecode: completion)
        }
    }
    
    //MARK: - User Post Report
    func userPostReport( params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.userReport(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "userPostReport", valueToDecode: completion)
        }
    }
    
    //MARK: - Post in Remove Media
    func postInRemoveMedia(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.removePostMedia(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "postInRemoveMedia", valueToDecode: completion)
        }
    }
    
    //MARK: - Get All Notification
    func getAllNotification(params: [String:Any],completion:@escaping(Result<NotificationListModel,Error>)->Void) {
        provider.request(.getNotificaionList(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "getAllNotification", valueToDecode: completion)
        }
    }
    
    //MARK: - Remove Notification
    func removeNotification(reference_id: Int,completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.removeNotificaion(reference_id: reference_id)) { (result) in
            self.handleDecode(result: result, aliasName: "removeNotificaion", valueToDecode: completion)
        }
    }
    
    //MARK: - Trader Search List
    func traderSearchList(params: [String:Any],completion:@escaping(Result<UsersListModel,Error>)->Void) {
        provider.request(.traderSearch(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "traderSearchList", valueToDecode: completion)
        }
    }
    
    //MARK: - Get Connection List
    func getConnectionList(params: [String:Any],completion:@escaping(Result<UsersListModel,Error>)->Void) {
        provider.request(.getConnectionList(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "getConnectionList", valueToDecode: completion)
        }
    }
    
    //MARK: - Connection Accept or Rejected
    func connectionAcceptOrRejected(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.connectionAcceptOrReject(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "connectionAcceptOrRejected", valueToDecode: completion)
        }
    }
    
    //MARK: - Remove Connection
    func removeConnection(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.removeConnection(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "removeConnection", valueToDecode: completion)
        }
    }
    
    //MARK: - Add Connection
    func addConnection(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.addConnection(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "addConnection", valueToDecode: completion)
        }
    }
    
    //MARK: - WithDrow Job
    func withdrowJobs(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.withdrawJobs(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "withdrawJobs", valueToDecode: completion)
        }
    }
    
    //MARK: - Complated Job Rateus 
    func complatedJobRateus(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.complatedJobRateus(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "complatedJobRateus", valueToDecode: completion)
        }
    }
    
    //MARK: - Feedback For App
    func feedbackForApp(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.feedbackForApp(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "feedbackForApp", valueToDecode: completion)
        }
    }
    
    //MARK: - Mark Complated Job Rateus
    func markComplatedJob(jobId: Int,completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.markComplatedJob(jobId: jobId)) { (result) in
            self.handleDecode(result: result, aliasName: "markComplatedJob", valueToDecode: completion)
        }
    }
    
    
    //MARK: - Mark Extended Job Request
    func markExtendedJob(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.markExtendedJob(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "markExtendedJob", valueToDecode: completion)
        }
    }
    // Chat Module
    
    //MARK: - Auth End Point
    func authEndpoint(params: [String:Any],completion:@escaping(Result<AuthEndPointModel,Error>)->Void) {
        provider.request(.authEndpoint(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "authEndpoint", valueToDecode: completion)
        }
    }
    
    //MARK: - Set Active Status
    func setActiveStatus(params: [String:Any],completion:@escaping(Result<ActiveModel,Error>)->Void) {
        provider.request(.setActiveStatus(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "setActiveStatus", valueToDecode: completion)
        }
    }
    
    //MARK: - Set Online Status
    func setOnlineStatus(params: [String:Any],completion:@escaping(Result<OnlineStatusModel,Error>)->Void) {
        provider.request(.setOnlineStatus(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "setOnlineStatus", valueToDecode: completion)
        }
    }
    
    //MARK: - Send Message
    func sendMessage(params: [String:Any],file:Data, isVideo: Bool,completion:@escaping(Result<SendMessageModel,Error>)->Void) {
        provider.request(.sendMessage(params: params, file: file, isVideo: isVideo)) { (result) in
            self.handleDecode(result: result, aliasName: "sendMessage", valueToDecode: completion)
        }
    }
    
    //MARK: - Fetch Messages
    func fetchMessages(params: [String:Any],completion:@escaping(Result<FatchMessageModel,Error>)->Void) {
        provider.request(.fetchMessages(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "fetchMessages", valueToDecode: completion)
        }
    }
    
    //MARK: - Make Seen
    func makeSeen(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.makeSeen(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "makeSeen", valueToDecode: completion)
        }
    }
    
    //MARK: - Delete Conversation
    func deleteConversation(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.deleteConversation(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "deleteConversation", valueToDecode: completion)
        }
    }
    
    //MARK: - Delete Conversation
    func blockUser(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.connectionAcceptOrReject(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "blockUser", valueToDecode: completion)
        }
    }
    
    //MARK: - Delete Conversation
    func chatWithFriendUserList(params: [String:Any],completion:@escaping(Result<FatchMessageModel,Error>)->Void) {
        provider.request(.chatWithFriendUserList(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "chatWithFriendUserList", valueToDecode: completion)
        }
    }
    
    //MARK: - Set Endorsement
    func setEndorsement(params: [String:Any],completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.setEndorsement(params: params)) { (result) in
            self.handleDecode(result: result, aliasName: "setEndorsement", valueToDecode: completion)
        }
    }
    
    //MARK: - Notification Mark Read
    func notificationMarkRead(notificationId:Int,completion:@escaping(Result<SuccessModel,Error>)->Void) {
        provider.request(.notificationMarkRead(notificationId: notificationId)) { (result) in
            self.handleDecode(result: result, aliasName: "notificationMarkRead", valueToDecode: completion)
        }
    }
    
    //MARK: - Notification Mark Read
    func notificationMarkUnReadCounter(completion:@escaping(Result<NotificationCounterInfo,Error>)->Void) {
        provider.request(.notificationMarkUnReadCounter) { (result) in
            self.handleDecode(result: result, aliasName: "notificationMarkUnReadCounter", valueToDecode: completion)
        }
    }
    
    //MARK: - job Need To Complated
    func jobNeedToComplated(completion:@escaping(Result<JobDetais,Error>)->Void) {
        provider.request(.jobNeedToComplated) { (result) in
            self.handleDecode(result: result, aliasName: "jobNeedToComplated", valueToDecode: completion)
        }
    }
    
    
    //MARK: - Decode data
    func handleDecode<T>(result : Result<Moya.Response,MoyaError>, aliasName: String? = nil, valueToDecode : @escaping (Result<T,Error>)->Void) where T: Codable {
        switch result {
        case .success(let response):
            do{
                printAPILog(response: response)
                print("Status Code *****",response.statusCode)
                switch response.statusCode {
                case 200...299:
                    
                    let json = try JSONDecoder().decode(T.self, from: response.data)
                    valueToDecode(.success(json)).self
                    break
                case 300...400:
                    let jsonData = try JSONDecoder().decode(ErrorModel.self, from: response.data)
                    let data = handleError(data: jsonData)
                    valueToDecode(.failure(data))
                    break
                case 401:
                    tokenExperiedCloser?()
                    break
                case 402...599:
                    let jsonData = try JSONDecoder().decode(ErrorModel.self, from: response.data)
                    let data = handleError(data: jsonData)
                    valueToDecode(.failure(data))
                    break
                default:
                    break
                }
            } catch let error {
                Log("****JSON Parse Error: \(error)")
                let _: [String : Any] = ["status_code" : response.response?.statusCode ?? 0,
                                                  "error_msg" : error.localizedDescription]
//                trackLog.trackAPI(eventName: aliasName ?? "" ,param: eventPrams)
                valueToDecode(.failure(error))
            }
        case .failure(let error):
            valueToDecode(.failure(error))
            break
        }
    }

    //MARK: - Handles error
    func handleError(data : ErrorModel?) -> MoyaError {
        var errMessage = data?.message
        if errMessage == nil || errMessage == "" {
            errMessage = data?.message
        }
        let errror = NSError.init(domain: "FSI", code: 0, userInfo: [NSLocalizedDescriptionKey: errMessage ?? ""])
        let error = MoyaError.underlying(errror, nil)
        return error
    }

    //MARK: - Prints the API Log
    func printAPILog(response: Moya.Response) {
#if DEBUG
        let apiRequest = response.request

        print("\n*------- RESPONSE -------*")
        var logMessage: String = ""
        logMessage.append("URL: \(apiRequest?.url?.absoluteString ?? "") \nSTATUS CODE: \(response.statusCode) \n")

        if let httpHeaders = apiRequest?.allHTTPHeaderFields {
            var headerLog = ""
            for header in httpHeaders {
                headerLog.append("\n  \(header.key): \(header.value)")
            }
            logMessage.append("Request HEADERS: \(headerLog) \n")
        }

        if let data = apiRequest?.httpBody, let body = String(data: data, encoding: .utf8) {
            let formattedBody = body.removingPercentEncoding ?? body
            logMessage.append("Request BODY: \(formattedBody) \n")
        }

        if let body = String(data: response.data, encoding: .utf8) {
            let formattedBody = body.removingPercentEncoding ?? body
            logMessage.append("Response BODY: \(formattedBody) \n")
        }

        if let headers = response.response?.allHeaderFields {
            var headerLog = ""
            for header in headers {
                headerLog.append("\n  \(header.key): \(header.value)")
            }
            logMessage.append("Response Cookies: \(headerLog)")
        }
        print(logMessage)
#endif
    }

    //MARK: - Shows the session expired alert
    private func showSessionExpired() {
        //Get top view-controller to present alert
//        if let topVC = UIApplication.topViewController(){
//            //To Check UIAlertController is already presented or not
//            if !topVC.isKind(of: SessionExpiredViewController.self) {
//                topVC.navigationController?.presentInCurrentContext(viewController: topVC.loadViewController(Storyboard: .setting, ViewController: .sessionExpiredViewController), animated: false)
//            }
//        }
    }
}

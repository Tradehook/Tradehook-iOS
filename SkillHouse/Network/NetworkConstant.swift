

import Foundation
import Moya
import Alamofire
import UIKit

/// APIUrl class provides API url details
struct APIUrl {
    
    static var baseUrl: String {
        return serverDomian
    }
    
    /// Trade hook Server Domain
    static var serverDomian: String {
//        return "https://shrirammandirteerth.com"
        return "https://tradehook.com.au"
    }
    
}

/// API enums
enum API {
    
    // MARK: - Login & Register
    case login(params : [String : Any])
    case logout
    case register(params : [String : Any])
    case updateUserDeviceInfo(params : [String : Any])
    case userProfileEdit(params : [String : Any],imageData : Data,isEditProfile :Bool,experienceCertificate:[Data])
    case forgetPasswordOTPRequest(params : [String : Any])
    case otpVerify(params : [String : Any])
    case emailOTPVerify(params : [String : Any])
    case forgetpassword(params : [String : Any])
    case updatePassword(params : [String : Any])
    case getUsersList(params : [String : Any])
    case jobNeedToComplated
    
    case fatchSetting
    case fatchUserPreference
    case updateUserPreference(params : [String : Any])
    case userProfileImageUpload(imageData : Data)
    case getUserProfile(params : [String : Any])
    
    case getNotificaionList(params : [String : Any])
    case removeNotificaion(reference_id : Int)
    
    case jobListing(params : [String : Any])
    case jobListingForMap(params : [String : Any])
    case homeFeed(params : [String : Any])
    case applyJob(params : [String : Any])
    
    case addPostComment(params : [String : Any])
    case commentLikeDislike(params : [String : Any])
    case getPostCommentList(postId : Int)
    case getPostLikesList(postId : Int)
    case userReport(params: [String:Any])
    case userAccountDeActivate
    case userNotificationPreferences
    case notificationMarkRead(notificationId: Int)
    case notificationMarkUnReadCounter
    
    case getPostListing(params : [String : Any])
    case getUserMediaListing(params : [String : Any])
    case getOtherUserMediaListing(params : [String : Any])
    case addNewPost(params : [String : Any],imageData : [Data],videoData : [Data])
    case updateNewPost(params : [String : Any],imageData : [Data],videoData : [Data],postId: Int)
    case removePostMedia(params : [String : Any])
    case deletePost(params : [String : Any])
    case postLikeUnlike(params : [String : Any])
    case jobLikeUnlike(params : [String : Any])
    case getPostDetails(postId: Int)
    case getJobDetails(jobId: Int)
    case withdrawJobs(params: [String : Any])
    case complatedJobRateus(params: [String : Any])
    case feedbackForApp(params: [String : Any])
    case markComplatedJob(jobId: Int)
    case markExtendedJob(params : [String : Any])
    case setEndorsement(params: [String : Any])
    
    case getConnectionList(params : [String : Any])
    case traderSearch(params : [String : Any])
    case connectionAcceptOrReject(params : [String : Any])
    case removeConnection(params : [String : Any])
    case addConnection(params : [String : Any])
    
    // Chat Details
    case authEndpoint(params : [String : Any])
    case setActiveStatus(params : [String : Any])
    case setOnlineStatus(params : [String : Any])
    case sendMessage(params : [String : Any],file:Data,isVideo:Bool)
    case fetchMessages(params : [String : Any])
    case chatWithFriendUserList(params : [String : Any])
    case deleteConversation(params : [String : Any])
    case makeSeen(params : [String : Any])
    case blockUser(params : [String : Any])
}

//MARK: - TargetType
/// Manage header parameter
extension API : TargetType {
    var baseURL: URL {
        return URL(string: APIUrl.baseUrl)!
    }
    
    /// Header parameter
    var headers: [String : String]? {
        switch self {
        case .updateUserDeviceInfo,.logout,.fatchUserPreference,.userProfileEdit,.userProfileImageUpload,.forgetPasswordOTPRequest,.otpVerify,.forgetpassword,.updatePassword, .updateUserPreference, .emailOTPVerify,.getUserProfile,.jobListingForMap,.jobListing,.homeFeed,.getPostListing,.addNewPost,.updateNewPost,.applyJob,.getUsersList,.getUserMediaListing,.getOtherUserMediaListing,.deletePost,.getPostDetails,.postLikeUnlike,.jobLikeUnlike,.addPostComment,.commentLikeDislike,.getPostCommentList,.getPostLikesList,.userReport,.userAccountDeActivate,.userNotificationPreferences,.notificationMarkRead,.notificationMarkUnReadCounter,.removePostMedia,.getNotificaionList,.removeNotificaion,.getConnectionList,.connectionAcceptOrReject,.removeConnection,.addConnection,.traderSearch,.withdrawJobs,.complatedJobRateus,.feedbackForApp,.markComplatedJob,.markExtendedJob,.authEndpoint,.sendMessage,.fetchMessages,.makeSeen,.deleteConversation,.blockUser,.getJobDetails,.setActiveStatus,.setEndorsement,.setOnlineStatus,.jobNeedToComplated:
            return ["X-Requested-With": "XMLHttpRequest","Content-Type":"application/json","Authorization": "Bearer " + (UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.token ?? "")]
        case .chatWithFriendUserList:
            return ["Content-Type":"application/json","Authorization": "Bearer " + (UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.token ?? "")]
        case .register,.login,.fatchSetting:
            return ["Content-Type":"application/json"]
        }
        
    }
    /// End points
    var path: String {
        switch self {
            //MARK: - Login
        case .login:
            return "/api/v1/user/login"
        case .logout:
            return "/api/v1/user/logout"
        case .register:
            return "/api/v1/user/register-new"
//            return "/api/v1/user/register"
        case .updateUserDeviceInfo:
            return "/api/v1/user/update-device-token"
        case .userProfileEdit:
//            return "/api/v1/profile/edit"
            return "/api/v1/profile/update-new"
//            return "/api/v1/profile/update"
        case .userProfileImageUpload:
            return "/api/v1/user/profile-image"
        case .forgetPasswordOTPRequest:
            return "/api/v1/user/request/forgot-otp"
        case .forgetpassword:
            return "/api/v1/user/set-new-password"
        case .updatePassword:
            return "/api/v1/password/update"
        case .otpVerify:
            return "/api/v1/user/verify/forgot-otp"
        case .emailOTPVerify:
            return "/api/v1/email/otp-verify"
        case .getUsersList:
            return "/api/v1/user/search"
        case .jobNeedToComplated:
            return "/api/v1/trader/job-need-to-complete"
            
        case .fatchSetting:
            return "/api/v1/settings"
        case .fatchUserPreference:
            return "/api/v1/user/get-preferences"
        case .updateUserPreference:
            return "/api/v1/user/set-preferences"
        case .getUserProfile:
            return "/api/v1/user/profile"
        case .getNotificaionList:
            return "/api/v1/notification/listing"
        case .removeNotificaion(let reference_id):
            return "/api/v1/notification/delete/\(reference_id)"
            
        case .jobListing:
            return "/api/v1/trader/jobs"
        case .jobListingForMap:
            return "/api/v1/job/listing"
        case .homeFeed:
            return "/api/v1/home/feeds"
        case .applyJob:
            return "/api/v1/job/apply"
            
        case .addPostComment:
            return "/api/v1/post/comment/add"
        case .commentLikeDislike:
            return "/api/v1/comment/like-dislike"
        case .getPostCommentList(let postId):
            return "/api/v1/post/comments/\(postId)"
        case .getPostLikesList(let postId):
            return "/api/v1/post/likes/\(postId)"
        case .userReport:
            return "/api/v1/user/report"
        case .userAccountDeActivate:
            return "/api/v1/account/deactivate"
        case .userNotificationPreferences:
            return "/api/v1/notification/setting"
        case .setEndorsement:
            return "/api/v1/post/endorsement/status"
        case .notificationMarkRead(let notificationId):
            return "/api/v1/notification/read/\(notificationId)"
        case .notificationMarkUnReadCounter:
            return "/api/v1/notification/unreads"
            
        case .getPostListing:
            return "/api/v1/post/listing"
        case .getUserMediaListing:
            return "/api/v1/post/get-media"
        case .getOtherUserMediaListing:
            return "/api/v1/post/get-media"
            
        case .addNewPost:
            return "/api/v1/post/add"
        case .updateNewPost(_,_,_,let postId):
            return "/api/v1/post/update/\(postId)"
         case .removePostMedia:
            return "/api/v1/post/media/delete"
        case .deletePost:
            return "/api/v1/post/delete"
        case .postLikeUnlike:
            return "/api/v1/post/like-dislike"
        case .jobLikeUnlike:
            return "/api/v1/job/like-dislike"
        case .getPostDetails(let postId):
            return "/api/v1/post/view/\(postId)"
        case .getJobDetails(let jobId):
            return "/api/v1/job/view/\(jobId)"
        case .withdrawJobs:
            return "/api/v1/job/withdraw"
        case .complatedJobRateus:
            return "/api/v1/job/review"
        case .feedbackForApp:
            return "/api/v1/feedback/feedback_survey_save"
        case .markComplatedJob(let jobId):
            return "/api/v1/job/completed/\(jobId)"
        case .markExtendedJob:
            return "/api/v1/job/extend-date"
        case .getConnectionList:
            return "/api/v1/connection/listing"
        case .traderSearch:
            return "/api/v1/search/traders"
        case .connectionAcceptOrReject:
            return "/api/v1/connection/action"
        case .removeConnection:
            return "/api/v1/connection/remove"
        case .addConnection:
            return "/api/v1/connection/add"
            
            // Chat Details
        case .authEndpoint:
            return "/messages/api/chat/auth"
        case .setActiveStatus:
            return "/messages/api/setActiveStatus"
        case .setOnlineStatus:
            return "/api/v1/user/online-status"
        case .sendMessage:
            return "/messages/api/sendMessage"
        case .fetchMessages:
            return "/messages/api/fetchMessages"
        case .makeSeen:
            return "/messages/api/makeSeen"
        case .deleteConversation:
            return "/messages/api/deleteConversation"
        case .blockUser:
            return "/messages/api/deleteConversation"
        case .chatWithFriendUserList:
            return "/messages/api/getContacts"
        }
    }
    
    /// API method types
    var method: Moya.Method {
        switch self {
        case .login,.register,.updateUserDeviceInfo,.userProfileEdit,.userProfileImageUpload,.forgetPasswordOTPRequest ,.otpVerify,.forgetpassword,.updatePassword, .updateUserPreference,.emailOTPVerify,.addNewPost,.updateNewPost,.applyJob,.getUserMediaListing,.getOtherUserMediaListing,.deletePost,.postLikeUnlike,.jobLikeUnlike,.addPostComment,.commentLikeDislike,.userReport,.removePostMedia,.connectionAcceptOrReject,.removeConnection,.addConnection,.markExtendedJob,.withdrawJobs,.complatedJobRateus,.feedbackForApp,.authEndpoint,.sendMessage,.fetchMessages,.makeSeen,.deleteConversation,.blockUser,.setActiveStatus,.setEndorsement,.setOnlineStatus:
            return .post
        case .logout ,.fatchSetting, .fatchUserPreference, .getUserProfile,.jobListing,.getPostListing,.homeFeed,.getUsersList,.getPostDetails,.getPostCommentList,.getPostLikesList,.userAccountDeActivate,.userNotificationPreferences,.getNotificaionList,.removeNotificaion,.getConnectionList,.traderSearch,.markComplatedJob,.chatWithFriendUserList,.jobListingForMap,.getJobDetails,.notificationMarkRead,.notificationMarkUnReadCounter,.jobNeedToComplated:
            return .get
        }
    }
    
    /// Request types
    var task: Task {
        switch self {
            //MARK: - Login & Logout
        case .login(let param):
            return .requestData(param.toJsonData())
        case .register(let param):
            return .requestData(param.toJsonData())
        case .updateUserDeviceInfo(let param):
            return .requestData(param.toJsonData())
        case .userProfileEdit(let param,let traderLicence,_,let experienceCertificate):
            var multiData: [Moya.MultipartFormData] = []
            var apiParam : [String : Any] = param
            
            if traderLicence.isEmpty == false {
                if getDataType(data: traderLicence) == "PDF" {
                    multiData.append( MultipartFormData(provider: .data(traderLicence), name: "trader_licence", fileName: "trader_licence.pdf", mimeType: "trader_licence/pdf"))
                } else {
                    multiData.append( MultipartFormData(provider: .data(traderLicence), name: "trader_licence", fileName: "trader_licence.jpg", mimeType: "trader_licence/jpeg"))
                }
               
            } else {
                apiParam["trader_licence"] = ""
            }
//            else if experienceCertificate.isEmpty == false {
//                if getDataType(data: traderLicence) == "PDF" {
//                    multiData.append(MultipartFormData(provider: .data(experienceCertificate), name: "experience_certificate", fileName: "experience_certificate.pdf", mimeType: "experience_certificate/pdf"))
//                } else {
//                    multiData.append(MultipartFormData(provider: .data(experienceCertificate), name: "experience_certificate", fileName: "experience_certificate.jpg", mimeType: "experience_certificate/jpeg"))
//                }
//            }
             if !experienceCertificate.isEmpty {
                for (index, experienceImageData) in experienceCertificate.enumerated() {
                    let keyName = "new_experience_certificate[]"

                    if getDataType(data: experienceImageData) == "PDF" {
                        multiData.append(
                            MultipartFormData(
                                provider: .data(experienceImageData),
                                name: keyName, // Using experience_certificate[] as the key
                                fileName: "experience_certificate_\(index).pdf",
                                mimeType: "application/pdf"
                            )
                        )
                    } else {
                        multiData.append(
                            MultipartFormData(
                                provider: .data(experienceImageData),
                                name: keyName, // Using experience_certificate[] as the key
                                fileName: "experience_certificate_\(index).jpg",
                                mimeType: "image/jpeg"
                            )
                        )
                    }
                }
            } else {
                apiParam["new_experience_certificate"] = ""
            }
            
//            if traderLicence.isEmpty == true && experienceCertificate.isEmpty == true {
            if traderLicence.isEmpty == true && experienceCertificate.count <= 0 {
//                var apiParam : [String : Any] = param
//                apiParam["new_experience_certificate[]"] = ""
//                return .requestData(apiParam.toJsonData())
                return .requestData(apiParam.toJsonData())
            } else {
                return .uploadCompositeMultipart(multiData, urlParameters: apiParam)
            }
        case .forgetPasswordOTPRequest(let param):
            return .requestData(param.toJsonData())
        case .otpVerify(let param):
            return .requestData(param.toJsonData())
        case .emailOTPVerify(let param):
            return .requestData(param.toJsonData())
        case .forgetpassword(let param):
            return .requestData(param.toJsonData())
        case .userAccountDeActivate:
            return .requestPlain
        case .userNotificationPreferences:
            return .requestPlain
        case .updatePassword(let param):
            return .requestData(param.toJsonData())
        case .fatchSetting:
            return .requestPlain
        case .fatchUserPreference:
            return .requestPlain
        case .updateUserPreference(let param):
            return .requestData(param.toJsonData())
        case .getUserProfile(let param):
            if param.isEmpty == false {
                return .requestParameters(parameters: param, encoding: URLEncoding.default)
            } else {
                return .requestPlain
            }
        case .userProfileImageUpload(let imageData):
            let multipartData = MultipartFormData(provider: .data(imageData), name: "image", fileName: "profile-image.jpg", mimeType: "image/jpeg")
            return .uploadMultipart([multipartData])
        case .logout:
            return .requestPlain
        case .getUsersList(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .jobNeedToComplated:
            return .requestPlain
            
        case .jobListing(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .jobListingForMap(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .homeFeed(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .applyJob(let param):
            return .requestData(param.toJsonData())
        case .getNotificaionList(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .removeNotificaion:
            return .requestPlain
        case .notificationMarkRead:
            return .requestPlain
        case .notificationMarkUnReadCounter:
            return .requestPlain
            
        case .getPostListing(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .getUserMediaListing(let param):
            return .requestData(param.toJsonData())
        case .getOtherUserMediaListing(let param):
            return .requestData(param.toJsonData())
            
        case .addPostComment(let param):
            return .requestData(param.toJsonData())
        case .commentLikeDislike(let param):
            return .requestData(param.toJsonData())
        case .removePostMedia(let param):
            return .requestData(param.toJsonData())
        case .getPostCommentList:
            return .requestPlain
        case .getPostLikesList:
            return .requestPlain
        case .userReport(let param):
            return .requestData(param.toJsonData())
            
        case .addNewPost(let param,let imagesData,let videosData):
            if imagesData.isEmpty && videosData.isEmpty {
                return .requestData(param.toJsonData())
            } else {
                var multiData: [Moya.MultipartFormData] = []
                for imageData in imagesData {
                    let multipartData = Moya.MultipartFormData(provider: .data(imageData),
                                                               name: "image[]",  // Name of the field
                                                               fileName: "image\(UUID().uuidString).jpg",  // Unique file name
                                                               mimeType: "image/jpeg")  // MIME type
                    
                    // Append the Moya.MultipartFormData to the multiData array
                    multiData.append(multipartData)
                }
                
                for videoData in videosData {
                    let multipartData = Moya.MultipartFormData(provider: .data(videoData),
                                                               name: "video",  // Name of the field
                                                               fileName: "video\(UUID().uuidString).mp4",  // Unique file name
                                                               mimeType: "video/mp4")  // MIME type
                    
                    // Append the Moya.MultipartFormData to the multiData array
                    multiData.append(multipartData)
                }
                
                return .uploadCompositeMultipart(multiData, urlParameters: param)
            }
        case .updateNewPost(let param,let imagesData,let videosData,_):
            
            if imagesData.isEmpty && videosData.isEmpty {
                return .requestData(param.toJsonData())
            } else {
                var multiData: [Moya.MultipartFormData] = []
                for imageData in imagesData {
                    let multipartData = Moya.MultipartFormData(provider: .data(imageData),
                                                               name: "image[]",  // Name of the field
                                                               fileName: "image\(UUID().uuidString).jpg",  // Unique file name
                                                               mimeType: "image/jpeg")  // MIME type
                    
                    // Append the Moya.MultipartFormData to the multiData array
                    multiData.append(multipartData)
                }
                
                for videoData in videosData {
                    let multipartData = Moya.MultipartFormData(provider: .data(videoData),
                                                               name: "video",  // Name of the field
                                                               fileName: "video\(UUID().uuidString).mp4",  // Unique file name
                                                               mimeType: "video/mp4")  // MIME type
                    
                    // Append the Moya.MultipartFormData to the multiData array
                    multiData.append(multipartData)
                }
                
                return .uploadCompositeMultipart(multiData, urlParameters: param)
            }
        case .deletePost(let param):
            return .requestData(param.toJsonData())
        case .postLikeUnlike(let param):
            return .requestData(param.toJsonData())
        case .jobLikeUnlike(let param):
            return .requestData(param.toJsonData())
        case .getPostDetails:
            return .requestPlain
        case .getJobDetails:
            return .requestPlain
        case .withdrawJobs(let param):
            return .requestData(param.toJsonData())
        case .complatedJobRateus(let param):
            return .requestData(param.toJsonData())
        case .feedbackForApp(let param):
            return .requestData(param.toJsonData())
        case .markComplatedJob(let param):
            return .requestPlain
        case .markExtendedJob(let param):
            return .requestData(param.toJsonData())
        case .setEndorsement(let param):
            return .requestData(param.toJsonData())
            
        case .getConnectionList(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .traderSearch(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        case .connectionAcceptOrReject(let param):
            return .requestData(param.toJsonData())
        case .removeConnection(let param):
            return .requestData(param.toJsonData())
        case .addConnection(let param):
            return .requestData(param.toJsonData())
            
            // Chat APIs
        case .authEndpoint(let param):
            return .requestParameters(parameters: param, encoding: JSONEncoding.default)
        case .setActiveStatus(let param):
            return .requestParameters(parameters: param, encoding: JSONEncoding.default)
        case .setOnlineStatus(let param):
            return .requestParameters(parameters: param, encoding: JSONEncoding.default)
        case .sendMessage(let param, let file,let isVideo):
            var multiData: [Moya.MultipartFormData] = []
            if file.isEmpty == false {
                if isVideo == true {
                    multiData.append(MultipartFormData(provider: .data(file), name: "file", fileName: "file\(UUID().uuidString).mp4", mimeType: "video/mp4"))
                } else {
                    multiData.append(MultipartFormData(provider: .data(file), name: "file", fileName: "file\(UUID().uuidString).jpg", mimeType: "file/jpeg"))
                }
                return .uploadCompositeMultipart(multiData, urlParameters: param)
            } else {
                return .requestData(param.toJsonData())
            }
        case .fetchMessages(let param):
            return .requestParameters(parameters: param, encoding: JSONEncoding.default)
        case .makeSeen(let param):
            return .requestParameters(parameters: param, encoding: JSONEncoding.default)
        case .deleteConversation(let param):
            return .requestParameters(parameters: param, encoding: JSONEncoding.default)
        case .blockUser(let param):
            return .requestParameters(parameters: param, encoding: JSONEncoding.default)
        case .chatWithFriendUserList(let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)
        }
    }
}

//MARK: - Extension of Dictionary
/// Dictionary extension to add util method for Network functions
extension Dictionary where Key == String, Value == Any {
    
    func castToObject<T: Decodable>() -> T? {
        let json = try? JSONSerialization.data(withJSONObject: self)
        return json == nil ? nil : try? JSONDecoder().decode(T.self, from: json!)
    }
    
    /// Create Data object from dictionary
    func toJsonData() -> Data {
        var data = Data()
        do {
            data =  try JSONSerialization.data(withJSONObject: self, options: [])
        } catch  { }
        return data
    }
    
    //    func toJsonString() -> String {
    //
    //        guard let jsonString = String(data: jsonData, encoding: .utf8) else {
    //             print("Something is wrong while converting JSON data to JSON string.")
    //             return nil
    //          }
    //    }
    
    var jsonData: Data? {
        return try? JSONSerialization.data(withJSONObject: self, options: [])
    }
    
    func toJSONString() -> String? {
        if let jsonData = jsonData {
            let jsonString = String(data: jsonData, encoding: .utf8)
            return jsonString
        }
        return nil
    }
}

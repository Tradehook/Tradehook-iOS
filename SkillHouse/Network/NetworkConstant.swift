

import Foundation
import Moya
import Alamofire
import UIKit

/// APIUrl class provides API url details
struct APIUrl {
    /// Base Url for the FSI server

    
    
    private static let infoDict: [String: Any] = {
        guard let dict = Bundle.main.infoDictionary else {
            fatalError("plist is not found")
        }
        return dict
    }()
    
    static let rootURL: String = {
        guard let urlString = infoDict["BASE_URL"] as? String else {
            fatalError("Root_URL is not found")
        }
        return urlString
    }()
    
    static var baseUrl: String {
        return "https://\(rootURL)\(serverDomian)"
    }
    
    /// FSI Server Domain
    static var serverDomian: String {
        return "/api/v1"
    }
    
}

/// API enums
enum API {
    
    // MARK: - Login & Register
    case login(params : [String : Any])
    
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
        case .login:
            return ["fsi-platform":"technician-ios","Content-Type":"application/json","Authorization": "Bearer " + ""]
            //        case .signup:
            //            return ["Content-Type":"multipart/form-data"]
        }
        
    }
    /// End points
    var path: String {
        switch self {
            //MARK: - Login
        case .login:
            return "auth/login"
        }
    }
    
    /// API method types
    var method: Moya.Method {
        switch self {
        case .login :
            return .post
        }
    }
    
    /// Request types
    var task: Task {
        switch self {
            //MARK: - Login & Logout
        case .login(let param):
            return .requestData(param.toJsonData())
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

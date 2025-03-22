//
//  LoginViewModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 01/10/24.
//

import Foundation

class LoginViewModule{
    
    //MARK: - Variables
    static let shared = LoginViewModule()
    var loginModel = LoginModel()
    var userRegister = LoginModel()
    var userModel = UserModel()
    var photoUploadModel = ProfilePhotoUploadModel()
    var fetchSettingDetails = FatchSettingModel()
    var allUserDetails = UsersListModel()
    
    var pageId = 1
    var pageLimit = 10
    var thisAPILastPage:Bool = false
    
    init() {
        
    }
    
    func clearData() {
        self.pageId = 1
        thisAPILastPage = false
        allUserDetails = UsersListModel()
    }
    
    //MARK: - User Login API
    func userLogin(params: [String: Any], completion: @escaping ( LoginModel? ,String? , String?) -> Void) {
        NetworkManager.share.requestLogin(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.loginModel = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - UpdateUserDeviceInfo API
    func updateUserDeviceInfo(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.updateUserDeviceInfo(params: params) { (response) in
            switch response {
            case .success(let response) :
//                self.loginModel = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User Logout API
    func userLogout( completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.requestLogout { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User Register API
    func userRegister(params: [String: Any], completion: @escaping ( LoginModel? ,String? , String?) -> Void) {
        NetworkManager.share.requestRegister(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.userRegister = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User Edit API
    func userProfileEdit(params: [String: Any],imageData: Data,isEditProfile:Bool,experienceCertificate:[Data], completion: @escaping ( UserModel? ,String? , String?) -> Void) {
        NetworkManager.share.userProfileEdit(params: params,imageData: imageData,isEditProfile: isEditProfile, experienceCertificate: experienceCertificate) { (response) in
            switch response {
            case .success(let response) :
                self.userModel = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get User Profile API
    func getUserProfile(params: [String:Any] = [String:Any](),completion: @escaping ( UserModel? ,String? , String?) -> Void) {
        NetworkManager.share.getUserProfile(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.userModel = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User Profile Photo Upload API
    func userProfilePhotoUpload(imageData: Data, completion: @escaping ( ProfilePhotoUploadModel? ,String? , String?) -> Void) {
        NetworkManager.share.userProfilePhotoUpload(imageData: imageData) { (response) in
            switch response {
            case .success(let response) :
                self.photoUploadModel = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Forget Password OTP Request API
    func forgetPasswordOTPRequest(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.forgetPasswordOTPRequest(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Forget Password API
    func otpVerfiy(params: [String: Any], completion: @escaping ( UserModel? ,String? , String?) -> Void) {
        NetworkManager.share.otpVerify(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Forget Password API
    func emailOTPVerify(params: [String: Any], completion: @escaping ( UserModel? ,String? , String?) -> Void) {
        NetworkManager.share.emailOTPVerify(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Forget Password API
    func forgetpassword(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.forgetpassword(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Update Password API
    func updatepassword(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.updatePassword(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User DeActivate Account
    func userAccountDeActivate(completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.userAccountDeActivate() { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - User Notification Preferences
    func userNotificationPreferences(completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.userNotificationPreferences() { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Fatch Setting API
    func fatchSetting(completion: @escaping ( FatchSettingModel? ,String? , String?) -> Void) {
        NetworkManager.share.fatchSetting { (response) in
            switch response {
            case .success(let response) :
                self.fetchSettingDetails = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Fatch User preference API
    func fatchUserPreference(completion: @escaping ( UserPreferencesModel? ,String? , String?) -> Void) {
        NetworkManager.share.fatchUserPreference { (response) in
            switch response {
            case .success(let response) :
//                self.fetchSettingDetails = response
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Update User Preference API
    func updateUserPreference(params: [String: Any], completion: @escaping ( SuccessModel? ,String? , String?) -> Void) {
        NetworkManager.share.updateUserPreference(params: params) { (response) in
            switch response {
            case .success(let response) :
                completion(response ,"","")
            case .failure(let err) :
                completion(nil, err.localizedDescription, "")
            }
        }
    }
    
    //MARK: - Get Users List API
    func getUserList(params: [String: Any],completion: @escaping ( UsersListModel? ,String? , String?) -> Void) {
        NetworkManager.share.getUserList(params: params) { (response) in
            switch response {
            case .success(let response) :
                self.thisAPILastPage = response.data?.count != self.pageLimit ? true : false
//                self.allUserDetails = response
                if self.pageId == 1 {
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
}

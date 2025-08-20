//
//  LoginModel.swift
//  FSI
//
//  Created by Jaykumar on 24/11/23.
//

import Foundation

//MARK: - User Login Info Model
struct LoginModel : Codable {
    var status : Bool?
    var message : String?
    var data : UserDetails?
}

struct UserDetails: Codable {
    var id: Int?
    var first_name: String?
    var last_name: String?
    var email: String?
    var mobile: String?
    var address: String?
    var abn_acn: String?
    var skill_id: FatchSettingSubInfo?
    var badge_id: FatchSettingSubInfo?
    var trader_licence: String?
    var experience_certificate: String?
    var new_experience_certificate: [ExperienceCertificateInfo?]
    var profile_picture: String?
    var status: Int?
    var token: String?
    var token_type: String?
    var expires_at: String?
    var notification_status: Int?
    var isFeedbackSurvey: Bool?
    var postal_code: String?
}


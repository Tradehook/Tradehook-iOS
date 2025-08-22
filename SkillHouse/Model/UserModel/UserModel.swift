//
//  UserModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 03/10/24.
//

import Foundation

//MARK: - User Login Info Model
struct UserModel : Codable {
    var status : Bool?
    var message : String?
    var data : UserModelInfo?
}

struct UserModelInfo: Codable {
    var first_name: String?
    var id: Int?
    var last_name: String?
    var email: String?
    var mobile: String?
    var address: String?
    var is_online: Bool?
    var is_logged_in: Bool?
    var abn_acn: String?
    var skill_id: FatchSettingSubInfo?
    var badge_id: FatchSettingSubInfo?
    var profile_picture: String?
    var post_count: Int?
    var connect_count: Int?
    var over_all_rating: String?
    var trader_licence: String?
    var experience_certificate: String?
    var new_experience_certificate: [ExperienceCertificateInfo?]
    var token: String?
    var status: Int?
    var notification_status: Int?
    var is_request_sent: Bool?
    var is_friend: Bool?
    var isFeedbackSurvey: Bool?
    var postal_code: String?
}

struct ExperienceCertificateInfo : Codable {
    var id: Int?
    var user_id: Int?
    var path: String?
}

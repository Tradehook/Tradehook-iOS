//
//  UsersListModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 17/10/24.
//

import Foundation

//MARK: - Users List Model
struct UsersListModel : Codable {
    var status : Bool?
    var message : String?
    var data : [UsersListInfo]?
}

struct UsersListInfo : Codable {
    var id: Int?
    var user_type: Int?
    var first_name: String?
    var last_name: String?
    var agency_name: String?
    var email: String?
    var mobile: String?
    var address: String?
    var abn_acn: String?
    var is_online: Bool?
    var is_logged_in: Bool?
    var over_all_rating: String?
    var logo: String?
    var is_request_sent: Bool?
    var profile_picture: String?
    var skill_id: FatchSettingSubInfo?
    var is_friend: Bool?
    
}

// Post Like Models
struct PostLikesModel: Codable {
    var status: Bool?
    var message: String?
    var data: PostLikeDetailsModel?
}

struct PostLikeDetailsModel: Codable {
    var post_id: Int?
    var type: Int?
    var user_id: Int?
    var updated_at: String?
    var created_at: String?
    var id: Int?
}

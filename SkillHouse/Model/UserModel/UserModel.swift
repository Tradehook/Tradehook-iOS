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
    var last_name: String?
    var email: String?
    var mobile: String?
    var address: String?
    var abn_acn: String?
    var skill_category_id: Int?
    var badge_id: Int?
    var profile_picture: String?
    var trader_licence: String?
    var token: String?
}

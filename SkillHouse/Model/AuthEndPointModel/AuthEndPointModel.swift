//
//  AuthEndPointModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 11/12/24.
//

import Foundation

//MARK: - Auth End Point Model
struct AuthEndPointModel : Codable {
    var auth: String?
    var shared_secret: String?
    var channel_data : ChannelData?
}

struct ChannelData: Codable {
    var user_id: Int?
//    var user_info: UserInfoForEndpoint?
}

struct UserInfoForEndpoint: Codable {
    var name: Name?
}

struct Name: Codable {
    var name: String?
}

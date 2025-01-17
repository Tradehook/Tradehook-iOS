//
//  FatchMessageModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 10/12/24.
//

import Foundation

//MARK: - Fatch  Model
struct FatchMessageModel : Codable {
    var status: Bool?
    var message: String?
    var data : [FatchMessagesDetail]?
    var meta: MetaInfo?
}

//MARK: - Send Message Model
struct SendMessageModel : Codable {
    var status: Bool?
    var message: String?
    var data : FatchMessagesDetail?
}

struct MetaInfo : Codable {
    var total: Int?
}

struct FatchMessagesDetail: Codable {
    var id: String?
    var from_id: Int?
    var to_id: Int?
    var body: String?
    var attachment: String?
    var hasAttachment: Bool?
    var isSeen: Bool?
    var updated_at: String?
    var created_at: String?
    var isSender: Bool?
    var timeAgo: String?
    var unread_count: Int?
    var is_online: Bool?
    var is_logged_in: Bool?
    var from_user: UserInfoModel?
    var to_user: UserInfoModel?
}

struct UserInfoModel: Codable {
    var id: Int?
    var name: String?
    var profile_picture: String?
}

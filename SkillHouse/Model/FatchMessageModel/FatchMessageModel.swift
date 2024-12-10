//
//  FatchMessageModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 10/12/24.
//

import Foundation

//MARK: - Fatch Setting Model
struct FatchMessageModel : Codable {
    var status: Bool?
    var total : Int?
    var last_page : Int?
    var last_message_id : String?
    var messages : [FatchMessagesDetail]?
}

struct FatchMessagesDetail: Codable {
    var id: String?
    var from_id: Int?
    var to_id: Int?
    var body: String?
    var attachment: String?
    var seen: Int?
    var updated_at: String?
    var created_at: String?
}


//
//  NotificationListModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 25/10/24.
//

import Foundation

//MARK: - User Login Info Model
struct NotificationListModel : Codable {
    var status : Bool?
    var message : String?
    var data : [NotificationInfo]?
}

struct NotificationInfo: Codable {
    var message: String?
    var id: Int?
    var title: String?
    var time: String?
    var data: NotificationPayloadDetails?
}

struct NotificationPayloadDetails : Codable {
    var type: String?
    var id: Int?
}

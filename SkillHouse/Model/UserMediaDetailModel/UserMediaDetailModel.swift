//
//  UserMediaDetailModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 17/10/24.
//

import Foundation

//MARK: - User Media Details Model
struct UserMediaDetailModel : Codable {
    var status : Bool?
    var message : String?
    var data : [UserMediaInfo]?
    var meta : PaginationInfo?
}

struct UserMediaInfo : Codable {
    var id: Int?
    var type: Int?
    var path: String?
}

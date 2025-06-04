//
//  PostCommentModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 21/10/24.
//

import Foundation

struct AllLikesModel : Codable {
    var status : Bool?
    var message : String?
    var data : [LikeInfo]?
    var meta : PaginationInfo?
}

struct LikeInfo : Codable {
    var id: Int?
    var user_id: Int?
    var user: String?
    var profile_picture: String?
    var type: Int?
}

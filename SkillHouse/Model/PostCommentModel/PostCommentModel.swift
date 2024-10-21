//
//  PostCommentModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 21/10/24.
//

import Foundation

struct AllCommentModel : Codable {
    var status : Bool?
    var message : String?
    var data : [CommentInfo]?
    var meta : PaginationInfo?
}

struct AddCommentModel : Codable {
    var status : Bool?
    var message : String?
    var data : CommentInfo?
}


struct CommentInfo : Codable {
    var id: Int?
    var post_id: Int?
    var user_id: Int?
    var type: Int?
    var comment_id: Int?
    var parent_id: Int?
    var like_count: Int?
    var is_owner: Bool?
    var comment: String?
    var user: String?
    var profile_picture: String?
    var created_at: String?
    var user_like : UserLikeDetails?
}

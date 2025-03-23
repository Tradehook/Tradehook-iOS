//
//  HomeFeedModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 15/10/24.
//

import Foundation

//MARK: - Home Feed Model
struct HomeFeedModel : Codable {
    var status : Bool?
    var message : String?
    var data : [HomeFeedDetailsModel]?
    var meta : PaginationInfo?
}

//MARK: - User Post Feed Model
struct UserPostFeedModel : Codable {
    var status : Bool?
    var message : String?
    var data : [HomeFeedPostDetails]?
    var meta : PaginationInfo?
}

//MARK: - Add Post Feed Model
struct AddPostFeedModel : Codable {
    var status : Bool?
    var message : String?
    var data : HomeFeedPostDetails?
}

struct HomeFeedDetailsModel: Codable {
    var id: Int?
    var type: Int?
    var post: HomeFeedPostDetails?
    var job: JobListDetails?
}

struct HomeFeedPostDetails: Codable {
    var id: Int?
    var title: String?
    var is_endorsement: Bool?
    var is_editable: Bool?
    var is_tagged: Bool?
    var is_owner: Bool?
    var is_connection: Bool?
    var location: String?
    var short_description: String?
    var content: String?
    var skill_id: FatchSettingSubInfo?
    var post_type: Int?
//    var status: Int?
    var created_at: String?
//    var updated_at: String?
    var like_count: Int?
    var user_like: UserLikeDetails?
    var comment_count: Int?
    var author: AuthorDetails?
    var galleries: [UserMediaInfo]?
    var users: [UsersListInfo]?
    var accepted_users: [UsersListInfo]?
}

struct UserLikeDetails: Codable {
    var id: Int?
    var user_id: Int?
    var type: Int?
}

struct AuthorDetails: Codable {
    var id: Int?
    var first_name: String?
    var last_name: String?
    var email: String?
    var address: String?
    var abn_acn: String?
    var over_all_rating: String?
    var logo: String?
    var agency_name: String?
    var user_type: Int?
    var mobile: String?
    var profile_picture: String?
}

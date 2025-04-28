//
//  JobListModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 09/10/24.
//

import Foundation

//MARK: - User Login Info Model
struct JobListModel : Codable {
    var status : Bool?
    var message : String?
    var data : [JobListDetails]?
    var meta : PaginationInfo?
}

//MARK: - Job Detail Model
struct JobDetais : Codable {
    var status : Bool?
    var message : String?
    var data : JobListDetails?
}

struct JobListDetails: Codable {
    var id: Int?
    var title: String?
    var location: String?
    var latitude: String?
    var longitude: String?
    var experiance_range: String?
    var number_of_employees: Int?
    var user_likes: UserLikeDetails?
    var like_count: Int?
    var comment_count: Int?
    var maximum_price: String?
    var minimum_price: String?
    var start_date: String?
    var end_date: String?
    var note: String?
    var image: String?
    var status: String?
    var is_applied: Int?
    var is_marked_complete: Int?
    var skill_category: String?
    var agency: JobDetailsAgency?
    var has_rated: Bool?
    var is_job_extended: Int?
    var entended_date: String?
}

struct JobDetailsAgency : Codable {
    var id: Int?
    var first_name: String?
    var last_name: String?
    var user_type: Int?
    var agency_name: String?
    var email: String?
    var mobile: String?
    var address: String?
    var abn_acn: String?
    var over_all_rating: String?
    var logo: String?
    var profile_picture: String?
}

struct PaginationInfo : Codable {
    var current_page: Int?
    var from: Int?
    var last_page: Int?
    var per_page: Int?
    var to: Int?
    var total: Int?
}

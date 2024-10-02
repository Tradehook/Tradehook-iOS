//
//  LoginModel.swift
//  FSI
//
//  Created by Jaykumar on 24/11/23.
//

import Foundation

//MARK: - User Login Info Model
struct LoginModel : Codable {
    var status : Bool?
    var message : String?
    var data : UserDetails?
}

struct UserDetails: Codable {
    var first_name: String?
    var last_name: String?
    var email: String?
    var mobile: String?
    var profile_picture: PhotoInfo?
    var token: String?
    var token_type: String?
    var expires_at: String?
}


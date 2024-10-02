//
//  ProfilePhotoUploadModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 02/10/24.
//

import Foundation

//MARK: - User ProfilePhoto Upload Info Model
struct ProfilePhotoUploadModel : Codable {
    var status : Bool?
    var message : String?
    var data : PhotoInfo?
}

struct PhotoInfo: Codable {
    var profile_picture: String?
}

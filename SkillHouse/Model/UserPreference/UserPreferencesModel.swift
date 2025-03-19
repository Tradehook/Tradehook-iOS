//
//  UserPreferencesModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 02/10/24.
//

import Foundation
//MARK: - Fatch Setting Model
struct UserPreferencesModel : Codable {
    var status : Bool?
    var message : String?
    var data : [UserPreferencesInfo]?
}

struct UserPreferencesInfo : Codable {
    var id: Int?
    var name: String?
    var is_selected: Bool?
}

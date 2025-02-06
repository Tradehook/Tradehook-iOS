//
//  FatchSettingModel.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 02/10/24.
//

import Foundation
//MARK: - Fatch Setting Model
struct FatchSettingModel : Codable {
    var status : Bool?
    var message : String?
    var data : FatchSettingInfo?
}

struct FatchSettingInfo : Codable {
    var badges: [FatchSettingSubInfo]?
    var skills: [FatchSettingSubInfo]?
}

struct FatchSettingSubInfo : Codable {
    var id: Int?
    var name: String?
    var isSelected: Bool?
    var minimum_range: Int?
    var maximum_range: Int?
}

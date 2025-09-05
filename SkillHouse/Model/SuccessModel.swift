//
//  SuccessModel.swift
//  cherie
//
//  Created by Sagar on 06/09/21.
//

import Foundation

// MARK: - SuccessModel
struct SuccessModel: Codable {
    let status : Bool
    let message :  String?
    let errorMessage :  String?
}

// MARK: - EmptyModel
struct EmptyModel: Codable {
}

// MARK: - Base64Model
struct Base64Model: Codable {
    let status: String
    let message: String
    let data: String?
}

struct ActiveModel: Codable {
    let status : Int?
}

struct OnlineStatusModel: Codable {
    let status : Bool?
}

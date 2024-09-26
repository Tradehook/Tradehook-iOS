//
//  ErrorModel.swift
//  cherie
//
//  Created by Sagar on 04/09/21.
//

import Foundation

// MARK: - ErrorModel
struct ErrorModel: Codable {
    var status: Bool?
    var message: String?
    var errorMessage: String?
//    var data: DataClass?
}

// MARK: - DataClass
struct DataClass: Codable {
    var errors: [ErrorData]?
    var sessionExpired: Bool?
}

// MARK: - Error
struct ErrorData: Codable {
    var value: String?
    var msg: String?
    var param: String?
    var location: String?
}


//
//  ResponseModel.swift
//  cherie
//
//  Created by Harigharan E on 04/12/21.
//

import Foundation

/// ResponseModel class defines API common response format
struct ResponseModel<T: Codable>: Codable {
    let status: String?
    let message: String?
    let data: T?
}

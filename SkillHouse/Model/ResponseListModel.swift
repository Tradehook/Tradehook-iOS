//
//  ResponseListModel.swift
//  cherie
//
//  Created by Harigharan E on 04/12/21.
//

import Foundation

/// ResponseListModel class defines API common response format
struct ResponseListModel<T: Codable>: Codable {
    let status: Bool?
    let data: [T]?
}

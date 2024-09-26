//
//  LoginModel.swift
//  FSI
//
//  Created by Jaykumar on 24/11/23.
//

import Foundation

//MARK: - User Login Info Model
struct LoginModel : Codable {
    var success : Bool?
    var message : String?
    var errorMessage : String?
}



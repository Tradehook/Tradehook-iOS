//
//  AppConstant.swift
//  FSI
//
//  Created by Jaykumar on 29/05/23.
//

import Foundation
import UIKit
import Alamofire
import SVProgressHUD

var userSelectedLanguage   = Language.ENGLISH.rawValue
var GoogleMapAuthKey = ""

func Log(_ message: String?) {
    #if DEBUG
    print(message ?? "")
    #endif
    
}

func isInternetAvailable() -> Bool {
    NetworkReachabilityManager.default?.isReachable ?? false
}

// SideMenu Icon & Name Array
var sideMenuName = ["SETTINGS".localized,"CONTACT_US".localized,"ABOUT_US".localized,"HELP_FEEDBACK".localized,"TERMS_CONDITIONS".localized]
var sideMenuIcon = ["ic_setting","ic_contect_us","ic_about_us","ic_help","ic_terms"]

func showLoder(isUserInteractionEnabled:Bool = true) {
    if isUserInteractionEnabled == false{
        SVProgressHUD.setDefaultMaskType(.clear)
    }
    DispatchQueue.main.async {
        SVProgressHUD.show()
    }
}

func hideLoader(){
    SVProgressHUD.dismiss()
}

// Message Button Tapped Cloaser
var messageButtonTappedCloaser: (() -> Void)?
var filterTypeHandlerAndPresent:(Bool,[FatchSettingSubInfo])->Void = {_,_ in }
var isMapSelected = true
var userLoginModule = LoginViewModule() // Filter Option Globle setup perpose

//
//  Enums.swift
//  cherie
//
//  Created by Sagar on 31/08/21.
//

import Foundation
import UIKit

/// Font name
enum FontName: String {
    case Black                                     = "Proxima Nova Black"
    case Bold                                      = "Proxima Nova Bold"
    case extraBold                                 = "Proxima Nova Extrabold"
    case light                                     = "Proxima Nova Light"
    case Regular                                   = "Proxima Nova Regular"
    case semiBold                                  = "Proxima Nova Semibold"
    case thin                                      = "Proxima Nova Thin"
}

/// Font size
enum FontSize: CGFloat {
    case size_8                                     = 8.0
    case size_10                                    = 10.0
    case size_11                                    = 11.0
    case size_12                                    = 12.0
    case size_13                                    = 13.0
    case size_14                                    = 14.0
    case size_15                                    = 15.0
    case size_16                                    = 16.0
    case size_17                                    = 17.0
    case size_18                                    = 18.0
    case size_20                                    = 20.0
    case size_22                                    = 22.0
    case size_24                                    = 24.0
    case size_25                                    = 25.0
    case size_26                                    = 26.0
    case size_28                                    = 28.0
    case size_32                                    = 32.0
    case size_30                                    = 30.0
    case size_35                                    = 35.0
    case size_50                                    = 50.0
}


/// Storyboard identifiers
enum StoryBoardIdentifiers: String {
    case main                                       = "Main"
    case home                                       = "Home"
}



/// View controller identifiers
enum ViewControllerIdentifiers: String {
    // Sign Up
    case LoginViewController                          = "LoginViewController"
    case RegisterViewController                       = "RegisterViewController"
    case ForgetPasswordViewController                 = "ForgetPasswordViewController"
    case GetYourCodeViewController                    = "GetYourCodeViewController"
    case PasswordUpdateViewController                 = "PasswordUpdateViewController"
    case TabbarViewController                         = "TabbarViewController"
    case SideMenuViewController                       = "SideMenuViewController"
    
    
    case SettingsViewController                       = "SettingsViewController"
    case ContectUsViewController                      = "ContectUsViewController"
    case HomeViewController                           = "HomeViewController"
    case PostDetailsViewController                           = "PostDetailsViewController"
    
    case MessageViewController                        = "MessageViewController"
    
    case WorkViewController                           = "WorkViewController"
    
    case ProfileViewController                        = "ProfileViewController"
    
    case AddPostViewController                        = "AddPostViewController"
    
    
   
}

/// Collection view identifiers
enum CollectionViewIdentifiers: String {
    
    case monitoringPressureResistanceCollectionViewCell  = "MonitoringPressureResistanceCollectionViewCell"
    
}

/// Table view identifiers
enum TableViewCellIdentifiers: String {
    // Home storyboard
    case sideMenuOptionCell                              = "SideMenuTableViewCell"
    case postTableViewCell                               = "PostTableViewCell"
    case workListingTableViewCell                        = "WorkListingTableViewCell"
    case messageListTableViewCell                        = "MessageListTableViewCell"
}

/// UserDefault keys (Bool, String, etc...)
enum UserDefaultKeys : String {
    case isFirstTime                            = "isFirstTime"
}

/// UserDefault keys to store model
enum UserDefaultModelKeys : String{
    case isLogin                                = "isLogin"
    case isFirstTime                            = "isFirstTime"
    case accessToken                            = "accessToken"
    case refreshKey                             = "refreshKey"
    case refreshToken                           = "refreshToken"
    case userDetail                             = "userDetail"
    case userLocalDetail                        = "userLocalDetail"
    case userDeplinkToken                       = "userDeplinkToken"
    case fcmToken                               = "fcmToken"
}

/// User Language identifiers
enum Language: String {
    case JAPANESE          = "Localizable_Japanese"
    case ENGLISH           = "Localizable"
}



//MARK: - Use for remove duplication Notification Observer
extension NotificationCenter {
  func setObserver(_ observer: Any, selector: Selector, name: Notification.Name, object: Any?) {
    removeObserver(observer, name: name, object: object)
    addObserver(observer, selector: selector, name: name, object: object)
  }
}


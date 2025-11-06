//
//  Enums.swift
//  cherie
//
//  Created by Sagar on 31/08/21.
//

import Foundation
import UIKit

/// Font name
//enum FontName: String {
//    case Black                                     = "Proxima Nova Black"
//    case Bold                                      = "Proxima Nova Bold"
//    case extraBold                                 = "Proxima Nova Extrabold"
//    case light                                     = "Proxima Nova Light"
//    case Regular                                   = "Proxima Nova Regular"
//    case semiBold                                  = "Proxima Nova Semibold"
//    case thin                                      = "Proxima Nova Thin"
//}

enum FontName: String {
    case Black                                     = "Montserrat-Black"
    case Bold                                      = "Montserrat-Bold"
    case extraBold                                 = "Montserrat-Extrabold"
    case light                                     = "Montserrat-Light"
    case Regular                                   = "Montserrat-Regular"
    case semiBold                                  = "Montserrat-Semibold"
    case thin                                      = "Montserrat-Thin"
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
    case jobList                                    = "JobList"
}



/// View controller identifiers
enum ViewControllerIdentifiers: String {
    // Sign Up
    case LoginViewController                          = "LoginViewController"
    case RegisterViewController                       = "RegisterViewController"
    case EditViewController                           = "EditViewController"
    case ForgetPasswordViewController                 = "ForgetPasswordViewController"
    case GetYourCodeViewController                    = "GetYourCodeViewController"
    case PasswordUpdateViewController                 = "PasswordUpdateViewController"
    case TabbarViewController                         = "TabbarViewController"
    case SideMenuViewController                       = "SideMenuViewController"
    case CommentViewController                        = "CommentViewController"
    case LikesViewController                          = "LikesViewController"
    case TagUserViewController                        = "TagUserViewController"
    case UserPreferencesViewController                        = "UserPreferencesViewController"
    case NotificationViewController                   = "NotificationViewController"
    case AddConnectionViewController                  = "AddConnectionDetailsViewController"
    case ConnectionListManageViewController           = "ConnectionListManageViewController"

    
    case SettingsViewController                       = "SettingsViewController"
    case ContectUsViewController                      = "ContectUsViewController"
    case HomeViewController                           = "HomeViewController"
    case PostDetailsViewController                    = "PostDetailsViewController"
    
    case MessageViewController                        = "MessageViewController"
    case MessageDetailsViewController                 = "MessageDetailsViewController"
    
    case WorkViewController                           = "WorkViewController"
    
    case ProfileViewController                        = "ProfileViewController"
    
    case AddPostViewController                        = "AddPostViewController"
    
    case MapListingViewController                     = "MapListingViewController"
    case JobListingDetailsViewController              = "JobListingDetailsViewController"
    case JobDetailsViewController                     = "JobDetailsViewController"
    case FilterViewController                         = "FilterViewController"
    case JobListingViewController                     = "JobListingViewController"
    case photoFullDisplayViewController               = "PhotoFullDisplayViewController"
    case webViewConrtoller                            = "WebViewConrtoller"
    case otherUserProfileViewController               = "OtherUserProfileViewController"
   
}

/// Collection view identifiers
enum CollectionViewIdentifiers: String {
    
    case GridPhotoCollectionViewCell  = "GridPhotoCollectionViewCell"
    case GridVideoCollectionViewCell  = "GridVideoCollectionViewCell"
    case postMediaPlayerCollectionView  = "PostMediaPlayerCollectionView"
    case JobListCollectionViewCell  = "JobListCollectionViewCell"
    case SkillCategoryCollectionView  = "SkillCategoryCollectionView"
    
}

/// Table view identifiers
enum TableViewCellIdentifiers: String {
    // Home storyboard
    case sideMenuOptionCell                              = "SideMenuTableViewCell"
    case notificationListCell                            = "NotificationListCell"
    case postTableViewCell                               = "PostTableViewCell"
    case workListingTableViewCell                        = "WorkListingTableViewCell"
    case messageListTableViewCell                        = "MessageListTableViewCell"
    case commentTableViewCell                            = "CommentTableViewCell"
    case likesTableViewCell                              = "LikesTableViewCell"
    case userTagTableViewCell                            = "UserTagTableViewCell"
    case addConnectionTableViewCell                      = "AddConnectionTableViewCell"
    case friendRequestTableViewCell                      = "FriendRequestTableViewCell"
    case chatTableViewCell                               = "ChatTableViewCell"
    case UserSkillTableViewCell                          = "UserSkillTableViewCell"
}

/// UserDefault keys (Bool, String, etc...)
enum UserDefaultKeys : String {
    case isFirstTime                            = "isFirstTime"
}

/// UserDefault keys to store model
enum UserDefaultModelKeys : String{
    case userDetail                                = "userDetail"
    case fcmDetail                                 = "fcmDetail"
}

/// User Language identifiers
enum Language: String {
    case JAPANESE          = "Localizable_Japanese"
    case ENGLISH           = "Localizable"
}

enum OTPVerifyFlow {
    case forgetPassword
    case register
}

enum workType : String{
    case ongoing = "Ongoing"
    case upcomimg = "Upcoming"
    case new = "Open"
    case completed = "Completed"
}


//MARK: - Use for remove duplication Notification Observer
extension NotificationCenter {
  func setObserver(_ observer: Any, selector: Selector, name: Notification.Name, object: Any?) {
    removeObserver(observer, name: name, object: object)
    addObserver(observer, selector: selector, name: name, object: object)
  }
}

enum SideMenuWebViewOption : String {
    case aboutus
    case help
    case terms
    case contactus
    case privacy
}


enum NotificationType: String {
    case agencyJobAccept = "agency_job_accept"
    case agencyJobRequestBidUpdate = "agency_job_request_bid_update"
    case agencyJobWithdrawCancel = "agency_job_withdraw_cancel"
    case agencyReportTrader = "agency_report_trader"
    case agencyJobComplete = "agency_job_complete"
    case upcomingJobAccept = "upcoming_job_accept"
    case agencyEndorsementPost = "agency_endorsement_post"
    case EndorsementAccepted  = "Endorsement Accepted"
    case EndorsementRejected  = "Endorsement Rejected"
    case EndorsementComment   = "Endorsement Comment"
    case EndorsementPostLike  = "Endorsement Post Like"
    case sendFriendRequest = "send_friend_request"
    case acceptFriendRequest = "accept_friend_request"
    case friendMessageSent = "friend_message_sent"
    case agencyMessageSent = "agency_message_sent"
    case agencyExtendDate = "agency_extend_date"
    case postComment = "Post Comment"
    case postCommentLike = "Post Comment Like"
    case postLike = "Post Like"
}

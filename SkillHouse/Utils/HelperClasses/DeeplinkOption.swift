////
////  DeeplinkOption.swift
////  Playfora
////
////  Created by Abhishek Arora on 09/02/21.
////  Copyright © 2021 Playfora. All rights reserved.
////
//
//import Foundation
//
//struct DeepLinkURLConstants {
//  static let campaignDetail = "campaign"
//}
//
//enum DeepLinkOption {
//    
//    case campaignDetail(String?, Bool?) // flag for isLegacy
//    
//    case hostProfileDetail(String?)
//    
//    case emailVerificationLink(String)
//    
//    case verifiedUser(User)
//
//    case transactionDetail(String?)
//
//    case wallet
//    
//    case randomizer(String?, Bool?)
//    
//    case subscriber
//    
//    static func build(with userActivity: NSUserActivity) -> DeepLinkOption? {
//        if userActivity.activityType == NSUserActivityTypeBrowsingWeb,
//           let url = userActivity.webpageURL,
//           let _ = URLComponents(url: url, resolvingAgainstBaseURL: true) {
//            
//        }
//        return nil
//    }
//    
//    static func build(with dict: [String : AnyObject]?) -> DeepLinkOption? {
//        //build for other universal links, apart from FDL
//        return nil
//    }
//    
//    static func build(with pushNotificationPayload: [String: Any]) -> DeepLinkOption? {
//        if let screenToOpen = pushNotificationPayload["screen"] as? String {
//            switch screenToOpen {
//            case "CAMPAIGN_DETAIL":
//                if let nonNilCampaignId = pushNotificationPayload["campaignId"] as? String {
//                    let isLegacy = pushNotificationPayload["isLegacy"] as? String ?? "true"
//                    
//                    // flag for isLegacy
//                    let deeplink = DeepLinkOption.campaignDetail(nonNilCampaignId, isLegacy == "true")
//                    //Recent Campaign List Management
//                    var recentCampaignIds = UserDefaults.getRecentlyViewedIDArray()
//                    if recentCampaignIds.contains(nonNilCampaignId) {
//                        recentCampaignIds = recentCampaignIds.removing(nonNilCampaignId)
//                    }
//                    recentCampaignIds.insert(nonNilCampaignId, at: 0)
//                    UserDefaults.setRecentlyViewedIDArray(campaignIDs: recentCampaignIds)
//                    
//                    return deeplink
//                }
//            case "TRANSACTION_DETAIL":
//                if let nonNilTransactionId = pushNotificationPayload["transactionId"] as? String {
//                    let deeplink = DeepLinkOption.transactionDetail(nonNilTransactionId)
//                    return deeplink
//                }
//            case "WALLET":
//                let deeplink = DeepLinkOption.wallet
//                    return deeplink
//            case "RANDOMIZER":
//                if let nonNilCampaignId = pushNotificationPayload["campaignId"] as? String {
//                    let isLegacy = pushNotificationPayload["isLegacy"] as? String ?? "true"
//                    // flag for isLegacy
//                    let deeplink = DeepLinkOption.campaignDetail(nonNilCampaignId, isLegacy == "true")
//                    return deeplink
//                }
//            case "SUBSCRIBER":
//                let deeplink = DeepLinkOption.subscriber
//                    return deeplink
//            default: break
//            }
//        }
//        return nil
//    }
//    
//    @discardableResult
//    static func build(with url: URL) -> DeepLinkOption? {
//        if Firebase.Auth.auth().isSignIn(withEmailLink: url.absoluteString) {
//            let deeplink = DeepLinkOption.emailVerificationLink(url.absoluteString)
//            return deeplink
//        } else if let idFromPath = url.pathComponents.last {
//            if url.absoluteString.contains("campaigns") {
//                var isLegacy = false
//                if let urlComponent = URLComponents(string: url.absoluteString) {
//                    let queryItems = urlComponent.queryItems
//                    isLegacy = (queryItems?.first(where: { $0.name == "isLegacy" })?.value == "false") ? false : true
//                }
//                let deeplink = DeepLinkOption.campaignDetail(idFromPath, isLegacy)
//                //Recent Campaign List Management
//                var recentCampaignIds = UserDefaults.getRecentlyViewedIDArray()
//                if recentCampaignIds.contains(idFromPath) {
//                recentCampaignIds = recentCampaignIds.removing(idFromPath)
//                }
//                recentCampaignIds.insert(idFromPath, at: 0)
//                UserDefaults.setRecentlyViewedIDArray(campaignIDs: recentCampaignIds)
//                return deeplink
//            }else{
//                let deeplink = DeepLinkOption.hostProfileDetail(idFromPath)
//                return deeplink
//            }
//        }
//        return nil
//    }
//    
//    static func resolveIncomingURLWithFDLToDeeplinkOption(_ url: URL,
//                                                                  completion: @escaping(DeepLinkOption?)-> Void) {
//        URLSession.shared.dataTask(with: url) { (data, response, error) in
//            guard error == nil else {
//                print("Found Error \(String(describing: error?.localizedDescription)))")
//                completion(nil)
//                return
//            }
//            guard let shortHandURL = response?.url, shortHandURL != url else {
//                print("The dynamic link has no URL")
//                completion(nil)
//                return
//            }
//            
//            let deeplink = DeepLinkOption.build(with: shortHandURL)
//            completion(deeplink)
//        }.resume()
//    }
//}

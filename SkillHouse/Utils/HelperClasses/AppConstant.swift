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
import CoreLocation
import UniformTypeIdentifiers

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
var sideMenuName = ["SETTINGS".localized,"CONTACT_US".localized,"ABOUT_US".localized,"HELP_FEEDBACK".localized,"TERMS_CONDITIONS".localized, "PRIVACY_POLICY".localized]
var sideMenuIcon = ["ic_setting","ic_contect_us","ic_about_us","ic_help","ic_terms","ic_privacy"]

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
var notificationCounterHandler: (() -> Void)?
var messageButtonTappedCloaser: (() -> Void)?
var moveToAddPost: (() -> Void)?
var moveToProfile: (() -> Void)?
var tokenExperiedCloser: (() -> Void)?
var filterTypeHandlerAndPresent:(Bool,[FatchSettingSubInfo],Coordinates?,String,Bool)->Void = {_,_,_,_,_ in }
var moveToEditPost:(HomeFeedDetailsModel,Bool)->Void = {_,_ in }
var moveToHome: (() -> Void)?
var moveToWorkTab: (() -> Void)?
var moveToMessageTab: (() -> Void)?
var isMapSelected = true
var userLoginModule = LoginViewModule() // Filter Option Globle setup perpose


// To Ago Post time 
func timeAgoSince(dateString: String) -> String {
    // Define the input date format (ISO8601 with fractional seconds)
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
    dateFormatter.timeZone = .current

    // Convert the input date string to a Date object
    guard let date = dateFormatter.date(from: dateString) else {
        return ""
    }

    // Calculate the time difference in seconds
    let timeDifference = Date().timeIntervalSince(date)

    // Calculate days, hours, and minutes
    let minutes = Int(timeDifference) / 60
    let hours = minutes / 60
    let days = hours / 24

    let remainingHours = hours % 24
    let remainingMinutes = minutes % 60

    // Construct the output string based on the time difference
    var result = "Posted "

    if days > 0 {
        result += days == 1 ? "\(days) day " : "\(days) days "
    } else if remainingHours > 0 {
        result += remainingHours == 1 ? "\(remainingHours) hr " : "\(remainingHours) hrs "
    } else if remainingMinutes > 0 {
        result += remainingMinutes == 1 ? "\(remainingMinutes) min " : "\(remainingMinutes) mins "
    }
    if timeDifference < 60 {
      result += "Just now"
    } else {
        result += "ago"
    }
    
    return result
}

// To Post time ago
func postTimeAgoSince(dateString: String) -> Int {
    // Define the input date format (ISO8601 with fractional seconds)
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
    dateFormatter.timeZone = .current

    // Convert the input date string to a Date object
    guard let date = dateFormatter.date(from: dateString) else {
        return 0
    }

    // Calculate the time difference in seconds
    let timeDifference = Date().timeIntervalSince(date)

    // Calculate days, hours, and minutes
    let minutes = Int(timeDifference) / 60
    let hours = minutes / 60
    let days = hours / 24

//    let remainingHours = hours % 24
//    let remainingMinutes = minutes % 60

    // Construct the output string based on the time difference
    var result = 0

    if days > 0 {
        result = days
    }
    return result
}


// User Picked Images Or Video Model
struct UserPickedMedia  {
    var type : Int?
    var media: URL?
    var photo: UIImage?
}

var PUSHER_APP_ID = 841228
var PUSHER_APP_KEY = "fpsl7e2vmgrowrqj2ygi"
var PUSHER_APP_SECRET = "mwwbzlssxrjkoqcmwsio"
var PUSHER_HOST = "tradehook.com.au"
var CLUSTER_ID = "ap2"

struct Coordinates : Codable {
    var latitude: Double?
    var longitude: Double?
}


//func convertDateToRelativeFormat(dateString: String) -> String? {
//    // Input date formatter
//    let inputFormatter = DateFormatter()
//    inputFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ" // Match the input format
//    inputFormatter.timeZone = .current
//    
//    // Parse the input date string
//    guard let date = inputFormatter.date(from: dateString) else {
//        return nil
//    }
//    
//    // Calculate the time difference
//    let now = Date()
//    let calendar = Calendar.current
//    let components = calendar.dateComponents([.day, .hour, .minute], from: date, to: now)
//    
//    // Format the relative time
//    var relativeTime: String
//    if let days = components.day, days > 0 {
//        relativeTime = "\(days) Days ago"
//    } else if let hours = components.hour, hours > 0 {
//        relativeTime = "\(hours) Hours ago"
//    } else if let minutes = components.minute, minutes > 0 {
//        relativeTime = "\(minutes) Minutes ago"
//    } else {
//        relativeTime = "Just now"
//    }
//    
//    // Output date formatter for the time
//    let outputFormatter = DateFormatter()
//    outputFormatter.dateFormat = "hh:mm a" // Format for "04:20 PM"
//    outputFormatter.timeZone = TimeZone.current
//    
//    let timeString = outputFormatter.string(from: date)
//    
//    return "\(relativeTime) at \(timeString)"
//}

// To Date & time
func convertDateTimeString(dateString: String) -> String {
    // Define the input date format (ISO8601 with fractional seconds)
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
    dateFormatter.timeZone = .current

    // Convert the input date string to a Date object
    guard let date = dateFormatter.date(from: dateString) else {
        return ""
    }

    // Calculate the time difference in seconds
    let timeDifference = Date().timeIntervalSince(date)

    // Calculate days, hours, and minutes
    let minutes = Int(timeDifference) / 60
    let hours = minutes / 60
    let days = hours / 24

    let remainingHours = hours % 24
    let remainingMinutes = minutes % 60

    // Construct the output string based on the time difference
    var result = ""

    if days > 0 {
        result += days == 1 ? "\(days) day " : "\(days) days "
    } else if remainingHours > 0 {
        result += remainingHours == 1 ? "\(remainingHours) hr " : "\(remainingHours) hrs "
    } else if remainingMinutes > 0 {
        result += remainingMinutes == 1 ? "\(remainingMinutes) min " : "\(remainingMinutes) mins "
    } else if timeDifference < 60 {
        result += "Just now"
    }
    return result
}

func convertDateToRelativeFormat(dateString: String) -> String {
    let isoFormatter = ISO8601DateFormatter()
    isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    isoFormatter.timeZone = TimeZone.current

    // Parse the server date string
    guard let messageDate = isoFormatter.date(from: dateString) else {
        return ""
    }

    let now = Date()
    let calendar = Calendar.current
    let dateFormatter = DateFormatter()
    dateFormatter.locale = .current

    // Calculate time difference in seconds
    let timeDifference = Int(now.timeIntervalSince(messageDate))

    // 1. Just now (< 60 seconds)
    if timeDifference < 60 {
        return "Just now"
    }

    // 2. Today: Normal time format
    if calendar.isDateInToday(messageDate) {
        dateFormatter.dateFormat = "hh:mm a"
        return dateFormatter.string(from: messageDate)
    }

    // 3. Older: Show day and time
    dateFormatter.dateFormat = "dd MMM hh:mm a"
    return dateFormatter.string(from: messageDate)
}

func getDataType(data: Data) -> String {
    // Convert the first few bytes to a hex string
    let header = data.prefix(4).map { String(format: "%02x", $0) }.joined()
    
    switch header {
    case "25504446": // %PDF
        return "PDF"
    case "ffd8ffe0", "ffd8ffe1", "ffd8ffe2": // JPEG
        return "Image (JPEG)"
    case "89504e47": // PNG
        return "Image (PNG)"
    default:
        return "Unknown"
    }
}

class WeakRef<T: AnyObject> {
    weak var value: T?
    init(value: T) {
        self.value = value
    }
}

let currentUserId = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.id ?? 0
let senderChannelName = "tapdigi-tradehook.\(currentUserId)"

var isMessageDetailShow = false
var chatViewModule = ChatViewModule()
// Set Active Status
func setActiveStatus(user_id:Int,status:Int){
    let params: [String: Any] = ["user_id":user_id,"status":status]
    chatViewModule.setActiveStatus(params: params) { data, status, mes in
        if data != nil {
            
        } else {
//            self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "")
        }
    }
}

func setOnlineStatus(status:Int){
    let params: [String: Any] = ["is_logged_in":status]
    chatViewModule.setOnlineStatus(params: params) { data, status, mes in
        if data != nil {
            
        } else {
//            self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "")
        }
    }
}

var notificaionViewModule = PostViewModule()
// Notification Mark Read
func notificationMarkRead(notificationId:Int, success: @escaping (Bool,String) -> Void) {
//    showLoder()
    notificaionViewModule.notificationMarkRead(notificationId: notificationId) { data, status, mes in
//        hideLoader()
        if data?.status ?? false {
            notificationMarkUnReadCounter { success, error in
                notificationCounterHandler?()
            }
            success(true,"")
        } else {
            success(false,status ?? "")
        }
    }
}
var notificationCounter = 0
func notificationMarkUnReadCounter(success: @escaping (Bool,String) -> Void) {
//    showLoder()
    notificaionViewModule.notificationMarkUnReadCounter() { data, status, mes in
//        hideLoader()
        if data?.status ?? false {
            notificationCounter = data?.data?.count ?? 0
            success(true,"")
        } else {
            success(false,status ?? "")
        }
    }
}


class CustomTapGestureRecognizer: UITapGestureRecognizer {
    var associatedLabel: UILabel?
}

func shareLink(urlString: String, from viewController: UIViewController) {
    guard let url = URL(string: urlString) else {
        print("Invalid URL")
        return
    }
    
    // Create the activity view controller
    let activityViewController = UIActivityViewController(activityItems: [url], applicationActivities: nil)
    
    // Exclude unnecessary activity types (optional)
    activityViewController.excludedActivityTypes = [
        .addToReadingList,
        .assignToContact,
        .saveToCameraRoll
    ]
    if (UIDevice.current.userInterfaceIdiom == .pad) {
        // Present the activity view controller
        if let popoverController = activityViewController.popoverPresentationController {
            popoverController.sourceView = viewController.view // or the specific view you want
            popoverController.sourceRect = CGRect(
                x: viewController.view.bounds.midX,
                y: viewController.view.bounds.midY,
                width: 0,
                height: 0
            )
            popoverController.permittedArrowDirections = []
        }
        
        viewController.present(activityViewController, animated: true, completion: nil)
    } else {
            // Present the activity view controller
            viewController.present(activityViewController, animated: true, completion: nil)
    }
}

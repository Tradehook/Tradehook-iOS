//
//  NotificationListCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 24/10/24.
//

import UIKit
protocol NotificationListCellDelegate : AnyObject {
    func removeNotification(index: Int)
}
 
class NotificationListCell: UITableViewCell {

    @IBOutlet weak var notificationIcon: UIImageView!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var notifyIcon: UIImageView!
    @IBOutlet weak var notificaionTimeLabel: UILabel!
    @IBOutlet weak var notificaionTextLabel: UILabel!
    @IBOutlet weak var notificationTypeLabel: UILabel!
    
    var delegate: NotificationListCellDelegate?
    var indexPath: IndexPath?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI () {
        self.notificationIcon.layer.cornerRadius = self.notificationIcon.frame.height / 2
        self.notificationIcon.layer.borderColor = UIColor.grayText.cgColor
        self.notificationIcon.layer.borderWidth = 1
        self.holdView.layer.borderColor = UIColor.borderColor?.cgColor
        self.holdView.layer.cornerRadius = 20
        self.contentView.layer.cornerRadius = 20
    }
    
    @IBAction func closeButton(_ sender: Any) {
        delegate?.removeNotification(index: indexPath?.row ?? 0)
    }
    
    func setupNotificationDetails(notifyInfo: NotificationInfo,indexPath:IndexPath) {
        self.indexPath = indexPath
        notificaionTextLabel.text = notifyInfo.message
        notificationTypeLabel.text = notifyInfo.title ?? "Notification"
        notificaionTimeLabel.text = convertDateTimeString(dateString: notifyInfo.time ?? "")
        
        if notifyInfo.is_viewed == false {
            self.holdView.layer.borderWidth = 1
        } else {
            self.holdView.layer.borderWidth = 0
        }
    }
    
    func convertISODateString(_ isoDateString: String) -> String? {
        // Create an ISO8601DateFormatter for the input string
        let inputFormatter = ISO8601DateFormatter()
        inputFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        
        // Parse the input string into a Date object
        guard let date = inputFormatter.date(from: isoDateString) else {
            return nil // Return nil if the string is invalid
        }
        
        // Create a DateFormatter for the output string
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "dd MMM yyyy HH:mm" // Desired output format
        
        // Convert the Date object to the desired string format
        return outputFormatter.string(from: date)
    }
    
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
        }
        return result
    }
}

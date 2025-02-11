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
        notificaionTimeLabel.text = convertISODateString(notifyInfo.time ?? "")
        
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
}

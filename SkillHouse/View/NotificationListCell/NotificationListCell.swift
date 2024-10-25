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
        self.holdView.layer.cornerRadius = 20
        self.contentView.layer.cornerRadius = 20
    }
    
    @IBAction func closeButton(_ sender: Any) {
        delegate?.removeNotification(index: 0)
    }
    
    func setupNotificationDetails(notifyInfo: NotificationInfo,indexPath:IndexPath) {
        self.indexPath = indexPath
        notificaionTextLabel.text = notifyInfo.message
        notificationTypeLabel.text = notifyInfo.type
    }
}

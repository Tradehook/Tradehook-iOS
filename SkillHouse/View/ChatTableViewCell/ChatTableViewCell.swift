//
//  ChatTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 04/12/24.
//

import UIKit

class ChatTableViewCell: UITableViewCell {

    @IBOutlet weak var receiverTextMessageBackView: UIView!
    @IBOutlet weak var receiverVideoView: UIView!
    @IBOutlet weak var receiverVideoHoldView: UIView!
    @IBOutlet weak var receiverImageView: UIImageView!
    @IBOutlet weak var receiverImageHoldView: UIView!
    @IBOutlet weak var receiverTextMessageLabel: UILabel!
    @IBOutlet weak var receiverTextMessageHoldView: UIView!
    @IBOutlet weak var receiverHoldView: UIView!
    @IBOutlet weak var receiverMessageTimeLabel: UILabel!
    @IBOutlet weak var receiverProfileImage: UIImageView!
    
    
    @IBOutlet weak var senderTextMessageBackView: UIView!
    @IBOutlet weak var senderHoldView: UIView!
    @IBOutlet weak var senderVideoView: UIView!
    @IBOutlet weak var senderVideoHoldView: UIView!
    @IBOutlet weak var senderImageView: UIImageView!
    @IBOutlet weak var senderImageHoldView: UIView!
    @IBOutlet weak var senderTextMessageLabel: UILabel!
    @IBOutlet weak var senderTextMessageHoldView: UIView!
    @IBOutlet weak var senderMessageTimeLabel: UILabel!
    @IBOutlet weak var senderProfileImage: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI () {
        // Receiver UI
        self.receiverProfileImage.layer.cornerRadius = self.receiverProfileImage.frame.size.height / 2
        self.receiverTextMessageLabel.font = UIFont().regular(for: FontSize.size_13)
        self.receiverMessageTimeLabel.font = UIFont().regular(for: FontSize.size_11)
        
        self.receiverTextMessageHoldView.clipsToBounds = true
        self.receiverTextMessageHoldView.layer.cornerRadius = 20
        self.receiverImageView.layer.cornerRadius = 15
        self.receiverVideoView.layer.cornerRadius = 15
        
        // Reciver Text
        self.receiverTextMessageHoldView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMaxXMaxYCorner] // Bottom-Left
        
        // Reciver Image
        self.receiverImageView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMaxXMaxYCorner] // Bottom-Left
        self.receiverImageView.layer.borderWidth = 2
        self.receiverImageView.layer.borderColor = UIColor.borderColor?.cgColor
        
        // Reciver Video
        self.receiverVideoView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMaxXMaxYCorner] // Bottom-Left
        self.receiverVideoView.layer.borderWidth = 2
        self.receiverVideoView.layer.borderColor = UIColor.borderColor?.cgColor
        
        // Sender UI
        self.senderProfileImage.layer.cornerRadius = self.senderProfileImage.frame.size.height / 2
        self.senderTextMessageLabel.font = UIFont().regular(for: FontSize.size_13)
        self.senderMessageTimeLabel.font = UIFont().regular(for: FontSize.size_11)
        
        self.senderTextMessageHoldView.clipsToBounds = true
        self.senderTextMessageHoldView.layer.cornerRadius = 20
        self.senderImageView.layer.cornerRadius = 15
        self.senderVideoView.layer.cornerRadius = 15
        
        // Sender Text
        self.senderTextMessageHoldView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMinXMaxYCorner] // Bottom-Left
        
        // Sender Image
        self.senderImageView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMinXMaxYCorner] // Bottom-Left
        self.senderImageView.layer.borderWidth = 2
        self.senderImageView.layer.borderColor = UIColor.borderColor?.cgColor
        
        // Sender Video
        self.senderVideoView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMinXMaxYCorner] // Bottom-Left
        self.senderVideoView.layer.borderWidth = 2
        self.senderVideoView.layer.borderColor = UIColor.borderColor?.cgColor
        
    }
    
    func setupChatUI(indexPath:IndexPath,fatchMessagesDetail:FatchMessagesDetail) {
        if fatchMessagesDetail.from_id != UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.id  {
            // Receiver UI
            self.senderHoldView.isHidden = true
            self.receiverHoldView.isHidden = false
            self.receiverTextMessageLabel.text = fatchMessagesDetail.body
            self.receiverTextMessageBackView.isHidden = false
            self.receiverVideoHoldView.isHidden = true
            self.receiverImageHoldView.isHidden = true
//            if indexPath.row == 0 {
//                // Text
//                self.receiverTextMessageBackView.isHidden = false
//                self.receiverVideoHoldView.isHidden = true
//                self.receiverImageHoldView.isHidden = true
//            } else if indexPath.row == 2 {
//                // Video
//                self.receiverTextMessageBackView.isHidden = true
//                self.receiverVideoHoldView.isHidden = false
//                self.receiverImageHoldView.isHidden = true
//            } else {
//                // Image
//                self.receiverTextMessageBackView.isHidden = true
//                self.receiverVideoHoldView.isHidden = true
//                self.receiverImageHoldView.isHidden = false
//            }
        } else {
            // Sender UI
            self.senderHoldView.isHidden = false
            self.receiverHoldView.isHidden = true
            self.senderTextMessageLabel.text = fatchMessagesDetail.body
            self.senderTextMessageBackView.isHidden = false
            self.senderVideoHoldView.isHidden = true
            self.senderImageHoldView.isHidden = true
//            if indexPath.row == 1 {
//                // Text
//                self.senderTextMessageBackView.isHidden = false
//                self.senderVideoHoldView.isHidden = true
//                self.senderImageHoldView.isHidden = true
//            } else if indexPath.row == 3 {
//                // Video
//                self.senderTextMessageBackView.isHidden = true
//                self.senderVideoHoldView.isHidden = false
//                self.senderImageHoldView.isHidden = true
//            } else {
//                // Image
//                self.senderTextMessageBackView.isHidden = true
//                self.senderVideoHoldView.isHidden = true
//                self.senderImageHoldView.isHidden = false
//            }
        }
    }
}

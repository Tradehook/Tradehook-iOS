//
//  MessageListTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

protocol MessageListTableViewCellDelegate: AnyObject {
    func removeButtonTapped(index: Int)
    func chatButtonTapped(index: Int)
}

class MessageListTableViewCell: UITableViewCell {

    @IBOutlet weak var onlineHoldView: UIView!
    @IBOutlet weak var messageLabelTrillingConts: NSLayoutConstraint!
    @IBOutlet weak var chatMessageButton: UIButton!
    @IBOutlet weak var removeButton: UIButton!
    @IBOutlet weak var messageNumberLabel: UILabel!
    @IBOutlet weak var messageTimeLabel: UILabel!
    @IBOutlet weak var userMessageLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    @IBOutlet weak var messageNumberHoldView: UIView!
    @IBOutlet weak var holdView: UIView!
    
    var delegate: MessageListTableViewCellDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI() {
        self.messageNumberHoldView.layer.cornerRadius = messageNumberHoldView.frame.size.height / 2
        self.profileImageView.layer.cornerRadius = profileImageView.frame.size.height / 2
        self.profileImageView.layer.borderWidth = 1
        self.profileImageView.layer.borderColor = UIColor.borderColor?.cgColor
        self.contentView.cornerRadius = 20
        self.holdView.cornerRadius = 20
        self.onlineHoldView.layer.cornerRadius = self.onlineHoldView.layer.frame.size.width / 2
        self.onlineHoldView.layer.borderWidth = 1
        self.onlineHoldView.layer.borderColor = UIColor.white.cgColor
        
        self.removeButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        self.removeButton.layer.cornerRadius = self.removeButton.frame.size.height / 2
    }
    
    func setupUI(indexPath: IndexPath,isFriendList: Bool = false,users:UsersListInfo = UsersListInfo(),messageDetails: FatchMessagesDetail = FatchMessagesDetail()) {
        if isFriendList {
            // Connection List Cell
            onlineHoldView.isHidden = true
            messageTimeLabel.isHidden = true
            messageNumberLabel.isHidden = true
            messageNumberHoldView.isHidden = true
            removeButton.isHidden = false
            chatMessageButton.isHidden = false
            chatMessageButton.tag = indexPath.row
            removeButton.tag = indexPath.row
            let placeholder = UIImage(named: "ic_profile")
            self.userNameLabel.text = (users.first_name ?? "") + " " + (users.last_name ?? "")
            self.userMessageLabel.text = users.skill_id?.name ?? ""
            if let image = users.profile_picture {
                self.profileImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            } else {
                self.profileImageView.image = placeholder
            }
            messageLabelTrillingConts.constant = 5
        } else {
            // Message Cell
            let placeholder = UIImage(named: "ic_profile")
            if messageDetails.isSender == true {
                self.userNameLabel.text = (messageDetails.to_user?.name ?? "")
                if let image = messageDetails.to_user?.profile_picture {
                    
                    self.profileImageView.sd_setImage(with: URL(string: APIUrl.baseUrl + "/" + image), placeholderImage: placeholder, options: [], completed: nil)
                } else {
                    self.profileImageView.image = placeholder
                }
            } else {
                self.userNameLabel.text = (messageDetails.from_user?.name ?? "")
                if let image = messageDetails.from_user?.profile_picture {
                    let placeholder = UIImage(named: "ic_profile")
                    self.profileImageView.sd_setImage(with: URL(string: APIUrl.baseUrl + "/" +  image), placeholderImage: placeholder, options: [], completed: nil)
                } else {
                    self.profileImageView.image = placeholder
                }
            }
            if messageDetails.hasAttachment == false {
                self.userMessageLabel.text = messageDetails.body ?? ""
            } else {
                if isImage(from: messageDetails.attachment ?? "") {
                    self.userMessageLabel.text = "Images"
                } else {
                    self.userMessageLabel.text = "Video"
                }
            }
            messageTimeLabel.isHidden = false
//            messageTimeLabel.text = convertDateToRelativeFormat(dateString: messageDetails.timeAgo ?? "")
            messageTimeLabel.text = convertDateTimeString(dateString: messageDetails.timeAgo ?? "")
            messageNumberLabel.isHidden = false
            messageNumberLabel.text = "\(messageDetails.unread_count ?? 0)" // Counter not getting
            if messageDetails.is_logged_in == true {
                onlineHoldView.isHidden = false
            } else {
                onlineHoldView.isHidden = true
            }
            if messageDetails.unread_count == 0 || messageDetails.unread_count == nil {
                messageNumberHoldView.isHidden = true
            } else {
                messageNumberHoldView.isHidden = false
            }
            removeButton.isHidden = true
            chatMessageButton.isHidden = true
            messageLabelTrillingConts.constant = -30
        }
        
    }
    
    func isImage(from urlString: String) -> Bool {
        let imageExtensions = ["jpg", "jpeg", "png", "gif", "bmp", "heic", "heif", "webp"]
        let videoExtensions = ["mp4", "mov", "avi", "mkv", "wmv", "flv", "webm"]

        guard let fileExtension = urlString.split(separator: ".").last?.lowercased() else {
            return false
        }

        if imageExtensions.contains(fileExtension) {
            return true
        } else if videoExtensions.contains(fileExtension) {
            return false
        } else {
            return false
        }
    }
    
    @IBAction func chatMessageButtonAction(_ sender: UIButton) {
        self.delegate?.chatButtonTapped(index: sender.tag)
    }
    
    @IBAction func removeButtonAction(_ sender: UIButton) {
        self.delegate?.removeButtonTapped(index: sender.tag)
    }
    
}

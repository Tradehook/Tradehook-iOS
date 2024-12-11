//
//  ChatTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 04/12/24.
//

import UIKit
import AVFoundation

protocol ChatTableViewCellDelegate: AnyObject {
    func recevierImageButtonAction(imageURL: String)
    func recevierVideoPlayButtonAction(videoURL: String)
    func senderImageButtonAction(imageURL: String)
    func senderVideoPlayButtonAction(videoURL: String)
}

class ChatTableViewCell: UITableViewCell {

    @IBOutlet weak var receiverTextMessageBackView: UIView!
    @IBOutlet weak var receiverVideoView: UIView!
    @IBOutlet weak var receiverVideoHoldView: UIView!
    @IBOutlet weak var receiverVideoImageHoldView: UIImageView!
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
    @IBOutlet weak var senderVideoImageHoldView: UIImageView!
    @IBOutlet weak var senderImageView: UIImageView!
    @IBOutlet weak var senderImageHoldView: UIView!
    @IBOutlet weak var senderTextMessageLabel: UILabel!
    @IBOutlet weak var senderTextMessageHoldView: UIView!
    @IBOutlet weak var senderMessageTimeLabel: UILabel!
    @IBOutlet weak var senderProfileImage: UIImageView!
    
    var delegate: ChatTableViewCellDelegate?
    var recevierImage = ""
    var recevierVideo = ""
    var senderImage = ""
    var senderVideo = ""
    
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
        self.receiverVideoImageHoldView.layer.cornerRadius = 15
        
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
        
        self.receiverVideoImageHoldView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMaxXMaxYCorner] // Bottom-Left
        self.receiverVideoImageHoldView.layer.borderWidth = 2
        self.receiverVideoImageHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        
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
        self.senderVideoImageHoldView.layer.cornerRadius = 15
        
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
        
        self.senderVideoImageHoldView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMinXMaxYCorner] // Bottom-Left
        self.senderVideoImageHoldView.layer.borderWidth = 2
        self.senderVideoImageHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        
        // Sender Video
        self.senderVideoView.layer.maskedCorners = [.layerMinXMinYCorner, // Top-left
                                                                .layerMaxXMinYCorner, // Top-right
                                                                .layerMinXMaxYCorner] // Bottom-Left
        self.senderVideoView.layer.borderWidth = 2
        self.senderVideoView.layer.borderColor = UIColor.borderColor?.cgColor
        
    }
    
    
    @IBAction func recevierImageButtonAction(_ sender: Any) {
        delegate?.recevierImageButtonAction(imageURL: recevierImage)
    }
    
    @IBAction func recevierVideoPlayButtonAction(_ sender: Any) {
        delegate?.recevierVideoPlayButtonAction(videoURL: recevierVideo)
    }
    
    @IBAction func senderImageButtonAction(_ sender: Any) {
        delegate?.senderImageButtonAction(imageURL: senderImage)
    }
    
    @IBAction func senderVideoPlayButtonAction(_ sender: Any) {
        delegate?.senderVideoPlayButtonAction(videoURL: senderVideo)
    }
    
    func setupChatUI(indexPath:IndexPath,fatchMessagesDetail:FatchMessagesDetail) {
        
        if fatchMessagesDetail.isSender == true  {
            // Receiver UI
            self.senderHoldView.isHidden = true
            self.receiverHoldView.isHidden = false
            self.receiverTextMessageBackView.isHidden = false
            self.receiverVideoHoldView.isHidden = true
            self.receiverImageHoldView.isHidden = true
            self.receiverMessageTimeLabel.text = convertDateToRelativeFormat(dateString: fatchMessagesDetail.timeAgo ?? "")
            let placeholder = UIImage(named: "ic_profile")
            self.receiverProfileImage.sd_setImage(with: URL(string: APIUrl.baseUrl + "/" + (fatchMessagesDetail.from_user?.profile_picture ?? "")), placeholderImage: placeholder, options: [], completed: nil)
            
            if fatchMessagesDetail.hasAttachment == false {
                // Text
                self.receiverTextMessageBackView.isHidden = false
                self.receiverVideoHoldView.isHidden = true
                self.receiverImageHoldView.isHidden = true
                self.receiverTextMessageLabel.text = fatchMessagesDetail.body
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == false{
                // Video
                self.receiverTextMessageBackView.isHidden = true
                self.receiverVideoHoldView.isHidden = false
                self.receiverImageHoldView.isHidden = true
                generateThumbnail(from: fatchMessagesDetail.attachment ?? "") { image in
                    self.receiverVideoImageHoldView.image = image
                }
                recevierVideo = fatchMessagesDetail.attachment ?? ""
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == true {
                // Image
                self.receiverTextMessageBackView.isHidden = true
                self.receiverVideoHoldView.isHidden = true
                self.receiverImageHoldView.isHidden = false
                if let image = fatchMessagesDetail.attachment {
                    let placeholder = UIImage(named: "ic_profile")
                    self.receiverImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
                recevierImage = fatchMessagesDetail.attachment ?? ""
            } else {
                // No Define any one
                self.senderHoldView.isHidden = true
                self.receiverHoldView.isHidden = true
            }
        } else {
            // Sender UI
            self.senderHoldView.isHidden = false
            self.receiverHoldView.isHidden = true
            self.senderTextMessageBackView.isHidden = false
            self.senderVideoHoldView.isHidden = true
            self.senderImageHoldView.isHidden = true
            self.senderMessageTimeLabel.text = convertDateToRelativeFormat(dateString: fatchMessagesDetail.timeAgo ?? "")
            let placeholder = UIImage(named: "ic_profile")
            self.senderProfileImage.sd_setImage(with: URL(string: APIUrl.baseUrl + "/" + (fatchMessagesDetail.from_user?.profile_picture ?? "")), placeholderImage: placeholder, options: [], completed: nil)
            
            if fatchMessagesDetail.hasAttachment == false {
                // Text
                self.senderTextMessageBackView.isHidden = false
                self.senderVideoHoldView.isHidden = true
                self.senderImageHoldView.isHidden = true
                self.senderTextMessageLabel.text = fatchMessagesDetail.body
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == false{
                // Video
                self.senderTextMessageBackView.isHidden = true
                self.senderVideoHoldView.isHidden = false
                self.senderImageHoldView.isHidden = true
                generateThumbnail(from: fatchMessagesDetail.attachment ?? "") { image in
                    self.senderVideoImageHoldView.image = image
                }
                senderVideo = fatchMessagesDetail.attachment ?? ""
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == true {
                // Image
                self.senderTextMessageBackView.isHidden = true
                self.senderVideoHoldView.isHidden = true
                self.senderImageHoldView.isHidden = false
                if let image = fatchMessagesDetail.attachment {
                    let placeholder = UIImage(named: "ic_profile")
                    self.senderImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
                senderImage = fatchMessagesDetail.attachment ?? ""
            } else {
                // No Define any one
                self.senderHoldView.isHidden = true
                self.receiverHoldView.isHidden = true
            }
        }
    }
    
    func generateThumbnail(from urlString: String, at time: CMTime = CMTimeMake(value: 1, timescale: 1), completion: @escaping (UIImage?) -> Void) {
        
        guard let url = URL(string: urlString) else {
            print("Invalid URL string")
            completion(nil)
            return
        }
        
        
        let asset = AVAsset(url: url)
        let imageGenerator = AVAssetImageGenerator(asset: asset)
        imageGenerator.appliesPreferredTrackTransform = true // Ensures the thumbnail respects the video orientation
        
        DispatchQueue.global().async {
            do {
                let cgImage = try imageGenerator.copyCGImage(at: time, actualTime: nil)
                let thumbnail = UIImage(cgImage: cgImage)
                DispatchQueue.main.async {
                    completion(thumbnail)
                }
            } catch {
                print("Error generating thumbnail: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    completion(nil)
                }
            }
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
    
    func convertDateToRelativeFormat(dateString: String) -> String? {
        // Input date formatter
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ" // Match the input format
        inputFormatter.timeZone = .current
        
        // Parse the input date string
        guard let date = inputFormatter.date(from: dateString) else {
            return nil
        }
        
        // Calculate the time difference
        let now = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day, .hour, .minute], from: date, to: now)
        
        // Format the relative time
        var relativeTime: String
        if let days = components.day, days > 0 {
            relativeTime = "\(days) Days ago"
        } else if let hours = components.hour, hours > 0 {
            relativeTime = "\(hours) Hours ago"
        } else if let minutes = components.minute, minutes > 0 {
            relativeTime = "\(minutes) Minutes ago"
        } else {
            relativeTime = "Just now"
        }
        
        // Output date formatter for the time
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "hh:mm a" // Format for "04:20 PM"
        outputFormatter.timeZone = TimeZone.current
        
        let timeString = outputFormatter.string(from: date)
        
        return "\(relativeTime) at \(timeString)"
    }
}

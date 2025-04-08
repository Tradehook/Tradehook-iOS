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
    @IBOutlet weak var receiverAttchmentTimeLabel: UILabel!
    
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
    @IBOutlet weak var senderAttchmentTimeLabel: UILabel!
    @IBOutlet weak var senderProfileImage: UIImageView!
    
    var delegate: ChatTableViewCellDelegate?
    var recevierImage = ""
    var recevierVideo = ""
    var senderImage = ""
    var senderVideo = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
        DispatchQueue.main.async {
            self.setupUI()
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        setupUI() // or reset only the labels if you prefer
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    func setupUI () {
        // Receiver UI
        self.receiverProfileImage.layer.cornerRadius = self.receiverProfileImage.frame.size.height / 2
        self.receiverTextMessageLabel.font = UIFont().regular(for: FontSize.size_13)
        self.receiverTextMessageLabel.isUserInteractionEnabled = true
        self.receiverMessageTimeLabel.font = UIFont().regular(for: FontSize.size_11)
        self.receiverAttchmentTimeLabel.font = UIFont().regular(for: FontSize.size_11)
        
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
        self.senderTextMessageLabel.isUserInteractionEnabled = true
        self.senderMessageTimeLabel.font = UIFont().regular(for: FontSize.size_11)
        self.senderAttchmentTimeLabel.font = UIFont().regular(for: FontSize.size_11)
        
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
        
        if fatchMessagesDetail.isSender == false  {
            // Sender UI
            self.senderHoldView.isHidden = true
            self.receiverHoldView.isHidden = false
            self.receiverTextMessageBackView.isHidden = false
            self.receiverVideoHoldView.isHidden = true
            self.receiverImageHoldView.isHidden = true
            self.receiverMessageTimeLabel.text = convertDateToRelativeFormat(dateString: fatchMessagesDetail.timeAgo ?? "")
            self.receiverAttchmentTimeLabel.text = convertDateToRelativeFormat(dateString: fatchMessagesDetail.timeAgo ?? "")
            let placeholder = UIImage(named: "ic_profile")
            self.receiverProfileImage.sd_setImage(with: URL(string: APIUrl.baseUrl + "/" + (fatchMessagesDetail.from_user?.profile_picture ?? "")), placeholderImage: placeholder, options: [], completed: nil)
            let attachmentUrlString = fatchMessagesDetail.attachment ?? ""
            if fatchMessagesDetail.hasAttachment == false || attachmentUrlString == "" {
                // Text
                self.receiverTextMessageBackView.isHidden = false
                self.receiverVideoHoldView.isHidden = true
                self.receiverImageHoldView.isHidden = true
                setMessageText(fatchMessagesDetail.body ?? "", chatLabel: receiverTextMessageLabel)
                addCopyGesture(to: receiverTextMessageLabel)
                self.receiverAttchmentTimeLabel.isHidden = true
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == false && attachmentUrlString != "" {
                // Video
                self.receiverTextMessageBackView.isHidden = true
                self.receiverVideoHoldView.isHidden = false
                self.receiverImageHoldView.isHidden = true
                generateThumbnail(from: fatchMessagesDetail.attachment ?? "") { image in
                    self.receiverVideoImageHoldView.image = image
                }
                recevierVideo = fatchMessagesDetail.attachment ?? ""
                self.receiverAttchmentTimeLabel.isHidden = false
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == true && attachmentUrlString != "" {
                // Image
                self.receiverTextMessageBackView.isHidden = true
                self.receiverVideoHoldView.isHidden = true
                self.receiverImageHoldView.isHidden = false
                if let image = fatchMessagesDetail.attachment {
                    let placeholder = UIImage(named: "ic_profile")
                    self.receiverImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
                self.receiverAttchmentTimeLabel.isHidden = false
                recevierImage = fatchMessagesDetail.attachment ?? ""
            } else {
                // No Define any one
                self.senderHoldView.isHidden = true
                self.receiverHoldView.isHidden = true
            }
        } else {
            // Recevier UI
            self.senderHoldView.isHidden = false
            self.receiverHoldView.isHidden = true
            self.senderTextMessageBackView.isHidden = false
            self.senderVideoHoldView.isHidden = true
            self.senderImageHoldView.isHidden = true
            self.senderMessageTimeLabel.text = convertDateToRelativeFormat(dateString: fatchMessagesDetail.timeAgo ?? "")
            self.senderAttchmentTimeLabel.text = convertDateToRelativeFormat(dateString: fatchMessagesDetail.timeAgo ?? "")
            let placeholder = UIImage(named: "ic_profile")
            self.senderProfileImage.sd_setImage(with: URL(string: APIUrl.baseUrl + "/" + (fatchMessagesDetail.from_user?.profile_picture ?? "")), placeholderImage: placeholder, options: [], completed: nil)
            let attachmentUrlString = fatchMessagesDetail.attachment ?? ""

            if fatchMessagesDetail.hasAttachment == false || attachmentUrlString == ""{
                // Text
                self.senderTextMessageBackView.isHidden = false
                self.senderVideoHoldView.isHidden = true
                self.senderImageHoldView.isHidden = true
                setMessageText(fatchMessagesDetail.body ?? "", chatLabel: senderTextMessageLabel)
                addCopyGesture(to: senderTextMessageLabel)
                self.senderAttchmentTimeLabel.isHidden = true
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == false  && attachmentUrlString != ""{
                // Video
                self.senderTextMessageBackView.isHidden = true
                self.senderVideoHoldView.isHidden = false
                self.senderImageHoldView.isHidden = true
                generateThumbnail(from: fatchMessagesDetail.attachment ?? "") { image in
                    self.senderVideoImageHoldView.image = image
                }
                senderVideo = fatchMessagesDetail.attachment ?? ""
                self.senderAttchmentTimeLabel.isHidden = false
            } else if isImage(from: fatchMessagesDetail.attachment ?? "") == true  && attachmentUrlString != "" {
                // Image
                self.senderTextMessageBackView.isHidden = true
                self.senderVideoHoldView.isHidden = true
                self.senderImageHoldView.isHidden = false
                if let image = fatchMessagesDetail.attachment {
                    let placeholder = UIImage(named: "ic_profile")
                    self.senderImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
                senderImage = fatchMessagesDetail.attachment ?? ""
                self.senderAttchmentTimeLabel.isHidden = false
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
    
    func setMessageText(_ text: String,chatLabel:UILabel) {
        let attributedString = NSMutableAttributedString(string: text)
        
        // Detect and style URLs
        let types: NSTextCheckingResult.CheckingType = [.link, .phoneNumber]
        let detector = try? NSDataDetector(types: types.rawValue)
        
        detector?.enumerateMatches(in: text, options: [], range: NSRange(location: 0, length: text.utf16.count)) { match, _, _ in
            guard let match = match else { return }
            
            // Add attributes for detected links or phone numbers
            if let url = match.url {
                attributedString.addAttribute(.link, value: url, range: match.range)
            } else if match.resultType == .link {
                let email = (text as NSString).substring(with: match.range)
                attributedString.addAttribute(.link, value: "mailto:\(email)", range: match.range)
            }
        }
        
        chatLabel.attributedText = attributedString
        chatLabel.textColor = UIColor.darkColor
        chatLabel.font = UIFont().regular(for: FontSize.size_13)
        
        // Add tap gesture recognizer
        let tapGesture = CustomTapGestureRecognizer(target: self, action: #selector(labelTapped(_:)))
        tapGesture.associatedLabel = chatLabel
        chatLabel.addGestureRecognizer(tapGesture)
    }
    
    @objc func labelTapped(_ gesture: CustomTapGestureRecognizer) {
        guard let chatLabel = gesture.associatedLabel else { return }
        guard let text = chatLabel.attributedText else { return }
        let layoutManager = NSLayoutManager()
        let textContainer = NSTextContainer(size: chatLabel.bounds.size)
        let textStorage = NSTextStorage(attributedString: text)
        
        textContainer.lineFragmentPadding = 0
        textContainer.lineBreakMode = chatLabel.lineBreakMode
        textContainer.maximumNumberOfLines = chatLabel.numberOfLines
        
        layoutManager.addTextContainer(textContainer)
        textStorage.addLayoutManager(layoutManager)
        
        let location = gesture.location(in: chatLabel)
        let textBoundingBox = layoutManager.usedRect(for: textContainer)
        let textOffset = CGPoint(x: (chatLabel.bounds.size.width - textBoundingBox.size.width) * 0.5 - textBoundingBox.origin.x,
                                 y: (chatLabel.bounds.size.height - textBoundingBox.size.height) * 0.5 - textBoundingBox.origin.y)
        let touchLocation = CGPoint(x: location.x - textOffset.x, y: location.y - textOffset.y)
        
        let index = layoutManager.characterIndex(for: touchLocation, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
        if index < textStorage.length {
            let attributes = textStorage.attributes(at: index, effectiveRange: nil)
            if let link = attributes[.link] as? URL {
                // Handle the URL
                UIApplication.shared.open(link)
            }
        }
    }
    
    func addCopyGesture(to label: UILabel) {
        label.isUserInteractionEnabled = true
        let longPressGesture = UILongPressGestureRecognizer(target: self, action: #selector(copyLabelText(_:)))
        label.addGestureRecognizer(longPressGesture)
    }

    @objc private func copyLabelText(_ gesture: UILongPressGestureRecognizer) {
        guard gesture.state == .began,
              let label = gesture.view as? UILabel,
              let text = label.text else { return }
        UIPasteboard.general.string = text
        
        // Provide feedback (optional)
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}

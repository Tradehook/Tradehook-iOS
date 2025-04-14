//
//  MessageDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 08/10/24.
//

import UIKit
import PhotosUI
import IQKeyboardManagerSwift

var receiverChannelName = ""
var receiverUserId = 0

class MessageDetailsViewController: UIViewController {

    @IBOutlet weak var chatBottomConts: NSLayoutConstraint!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var emptyLabel: UILabel!
    @IBOutlet weak var attachButton: UIButton!
    @IBOutlet weak var sendButton: UIButton!
    @IBOutlet weak var threeDotButton: UIButton!
    @IBOutlet weak var chatTF: UITextField!
    @IBOutlet weak var textFieldHoldView: UIView!
    @IBOutlet weak var chatTableView: UITableView!
    @IBOutlet weak var userProfileImage: UIImageView!
    @IBOutlet weak var onlineStatusImage: UIImageView!
    @IBOutlet weak var onlineStatusLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var reportHoldView: UIView!
    @IBOutlet weak var reportView: ReportView!
    
    var chatViewModule = ChatViewModule()
    var postViewModule = PostViewModule()
    var mediaType = MediaPickerHelper()
    var userViewModule = LoginViewModule()
    var userDetail = UsersListInfo()
    var isNotification = false
    var userId = 0
    var isMessageSending : Bool = false
    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.async {
//            self.setupUI()
            self.userProfileImage.layer.cornerRadius = self.userProfileImage.frame.height / 2
            if self.userId == 0 {
                self.setupUI()
            } else {
                self.getUserDetails()
            }
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("ViewController is being deallocated")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        IQKeyboardManager.shared.enable = false
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(notification:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(notification:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "RefreshMessageScreenData"), object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(RefreshMessageScreenData(notification:)),
                                               name: NSNotification.Name(rawValue: "RefreshMessageScreenData"),
                                               object: nil)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        IQKeyboardManager.shared.enable = true
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
                NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    @objc func keyboardWillShow(notification: Notification) {
        if let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
            chatBottomConts.constant = keyboardFrame.height
            UIView.animate(withDuration: 0.3) {
                self.view.layoutIfNeeded()
            }
            scrollToBottom(animated: false)
        }
    }
    
    @objc func keyboardWillHide(notification: Notification) {
        chatBottomConts.constant = 0
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    @objc func RefreshMessageScreenData(notification: NSNotification) {
        let messageDic = notification.object as! NSDictionary
        let userId = messageDic["UserId"] as? Int ?? 0
        if userId != 0 {
            self.chatViewModule.clearData()
            self.userId = userId
            self.getUserDetails()
        }
    }
    
    func reloadMessageData() {
        self.chatViewModule.clearData()
//        self.ReloadMessages(id: userId )
        self.getUserDetails()
    }
    
    func setupUI () {
        
        chatTableView.showsVerticalScrollIndicator = false
        chatTableView.showsHorizontalScrollIndicator = false
        isMessageDetailShow = true
        
        userProfileImage.layer.cornerRadius = userProfileImage.frame.height / 2
        userNameLabel.text = "\(userDetail.first_name ?? "")" + " " + "\(userDetail.last_name ?? "")"
        
        let placeholder = UIImage(named: "ic_profile")
        self.userProfileImage.sd_setImage(with: URL(string: userDetail.profile_picture ?? ""), placeholderImage: placeholder, options: [], completed: nil)
        
        
        userNameLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.emptyLabel.font = UIFont().regular(for: FontSize.size_16)
        self.emptyLabel.text = "COMEN_HOMEFEED_EMPTY_MESSAGE_SCREEN".localized
        onlineStatusLabel.font = UIFont().regular(for: FontSize.size_13)
        if userDetail.is_logged_in == true {
            onlineStatusLabel.text = "Online"
            onlineStatusImage.image = UIImage(named: "ic_online_flag")
        } else {
            onlineStatusLabel.text = "Offline"
            onlineStatusImage.image = UIImage(named: "ic_offline_flag")
        }
        
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        self.textFieldHoldView.layer.cornerRadius = self.textFieldHoldView.frame.height / 2
        self.textFieldHoldView.borderColor = UIColor.borderColor
        self.textFieldHoldView.borderWidth = 1
        
        self.chatTF.font = UIFont().regular(for: FontSize.size_15)
        self.chatTF.placeholder = "TEXT_YOUR_MESSAGE".localized
        
        self.chatTableView.delegate = self
        self.chatTableView.dataSource = self
        self.chatTableView.register(cellId: .chatTableViewCell)
        self.chatTableView.rowHeight = UITableView.automaticDimension
        self.chatTableView.estimatedRowHeight = 100
        
//        PusherManagerService.shared.connect()
//        PusherManagerService.shared.delegate = self
        PusherManagerService.shared.addDelegate(self)
        
        fetchMessages(id: userDetail.id ?? 0)
        MediaPickerHelper.shared.delegate = self
        
        self.reportView.layer.cornerRadius = 10
        reportView.dismiss =  {
            self.reportHoldView.isHidden = true
        }
        
        reportView.submitTapped =  { reportComment , postId in
            self.userPostReport(modelId: postId, reportComment: reportComment)
        }
        
        pusherConnectionHandler()
    }
    
    // Get User API
    func getUserDetails(){
        let param : [String : Any] = ["user_id" : userId ]
        userLoginModule.getUserProfile(params: param) { data, status, mes in
            if data?.status ?? false {
                if let userDetails = data?.data {
                    self.userDetail.id = userDetails.id
                    self.userDetail.first_name = userDetails.first_name
                    self.userDetail.last_name = userDetails.last_name
                    self.userDetail.profile_picture = userDetails.profile_picture
                    self.userDetail.is_online = userDetails.is_online
                    self.userDetail.is_logged_in = userDetails.is_logged_in
                    self.setupUI()
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Auth End Point
    func authEndPoint(socket_id:String,channel_name:String){
//        showLoder()
        let params: [String: Any] = ["socket_id":socket_id,"channel_name":channel_name]
        chatViewModule.authEndpoint(params: params) { data, status, mes in
//            hideLoader()
            // Check if the response contains valid data
            if let data = data, let receiverId = data.channel_data?.user_id, let auth = data.auth {
                // Now subscribe to the private channel
                
                
            } else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "")
            }
        }
    }
    
    // Fetch Messages Point
    func fetchMessages(id:Int){
        showLoder()
        let params: [String: Any] = ["id":id,"page":self.chatViewModule.pageId,"page_size":self.chatViewModule.pageLimit]
        chatViewModule.fetchMessages(params: params) { data, status, mes in
            if data?.status ?? false {
                if self.chatViewModule.fatchMessageModel.data?.isEmpty == false {
                    self.chatTableView.reloadData()
                    self.scrollToBottom(animated: false)
                    self.emptyLabel.isHidden = true
                    if data?.meta?.total ?? 0 <= self.chatViewModule.fatchMessageModel.data?.count ?? 0 {
                        hideLoader()
                    }
                } else {
                    hideLoader()
                    self.emptyLabel.isHidden = false
                }
            }else {
                hideLoader()
                self.emptyLabel.isHidden = false
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Refresh Messages Point
    func ReloadMessages(id:Int){
        let currentpageNumber : Int = 1
        let params: [String: Any] = ["id":id,"page":currentpageNumber,"page_size":self.chatViewModule.pageLimit]
        chatViewModule.fetchRefreshMessages(params: params) { data, status, mes in
            if data?.status ?? false {
                if self.chatViewModule.fatchMessageModel.data?.isEmpty == false {
                    self.chatTableView.reloadData()
                    self.scrollToBottom(animated: false)
                    self.emptyLabel.isHidden = true

                } else {
                    self.emptyLabel.isHidden = false
                }
            }else {
                self.emptyLabel.isHidden = false
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // send Messages Point
    func sendMessage(file:Data,id:Int,type: String,message: String,temporaryMsgId: String,isVideo: Bool){
//        showLoder()
        let params: [String: Any] = ["id":id,"type":type,"message":message,"temporaryMsgId":temporaryMsgId]
        chatViewModule.sendMessage(params: params, file: file, isVideo: isVideo) { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
                if let messageDetails = data?.data {
                    self.emptyLabel.isHidden = true
                    self.chatTF.text = ""
                    self.isMessageSending = false
//                    self.chatViewModule.fatchMessageModel.data?.append(messageDetails)
                    self.reloadMessageData()
//                    self.chatTableView.reloadData()
//                    self.scrollToBottom(animated: false)
                }
            }else {
                self.chatTF.text = ""
                self.isMessageSending = false
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // delete Conversation API
    func deleteConversation(user_id:Int){
        showLoder()
        let param = ["user_id":user_id] as [String : Any]
        chatViewModule.deleteConversation(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.popViewController()
                    moveToMessageTab?()
                    setActiveStatus(user_id: receiverUserId, status: 2)  // Offline
                    PusherManagerService.shared.unsubscribe(from: receiverChannelName)
//                    PusherManagerService.shared.unsubscribe(from: senderChannelName)
//                    PusherManagerService.shared.pusher.unsubscribeAll()
//                    PusherManagerService.shared.disconnect()
                    isMessageDetailShow = false
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // User Post Report
    func userPostReport(modelId:Int,reportComment:String){
        showLoder()
        let param = ["model_id":modelId,"type":3,"comment":reportComment] as [String : Any]
        postViewModule.userPostReport(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.reportHoldView.isHidden = true
                self.reportView.reportTextView.text = ""
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "" )
//                setActiveStatus(user_id: receiverUserId, status: 2)
//                PusherManagerService.shared.unsubscribe(from: receiverChannelName)
//                PusherManagerService.shared.unsubscribe(from: senderChannelName)
//                PusherManagerService.shared.pusher.unsubscribeAll()
//                PusherManagerService.shared.disconnect()
//                isMessageDetailShow = false
            }else {
                self.reportHoldView.isHidden = true
                self.reportView.reportTextView.text = ""
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Block User API
    func blockUser(user_id:Int){
        showLoder()
        let params: [String: Any] = ["id":user_id,"status":3]
        chatViewModule.blockUser(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.popViewController()
                    moveToMessageTab?()
                    setActiveStatus(user_id: receiverUserId, status: 2) // Offline
                    PusherManagerService.shared.unsubscribe(from: receiverChannelName)
//                    PusherManagerService.shared.unsubscribe(from: senderChannelName)
//                    PusherManagerService.shared.pusher.unsubscribeAll()
//                    PusherManagerService.shared.disconnect()
                    isMessageDetailShow = false
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func scrollToBottom(animated: Bool) {
        let numberOfSections = chatTableView.numberOfSections
        if numberOfSections > 0 {
            let numberOfRows = chatTableView.numberOfRows(inSection: numberOfSections - 1)
            if numberOfRows > 0 {
                let indexPath = IndexPath(row: numberOfRows - 1, section: numberOfSections - 1)
                chatTableView.scrollToRow(at: indexPath, at: .bottom, animated: animated)
            }
        }
    }
    
    func moreOption() {
        let style: UIAlertController.Style = UIDevice.current.userInterfaceIdiom == .pad ? .alert : .actionSheet
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: style)
        
        let cancelAction = UIAlertAction(title: "COMAN_CANCEL".localized, style: .cancel, handler: { (alert: UIAlertAction!) -> Void in
            // cancelAction
            
        })
        
        let reportAction = UIAlertAction(title:  "COMAN_REPORT".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // Report Action
            self.reportView.postId = self.userDetail.id ?? 0
            self.reportHoldView.isHidden = false
        })
        
        let blockAction = UIAlertAction(title:  "COMAN_BLOCK".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // blockAction
            self.blockUser(user_id: self.userDetail.id ?? 0)
        })
        
        let deleteChat = UIAlertAction(title:  "COMAN_DELETE_CHAT".localized , style: .default, handler: { (alert: UIAlertAction!) -> Void in
            // deleteChat
            self.deleteConversation(user_id: self.userDetail.id ?? 0)
        })
        
        alertController.addAction(cancelAction)
        alertController.addAction(reportAction)
        alertController.addAction(blockAction)
        alertController.addAction(deleteChat)
        
        
        if let popoverController = alertController.popoverPresentationController {
            popoverController.sourceView = threeDotButton
        }
        
        self.present(alertController, animated: true, completion: nil)
    }
    
    func pusherConnectionHandler() {
        receiverChannelName = "tapdigi-tradehook.\(userDetail.id ?? 0)"
        receiverUserId = userDetail.id ?? 0
        setActiveStatus(user_id: receiverUserId, status: 1) // Online
        PusherManagerService.shared.unsubscribe(from: receiverChannelName)
        
        
        
        DispatchQueue.main.async {
            // Subscribe to the Public channel using PusherManagerService == Receiver Channel
            if let _ = PusherManagerService.shared.subscribe(to: receiverChannelName) {
            }
            
            PusherManagerService.shared.bind(to: receiverChannelName, eventName: "messaging") { data in
                if let messageData = data {
                    print("Susccess Full Bind Call Receiver ")
                    self.handleReceivedData(messageData.data ?? "")
                }
            }
            
            PusherManagerService.shared.bind(to: senderChannelName, eventName: "messaging") { data in
                print("Susccess Full Bind Call Sender")
                if let messageData = data {
                    self.handleReceivedData(messageData.data ?? "")
                }
            }
            
            PusherManagerService.shared.bind(to: receiverChannelName, eventName: "client-deleteConversation") { data in
                self.chatViewModule.fatchMessageModel.data?.removeAll()
                self.chatTableView.reloadData()
                self.emptyLabel.isHidden = false
            }
            
            PusherManagerService.shared.bind(to: receiverChannelName, eventName: "user_status_offline") { data in
                self.onlineStatusLabel.text = "Offline"
                self.onlineStatusImage.image = UIImage(named: "ic_offline_flag")
            }
            
            PusherManagerService.shared.bind(to: receiverChannelName, eventName: "user_status_online") { data in
                self.onlineStatusLabel.text = "Online"
                self.onlineStatusImage.image = UIImage(named: "ic_online_flag")
            }
        }
    }
    
    @IBAction func attachButtonAction(_ sender: Any) {
        MediaPickerHelper.shared.presentCamera(on: self,isBothSelecred: true)
    }
    
    @IBAction func threeDotButtonAction(_ sender: Any) {
        moreOption()
    }
    
    @IBAction func sendButtonAction(_ sender: Any) {
        if chatTF.text?.isEmpty == false{
            if chatTF.isTextWithoutWhitespace(chatTF.text ?? "") && isMessageSending == false {
                self.isMessageSending = true
                sendMessage(file: Data(), id: userDetail.id ?? 0, type: "user", message: chatTF.text ?? "", temporaryMsgId: UUID().uuidString, isVideo: false)
            }
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        PusherManagerService.shared.removeDelegate(self)
        self.popViewController()
        moveToMessageTab?()
        setActiveStatus(user_id: receiverUserId, status: 2)  // Offline
        PusherManagerService.shared.unsubscribe(from: receiverChannelName)
//        PusherManagerService.shared.unsubscribe(from: senderChannelName)
//        PusherManagerService.shared.pusher.unsubscribeAll()
//        PusherManagerService.shared.disconnect()
        isMessageDetailShow = false
    }
}

extension MessageDetailsViewController : UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return chatViewModule.fatchMessageModel.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = chatTableView.dequeue(cellId: .chatTableViewCell, indexPath: indexPath) as! ChatTableViewCell
        if let messageDetails = chatViewModule.fatchMessageModel.data?[indexPath.row] {
            cell.setupChatUI(indexPath: indexPath, fatchMessagesDetail: messageDetails)
            cell.delegate = self
        }
        
        if !chatViewModule.thisAPILastPage {
            if (indexPath.row + 1) == chatViewModule.fatchMessageModel.data?.count {
                chatViewModule.pageId += 1
                fetchMessages(id: userDetail.id ?? 0)
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

extension MessageDetailsViewController : PusherManagerServiceDelgate {
    func pusherManagerDidConnect(_ manager: PusherManagerService) {
        
        authEndPoint(socket_id: PusherManagerService.shared.pusher.connection.socketId ?? "", channel_name: "private-chatify.\(userDetail.id ?? 0)")
//
//
//        authEndPoint(socket_id: PusherManagerService.shared.pusher.connection.socketId ?? "", channel_name: "private-chatify.\(currentUserId)")
        
        
    }
    
    func pusherManagerDidDisconnect(_ manager: PusherManagerService) {
//        PusherManagerService.shared.connect()
//        PusherManagerService.shared.connect()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { // Add a delay before reconnecting
            if !PusherManagerService.shared.isConnected { // Ensure it’s not already connected
                print("Reconnecting Pusher...")
                PusherManagerService.shared.connect()
            }
        }
    }
    
    private func handleReceivedData(_ data: Any) {
        // Check if data is a valid string
        guard let dataString = data as? String else {
            print("Invalid data format")
            return
        }

        do {
            // Parse JSON string to a dictionary
            guard let dataDict = try JSONSerialization.jsonObject(with: Data(dataString.utf8), options: []) as? [String: Any] else {
                print("Failed to parse JSON string to dictionary")
                return
            }

            // Convert dictionary to JSON data
            let jsonData = try JSONSerialization.data(withJSONObject: dataDict, options: [])
            
            // Decode JSON data into the Message model
            var message = try JSONDecoder().decode(FatchMessagesDetail.self, from: jsonData)
            
            let exists = chatViewModule.fatchMessageModel.data?.contains{ $0.id == message.id}
            if exists == false && message.id != nil {
                // Add to the list of received messages
                if message.from_id != userDetail.id {
                    message.isSender = true
                } else {
                    message.isSender = false
                }
                chatViewModule.fatchMessageModel.data?.append(message)
                print("Counter",chatViewModule.fatchMessageModel.data?.count ?? 0)
                self.emptyLabel.isHidden = true
                self.chatTF.text = ""
    //                    self.chatViewModule.fatchMessageModel.data?.append(messageDetails)
                self.chatTableView.reloadData()
                self.scrollToBottom(animated: false)
                print("Message received: \(message)")
            }

        } catch {
            print("Failed to decode message: \(error.localizedDescription)")
        }
    }
}

extension MessageDetailsViewController: MediaPickerDelegate {
    func selectedVideo(_ video: URL, fileName: String) {
        let outputMp4URL = self.getDocumentsDirectory().appendingPathComponent("\(UUID().uuidString) output.mp4")
        self.convertMovToMp4(inputURL: video, outputURL: outputMp4URL) { success, error in
            do {
                if success {
                    do {
                        let data = try Data(contentsOf: outputMp4URL)
                        self.sendMessage(file: data, id: self.userDetail.id ?? 0, type: "user", message: self.chatTF.text ?? "", temporaryMsgId: UUID().uuidString, isVideo: true)
                    } catch {
                        print("Error loading data: \(error)")
                    }
                }
            }
        }
    }
    
    func selectedImages(_ images: UIImage, fileName: String) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
            sendMessage(file: imageData, id: userDetail.id ?? 0, type: "user", message: chatTF.text ?? "", temporaryMsgId: UUID().uuidString, isVideo: false)
        }
    }
    
    func selectedFile(_ file: URL) {
        
    }
    
    func convertMovToMp4(inputURL: URL, outputURL: URL, completion: @escaping (Bool, Error?) -> Void) {
        let fileSize = getFileSize(for: inputURL)
        
        // Check if the file size is greater than 25 MB (10 * 1024 * 1024 bytes)
        if fileSize > 25 * 1024 * 1024 {
            DispatchQueue.main.async {
                hideLoader()
                self.showAlert(title: "COMEN_ALERT".localized , message: "The video file is larger than 25 MB. Please select a smaller file.")
            }
            completion(false, nil) // Call completion with failure
            return
        }
        
        
        let asset = AVAsset(url: inputURL)

        // Check if the asset is playable
        if !asset.isPlayable {
            hideLoader()
            print("The asset is not playable, check the file format")
            completion(false, nil)
            return
        }

        // AVAssetExportPresetLowQuality  AVAssetExportPresetMediumQuality  AVAssetExportPreset1920x1080` (for HD)   AVAssetExportPreset1280x720` (for a balance of quality and size)
        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPreset1280x720) else {
            hideLoader()
            print("Could not create AVAssetExportSession")
            completion(false, nil)
            return
        }

        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mp4
        exportSession.shouldOptimizeForNetworkUse = false // Optional, set to true if needed

        // Remove existing file if necessary
        if FileManager.default.fileExists(atPath: outputURL.path) {
            do {
                try FileManager.default.removeItem(at: outputURL)
            } catch {
                hideLoader()
                print("Error removing existing file: \(error.localizedDescription)")
            }
        }

        exportSession.exportAsynchronously {
            switch exportSession.status {
            case .completed:
                print("Conversion successful!")
                completion(true, nil)
            case .failed:
                if let error = exportSession.error {
                    print("Conversion failed with error: \(error.localizedDescription)")
                    completion(false, error)
                }
            case .cancelled:
                print("Conversion cancelled")
                completion(false, nil)
            default:
                break
            }
        }
    }
    
    // Helper function to get the file size
    func getFileSize(for url: URL) -> Int64 {
        do {
            let fileAttributes = try FileManager.default.attributesOfItem(atPath: url.path)
            if let fileSize = fileAttributes[FileAttributeKey.size] as? Int64 {
                return fileSize
            } else {
                return 0
            }
        } catch {
            print("Error retrieving file size: \(error.localizedDescription)")
            return 0
        }
    }
    
    // Helper function to get the documents directory
    func getDocumentsDirectory() -> URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0]
    }
}

extension MessageDetailsViewController: ChatTableViewCellDelegate {
    func recevierImageButtonAction(imageURL: String) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
            return
        }
        vc.imageURL = imageURL
        vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
        self.present(vc, animated: true, completion: nil)
    }
    
    func recevierVideoPlayButtonAction(videoURL : String) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
            return
        }
        vc.videoURL = videoURL
        vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
        self.present(vc, animated: true, completion: nil)
    }
    
    func senderImageButtonAction(imageURL: String) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
            return
        }
        vc.imageURL = imageURL
        vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
        self.present(vc, animated: true, completion: nil)
    }
    
    func senderVideoPlayButtonAction(videoURL : String) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .photoFullDisplayViewController) as? PhotoFullDisplayViewController else {
            return
        }
        vc.videoURL = videoURL
        vc.modalPresentationStyle = .fullScreen // Optional: Set presentation style
        self.present(vc, animated: true, completion: nil)
    }
}

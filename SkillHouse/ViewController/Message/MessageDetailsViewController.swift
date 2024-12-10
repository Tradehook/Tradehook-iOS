//
//  MessageDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 08/10/24.
//

import UIKit

class MessageDetailsViewController: UIViewController {

    @IBOutlet weak var topHoldView: UIView!
    
    @IBOutlet weak var attachButton: UIButton!
    @IBOutlet weak var sendButton: UIButton!
    @IBOutlet weak var chatTF: UITextField!
    @IBOutlet weak var textFieldHoldView: UIView!
    @IBOutlet weak var chatTableView: UITableView!
    @IBOutlet weak var userProfileImage: UIImageView!
    @IBOutlet weak var onlineStatusImage: UIImageView!
    @IBOutlet weak var onlineStatusLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    
    var chatViewModule = ChatViewModule()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        userProfileImage.layer.cornerRadius = userProfileImage.frame.height / 2
        userNameLabel.text = "Ann Chovey"
        userNameLabel.font = UIFont().Bold(for: FontSize.size_16)
        onlineStatusLabel.font = UIFont().regular(for: FontSize.size_13)
        onlineStatusLabel.text = "Online"
        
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
        
        PusherManagerService.shared.connect()
        PusherManagerService.shared.delegate = self
        
        fetchMessages(id: 151)
        
    }
    
    // Auth End Point
    func authEndPoint(socket_id:String,channel_name:String){
        showLoder()
        let params: [String: Any] = ["socket_id":socket_id,"channel_name":channel_name]
        chatViewModule.authEndpoint(params: params) { data, status, mes in
            hideLoader()
            let pusherDetails =  PusherManagerService.shared.subscribe(to: "chatify.1") // Reciver
            let pusherDetailss =  PusherManagerService.shared.subscribe(to: "chatify.66") // Sender
            
            pusherDetails?.bind(eventName: "pusher:subscribe") { data in
                print("Subscription succeeded with data: \(data)")
            }
            
            pusherDetailss?.bind(eventName: "pusher:subscribe") { data in
                print("Subscription succeeded with data: \(data)")
            }
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Fetch Messages Point
    func fetchMessages(id:Int){
        showLoder()
        let params: [String: Any] = ["id":id]
        chatViewModule.fetchMessages(params: params) { data, status, mes in
            hideLoader()
            self.chatTableView.reloadData()
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // send Messages Point
    func sendMessage(file:Data,id:Int,type: String,message: String,temporaryMsgId: String){
        showLoder()
        let params: [String: Any] = ["file":file,"id":id,"type":type,"message":message,"temporaryMsgId":temporaryMsgId]
        chatViewModule.sendMessage(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }

    @IBAction func attachButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func threeDotButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func sendButtonAction(_ sender: Any) {
        sendMessage(file: Data(), id: 1, type: "user", message: chatTF.text ?? "", temporaryMsgId: UUID().uuidString)
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
}

extension MessageDetailsViewController : UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return chatViewModule.fatchMessageModel.messages?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = chatTableView.dequeue(cellId: .chatTableViewCell, indexPath: indexPath) as! ChatTableViewCell
        if let messageDetails = chatViewModule.fatchMessageModel.messages?[indexPath.row] {
            cell.setupChatUI(indexPath: indexPath, fatchMessagesDetail: messageDetails)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

extension MessageDetailsViewController : PusherManagerServiceDelgate {
    func pusherManagerDidConnect(_ manager: PusherManagerService) {
        
        authEndPoint(socket_id: PusherManagerService.shared.pusher.connection.socketId ?? "", channel_name: "chatify.1")
        
        
        
        
        
    
//        print(pusherDetails?.subscribed ?? "")
//        // Trigger a client event
//        let messageData: [String: Any] = [
//            "sender": "John",
//            "message": "Hello, this is a client-triggered event!"
//        ]
//        
//        PusherManagerService.shared.triggerClientEvent(
//            on: pusherDetails?.name ?? "",
//            eventName: "client-new-message",
//            data: messageData
//        )
    }
    
    func pusherManagerDidDisconnect(_ manager: PusherManagerService) {
        
    }
}

//
//  MessageViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit
import SocketIO

class MessageViewController: UIViewController {

    @IBOutlet weak var notificationCounterLabel: UILabel!
    @IBOutlet weak var messageListTableView: UITableView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var searchBarHoldView: UIView!
    @IBOutlet weak var emptyLabel: UILabel!
    
    var chatViewModule = ChatViewModule()
    let refreshControl = UIRefreshControl()
    var WorkItem : DispatchWorkItem?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        PusherManagerService.shared.addDelegate(self)
        setupUI()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
//        SocketManagerService.shared.disconnect()
    }
    
    func setupUI () {
        self.notificationCounterLabel.font = UIFont().Bold(for: .size_12)
        self.notificationCounterLabel.layer.cornerRadius = self.notificationCounterLabel.frame.height / 2
        self.notificationCounterLabel.layer.masksToBounds = true
        self.notificationCounterLabel.layer.borderColor = UIColor.white.cgColor
        self.notificationCounterLabel.layer.borderWidth = 1
        
        self.searchBarHoldView.layer.cornerRadius = self.searchBarHoldView.frame.height / 2
        holdView.layer.cornerRadius = 30
        holdView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        messageListTableView.delegate = self
        messageListTableView.dataSource = self
        messageListTableView.register(cellId: .messageListTableViewCell)
        
        self.emptyLabel.font = UIFont().regular(for: FontSize.size_16)
        self.emptyLabel.text = "COMEN_HOMEFEED_EMPTY_MESSAGE".localized
        
        messageListTableView.showsVerticalScrollIndicator = false
        messageListTableView.showsHorizontalScrollIndicator = false
        
        searchTF.attributedPlaceholder = NSAttributedString(
            string: "SEARCH_FOR_A_MESSAGE".localized,
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.appWhite ]
        )
        
        DispatchQueue.main.async {
            self.chatWithFriendUserList(search: self.searchTF.text ?? "",loaderShow: false)
        }
        setupRefreshControl()
        searchTF.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
    }
    
    func setupNavNotificationCount() {
        self.notificationCounterLabel.text = String(notificationCounter)
        self.notificationCounterLabel.isHidden = notificationCounter > 0 ? false : true
    }
    
    @objc func textFieldDidChange(textField: UITextField){
        WorkItem?.cancel()
        let NowWorkItem = DispatchWorkItem{
            self.chatViewModule.clearDatachatWithFrdList()
            self.messageListTableView.reloadData()
            self.chatWithFriendUserList(search: self.searchTF.text ?? "")
        }
        WorkItem = NowWorkItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: NowWorkItem)
    }
    
    func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        messageListTableView.refreshControl = refreshControl
    }
    
    @objc private func refreshData(_ sender: Any) {
        chatViewModule.clearDatachatWithFrdList()
        chatWithFriendUserList(search: self.searchTF.text ?? "",loaderShow: false)
    }
    
    // Fetch Messages Point
    func chatWithFriendUserList(search: String,loaderShow:Bool = true){
        if loaderShow {
            showLoder()
        }
        let params: [String: Any] = ["term":search ]
        chatViewModule.chatWithFriendUserList(params: params) { data, status, mes in
            if loaderShow {
                hideLoader()
            }
            self.refreshControl.endRefreshing()
            if data?.status ?? false {
                if self.chatViewModule.chatWithFrdList.data?.isEmpty == false {
                    self.messageListTableView.reloadData()
                    self.messageListTableView.isHidden = false
                    self.emptyLabel.isHidden = true
                } else {
                    self.messageListTableView.isHidden = true
                    self.emptyLabel.isHidden = false
                }
            }else {
                self.emptyLabel.isHidden = false
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    
    func mapFilterSetup (isMap: Bool) {
        if isMap {
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .MapListingViewController) as? MapListingViewController else {
                return
            }
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.present(vc, animated: false, completion: nil)
        } else {
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingViewController) as? JobListingViewController else {
                return
            }
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.present(vc, animated: false, completion: nil)
        }
    }
    
    @IBAction func friendRequestMoveButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ConnectionListManageViewController) as? ConnectionListManageViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func addConnection(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .AddConnectionViewController) as? AddConnectionDetailsViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        mapFilterSetup(isMap: isMapSelected)
    }
    
    @IBAction func sideBarButtonAction(_ sender: Any) {
        self.popViewController()
    }
//    @IBAction func sideBarButtonAction(_ sender: Any) {
//        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .SideMenuViewController) as? SideMenuViewController else {
//            return
//        }
//        let transition = CATransition()
//        transition.duration = 0.3
//        transition.type = CATransitionType.moveIn
//        transition.subtype = CATransitionSubtype.fromLeft
//        self.navigationController?.view.layer.add(transition, forKey: nil)
//        self.navigationController?.pushViewController(vc, animated: true)
//    }
}

extension MessageViewController : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return chatViewModule.chatWithFrdList.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = messageListTableView.dequeue(cellId: .messageListTableViewCell, indexPath: indexPath) as! MessageListTableViewCell
        if let messageInfo = chatViewModule.chatWithFrdList.data?[indexPath.row] {
            cell.setupUI(indexPath: indexPath,messageDetails: messageInfo)
        }
        
//        if !chatViewModule.chatWithFrdListAPILastPage {
//            if (indexPath.row + 1) == chatViewModule.chatWithFrdList.data?.count {
//                chatViewModule.chatWithFrdListpageId += 1
//                self.chatWithFriendUserList(search: self.searchTF.text ?? "")
//            }
//        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 105
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MessageDetailsViewController) as? MessageDetailsViewController else {
            return
        }
        
        // not receiving data properly
        if chatViewModule.chatWithFrdList.data?[indexPath.row].isSender == true {
            var userInfo = UsersListInfo()
            userInfo.first_name = chatViewModule.chatWithFrdList.data?[indexPath.row].to_user?.name
            userInfo.profile_picture =  APIUrl.baseUrl + "/" + (chatViewModule.chatWithFrdList.data?[indexPath.row].to_user?.profile_picture ?? "")
            userInfo.id = chatViewModule.chatWithFrdList.data?[indexPath.row].to_user?.id
            userInfo.is_online = chatViewModule.chatWithFrdList.data?[indexPath.row].is_online
            userInfo.is_logged_in = chatViewModule.chatWithFrdList.data?[indexPath.row].is_logged_in
            vc.userId = chatViewModule.chatWithFrdList.data?[indexPath.row].to_user?.id ?? 0
            vc.userDetail = userInfo
        } else {
            var userInfo = UsersListInfo()
            userInfo.first_name = chatViewModule.chatWithFrdList.data?[indexPath.row].from_user?.name
            userInfo.profile_picture =  APIUrl.baseUrl + "/" + (chatViewModule.chatWithFrdList.data?[indexPath.row].from_user?.profile_picture ?? "")
            userInfo.id = chatViewModule.chatWithFrdList.data?[indexPath.row].from_user?.id
            userInfo.is_online = chatViewModule.chatWithFrdList.data?[indexPath.row].is_online
            userInfo.is_logged_in = chatViewModule.chatWithFrdList.data?[indexPath.row].is_logged_in
            vc.userId = chatViewModule.chatWithFrdList.data?[indexPath.row].from_user?.id ?? 0
            vc.userDetail = userInfo
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}


extension MessageViewController: PusherManagerServiceDelgate {
    func pusherManagerDidConnect(_ manager: PusherManagerService) {
        print("Pusher Connected in ChatViewController")
        if let _ = PusherManagerService.shared.subscribe(to: senderChannelName) {
        }
        
        PusherManagerService.shared.bind(to: senderChannelName, eventName: "new_contact_update") { data in
            self.chatViewModule.clearDatachatWithFrdList()
            self.chatWithFriendUserList(search: self.searchTF.text ?? "",loaderShow: false)
        }
    }

    func pusherManagerDidDisconnect(_ manager: PusherManagerService) {
        print("Pusher Disconnected in ChatViewController")
//        PusherManagerService.shared.connect()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { // Add a delay before reconnecting
            if !PusherManagerService.shared.isConnected { // Ensure it’s not already connected
                print("Reconnecting Pusher...")
                PusherManagerService.shared.connect()
            }
        }
    }
}

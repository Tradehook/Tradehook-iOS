//
//  MessageViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit
import SocketIO

class MessageViewController: UIViewController {

    @IBOutlet weak var messageListTableView: UITableView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var searchBarHoldView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
//        SocketManagerService.shared.disconnect()
    }
    
    func setupUI () {
        self.searchBarHoldView.layer.cornerRadius = self.searchBarHoldView.frame.height / 2
        holdView.layer.cornerRadius = 30
        holdView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        messageListTableView.delegate = self
        messageListTableView.dataSource = self
        messageListTableView.register(cellId: .messageListTableViewCell)
        
        messageListTableView.showsVerticalScrollIndicator = false
        messageListTableView.showsHorizontalScrollIndicator = false
        
        searchTF.attributedPlaceholder = NSAttributedString(
            string: "SEARCH_PLACEHOLDER".localized,
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.appWhite ]
        )
        
//        // Connect to the socket
//        SocketManagerService.shared.connect()
//        
//        // Listen for an event
//        SocketManagerService.shared.on(event: "message") { data, ack in
//            if let message = data.first as? String {
//                print("Received message: \(message)")
//            }
//        }
//        
//        // Send a message to the server
//        SocketManagerService.shared.emit(event: "message", data: ["text": "Hello, server!"])
        
        PusherManagerService.shared.connect()
        PusherManagerService.shared.delegate = self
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
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .SideMenuViewController) as? SideMenuViewController else {
            return
        }
        let transition = CATransition()
        transition.duration = 0.3
        transition.type = CATransitionType.moveIn
        transition.subtype = CATransitionSubtype.fromLeft
        self.navigationController?.view.layer.add(transition, forKey: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension MessageViewController : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = messageListTableView.dequeue(cellId: .messageListTableViewCell, indexPath: indexPath) as! MessageListTableViewCell
        cell.setupUI(indexPath: indexPath)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 105
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MessageDetailsViewController) as? MessageDetailsViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension MessageViewController : PusherManagerServiceDelgate {
    func pusherManagerDidConnect(_ manager: PusherManagerService) {
        
        let pusherDetails =  PusherManagerService.shared.subscribe(to: "private-chatify.152")
        
        
        PusherManagerService.shared.bind(to: pusherDetails?.name ?? "", eventName: "subscription_succeeded") { data in
            if let eventData = data as? [String: Any] {
                print("Received event data pusher:subscription_succeeded: \(eventData)")
            }
        }
        
        PusherManagerService.shared.bind(to: pusherDetails?.name ?? "", eventName: "subscription_error") { data in
            if let eventData = data as? [String: Any] {
                print("Received event data pusher:subscription_error: \(eventData)")
            }
        }
        print(pusherDetails?.subscribed ?? "")
        // Trigger a client event
        let messageData: [String: Any] = [
            "sender": "John",
            "message": "Hello, this is a client-triggered event!"
        ]
        
        PusherManagerService.shared.triggerClientEvent(
            on: pusherDetails?.name ?? "",
            eventName: "client-new-message",
            data: messageData
        )
    }
    
    func pusherManagerDidDisconnect(_ manager: PusherManagerService) {
        
    }
    
    
}

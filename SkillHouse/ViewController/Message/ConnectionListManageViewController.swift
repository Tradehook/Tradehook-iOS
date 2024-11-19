//
//  ConnectionListManageViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/11/24.
//

import UIKit

class ConnectionListManageViewController: UIViewController {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var friendListButton: UIButton!
    @IBOutlet weak var friendRequestListButton: UIButton!
    @IBOutlet weak var connectionListManageTableView: UITableView!
    
    var isFriendListSelecved: Bool = true
    var connectionViewModule = ConnectionViewModule()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        self.friendListButton.layer.cornerRadius = self.friendListButton.layer.frame.height / 2
        self.friendRequestListButton.layer.cornerRadius = self.friendRequestListButton.layer.frame.height / 2
        
        self.friendListButton.layer.backgroundColor = UIColor.white.cgColor
        self.friendListButton.setTitleColor(.darkGray, for: .normal)
        self.friendListButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        
        self.friendRequestListButton.layer.backgroundColor = UIColor.darkBlue.cgColor
        self.friendRequestListButton.setTitleColor(.white, for: .normal)
        self.friendRequestListButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        
        self.connectionListManageTableView.delegate = self
        self.connectionListManageTableView.dataSource = self
        self.connectionListManageTableView.register(cellId: .friendRequestTableViewCell)
        self.connectionListManageTableView.register(cellId: .messageListTableViewCell)
        
        connectionListManageTableView.showsVerticalScrollIndicator = false
        connectionListManageTableView.showsHorizontalScrollIndicator = false
        
        holdView.layer.cornerRadius = 30
        holdView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
    }
    
    // remove Connection
    func removeConnection(connection_id:Int){
        showLoder()
        var params: [String: Any] = ["id":connection_id]
        connectionViewModule.removeConnection(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Accept/Reject connection
    func acceptRejectConnection(connection_id:Int,status:Int){
        showLoder()
        var params: [String: Any] = ["id":connection_id,"status":status]
        connectionViewModule.connectionAcceptOrRejected(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func notificationButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func friendListButtonAction(_ sender: Any) {
        self.isFriendListSelecved = true
        self.friendListButton.layer.backgroundColor = UIColor.white.cgColor
        self.friendListButton.setTitleColor(.darkGray, for: .normal)
        
        self.friendRequestListButton.layer.backgroundColor = UIColor.darkBlue.cgColor
        self.friendRequestListButton.setTitleColor(.white, for: .normal)
        
        self.connectionListManageTableView.reloadData()
    }
    
    @IBAction func friendRequestButtonAction(_ sender: Any) {
        self.isFriendListSelecved = false
        self.friendRequestListButton.layer.backgroundColor = UIColor.white.cgColor
        self.friendRequestListButton.setTitleColor(.darkGray, for: .normal)
        
        self.friendListButton.layer.backgroundColor = UIColor.darkBlue.cgColor
        self.friendListButton.setTitleColor(.white, for: .normal)
        
        self.connectionListManageTableView.reloadData()
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
    
}

extension ConnectionListManageViewController : UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isFriendListSelecved {
            return 10
        } else {
            return 10
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if isFriendListSelecved {
            let cell = connectionListManageTableView.dequeue(cellId: .messageListTableViewCell, indexPath: indexPath) as! MessageListTableViewCell
            cell.setupUI(indexPath: indexPath,isFriendList: true)
            return cell
        } else {
            let cell = connectionListManageTableView.dequeue(cellId: .friendRequestTableViewCell, indexPath: indexPath) as! FriendRequestTableViewCell
            cell.setupUI(indexPath: indexPath)
            cell.delegate = self
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 106
    }
}

extension ConnectionListManageViewController : FriendRequestTableViewCellEventDelegate {
    func didTapAcceptButton(connectionId: Int) {
        self.acceptRejectConnection(connection_id: connectionId, status: 1)
    }
    
    func didTapClose(connectionId: Int) {
        self.acceptRejectConnection(connection_id: connectionId, status: 2)
    }

}

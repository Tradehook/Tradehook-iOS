//
//  ConnectionListManageViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/11/24.
//

import UIKit

class ConnectionListManageViewController: UIViewController {

    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var friendListButton: UIButton!
    @IBOutlet weak var friendRequestListButton: UIButton!
    @IBOutlet weak var connectionListManageTableView: UITableView!
    
    var isFriendListSelecved: Bool = true
    var connectionViewModule = ConnectionViewModule()
    let refreshControl = UIRefreshControl()
    var isNotification = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI () {
        self.friendListButton.layer.cornerRadius = self.friendListButton.layer.frame.height / 2
        self.friendRequestListButton.layer.cornerRadius = self.friendRequestListButton.layer.frame.height / 2
        
        if isNotification == false {
            isFriendListSelecved = true
            self.friendListButton.layer.backgroundColor = UIColor.white.cgColor
            self.friendListButton.setTitleColor(UIColor.darkColor, for: .normal)
            self.friendListButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
            
            getConnectionList(statusValue: 1)
            self.friendRequestListButton.layer.backgroundColor = UIColor.darkBlue.cgColor
            self.friendRequestListButton.setTitleColor(.white, for: .normal)
            self.friendRequestListButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        } else {
            isFriendListSelecved = false
            self.friendRequestListButton.layer.backgroundColor = UIColor.white.cgColor
            self.friendRequestListButton.setTitleColor(UIColor.darkColor, for: .normal)
            self.friendRequestListButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
            getConnectionList(statusValue: 2)
            self.friendListButton.layer.backgroundColor = UIColor.darkBlue.cgColor
            self.friendListButton.setTitleColor(.white, for: .normal)
            self.friendListButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        }
        
        self.connectionListManageTableView.delegate = self
        self.connectionListManageTableView.dataSource = self
        self.connectionListManageTableView.register(cellId: .friendRequestTableViewCell)
        self.connectionListManageTableView.register(cellId: .messageListTableViewCell)
        
        connectionListManageTableView.showsVerticalScrollIndicator = false
        connectionListManageTableView.showsHorizontalScrollIndicator = false
        
        holdView.layer.cornerRadius = 30
        holdView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
       
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_FRIENDLIST_EMPTY_MESSAGE".localized
        setupRefreshControl()
    }
    
    func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        connectionListManageTableView.refreshControl = refreshControl
    }
    
    @objc private func refreshData(_ sender: Any) {
        if isFriendListSelecved {
            connectionViewModule.friendListClearData()
            getConnectionList(statusValue: 1,loaderShow: false)
        } else {
            connectionViewModule.friendRequestListClearData()
            getConnectionList(statusValue: 2,loaderShow: false)
        }
    }
    
    // Get Connection List
    func getConnectionList(statusValue:Int,loaderShow:Bool = true){
//        1 == Accepted
//        0 == Pending
        if loaderShow {
            showLoder()
        }
        let params : [String: Any] = ["status":statusValue]
        connectionViewModule.getConnectionModule(params: params,status: statusValue) { data, status, mes in
            hideLoader()
            self.refreshControl.endRefreshing()
            if data?.status ?? false {
                if statusValue == 1 {
                    if self.connectionViewModule.friendListDetails.data?.isEmpty == false {
                        self.connectionListManageTableView.reloadData()
                        self.errorLabel.isHidden = true
                        self.connectionListManageTableView.isHidden = false
                    } else {
                        self.errorLabel.isHidden = false
                        self.errorLabel.text = "COMEN_FRIENDLIST_EMPTY_MESSAGE".localized
                        self.connectionListManageTableView.isHidden = true
                    }
                } else {
                    if self.connectionViewModule.friendRequestListDetails.data?.isEmpty == false {
                        self.connectionListManageTableView.reloadData()
                        self.errorLabel.isHidden = true
                        self.connectionListManageTableView.isHidden = false
                    } else {
                        self.errorLabel.isHidden = false
                        self.errorLabel.text = "COMEN_FRIENDREQUEST_EMPTY_MESSAGE".localized
                        self.connectionListManageTableView.isHidden = true
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    
    // remove Connection
    func removeConnection(connection_id:Int,index:Int){
        showLoder()
        let params: [String: Any] = ["id":connection_id]
        connectionViewModule.removeConnection(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.connectionViewModule.friendListDetails.data?.remove(at: index)
                    self.connectionListManageTableView.reloadData()
                    
                    if self.connectionViewModule.friendListDetails.data?.isEmpty == true {
                        self.errorLabel.isHidden = false
                        self.errorLabel.text = "COMEN_FRIENDLIST_EMPTY_MESSAGE".localized
                        self.connectionListManageTableView.isHidden = true
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Accept/Reject connection
    func acceptRejectConnection(connection_id:Int,status:Int,index:Int){
        showLoder()
        let params: [String: Any] = ["id":connection_id,"status":status]
        connectionViewModule.connectionAcceptOrRejected(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.connectionViewModule.friendRequestListDetails.data?.remove(at: index)
                    self.connectionListManageTableView.reloadData()
                    
                    if self.connectionViewModule.friendRequestListDetails.data?.isEmpty == true {
                        self.errorLabel.isHidden = false
                        self.errorLabel.text = "COMEN_FRIENDREQUEST_EMPTY_MESSAGE".localized
                        self.connectionListManageTableView.isHidden = true
                    }
                }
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
        self.friendListButton.setTitleColor(UIColor.darkColor, for: .normal)
        
        self.friendRequestListButton.layer.backgroundColor = UIColor.darkBlue.cgColor
        self.friendRequestListButton.setTitleColor(.white, for: .normal)
        
        if self.connectionViewModule.friendListDetails.data?.isEmpty == false {
            self.connectionListManageTableView.reloadData()
            self.errorLabel.isHidden = true
            self.connectionListManageTableView.isHidden = false
        } else {
            self.errorLabel.isHidden = false
            self.errorLabel.text = "COMEN_FRIENDLIST_EMPTY_MESSAGE".localized
            self.connectionListManageTableView.isHidden = true
            getConnectionList(statusValue: 1)
        }
    }
    
    @IBAction func friendRequestButtonAction(_ sender: Any) {
        self.isFriendListSelecved = false
        self.friendRequestListButton.layer.backgroundColor = UIColor.white.cgColor
        self.friendRequestListButton.setTitleColor(UIColor.darkColor, for: .normal)
        
        self.friendListButton.layer.backgroundColor = UIColor.darkBlue.cgColor
        self.friendListButton.setTitleColor(.white, for: .normal)

        if self.connectionViewModule.friendRequestListDetails.data?.isEmpty == false {
            self.connectionListManageTableView.reloadData()
            self.errorLabel.isHidden = true
            self.connectionListManageTableView.isHidden = false
        } else {
            self.errorLabel.isHidden = false
            self.errorLabel.text = "COMEN_FRIENDREQUEST_EMPTY_MESSAGE".localized
            self.connectionListManageTableView.isHidden = true
            getConnectionList(statusValue: 2)
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
    
}

extension ConnectionListManageViewController : UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isFriendListSelecved {
            return self.connectionViewModule.friendListDetails.data?.count ?? 0
        } else {
            return self.connectionViewModule.friendRequestListDetails.data?.count ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if isFriendListSelecved {
            let cell = connectionListManageTableView.dequeue(cellId: .messageListTableViewCell, indexPath: indexPath) as! MessageListTableViewCell
            if let userDetails = connectionViewModule.friendListDetails.data?[indexPath.row] {
                cell.setupUI(indexPath: indexPath,isFriendList: true, users: userDetails)
                cell.delegate = self
            }
            return cell
        } else {
            let cell = connectionListManageTableView.dequeue(cellId: .friendRequestTableViewCell, indexPath: indexPath) as! FriendRequestTableViewCell
            if let userDetails = connectionViewModule.friendRequestListDetails.data?[indexPath.row] {
                cell.inviteButton.tag = indexPath.row
                cell.setupUI(users: userDetails)
            }
            cell.delegate = self
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if isFriendListSelecved {
            return 106
        } else {
            return 125
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Move Edit Profile Screen
        if isFriendListSelecved {
            if let friendList = connectionViewModule.friendListDetails.data?[indexPath.row] {
//                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
//                    return
//                }
//                vc.userProfileVisit = true
//                vc.userId = friendList.id
//                self.navigationController?.pushViewController(vc, animated: true)
                
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
                    return
                }
//                vc.userProfileVisit = true
                vc.userId = friendList.id ?? 0
                self.navigationController?.pushViewController(vc, animated: true)
                
            }
        } else {
            if let friendList = connectionViewModule.friendRequestListDetails.data?[indexPath.row] {
//                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
//                    return
//                }
//                vc.userProfileVisit = true
//                vc.userId = friendList.id
//                self.navigationController?.pushViewController(vc, animated: true)
                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
                    return
                }
//                vc.userProfileVisit = true
                vc.userId = friendList.id ?? 0
                self.navigationController?.pushViewController(vc, animated: true)
                
            }
        }
    }
}

extension ConnectionListManageViewController : FriendRequestTableViewCellEventDelegate {
    func didTapAcceptButton(connectionId: Int) {
        if let userDetails = connectionViewModule.friendRequestListDetails.data?[connectionId] {
            self.acceptRejectConnection(connection_id: userDetails.id ?? 0, status: 1, index: connectionId)
        }
    }
    
    func didTapClose(connectionId: Int) {
        if let userDetails = connectionViewModule.friendRequestListDetails.data?[connectionId] {
            self.acceptRejectConnection(connection_id: userDetails.id ?? 0, status: 2, index: connectionId)
        }
    }
}

extension ConnectionListManageViewController: MessageListTableViewCellDelegate{
    func chatButtonTapped(index: Int) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MessageDetailsViewController) as? MessageDetailsViewController else {
            return
        }
        vc.userDetail = connectionViewModule.friendListDetails.data?[index] ?? UsersListInfo()
        vc.userId = connectionViewModule.friendListDetails.data?[index].id ?? 0
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func removeButtonTapped(index: Int) {
        if let userDetails = connectionViewModule.friendListDetails.data?[index] {
            removeConnection(connection_id: userDetails.id ?? 0, index: index)
        }
    }
}

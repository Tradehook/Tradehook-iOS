//
//  NotificationViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 24/10/24.
//

import UIKit

class NotificationViewController: UIViewController {

    @IBOutlet weak var notificationTableView: UITableView!
    @IBOutlet weak var emptyLabel: UILabel!
    
    var notificaionViewModule = PostViewModule()
    let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        setupUI()
    }
    
    func setupUI () {
        self.notificationTableView.delegate = self
        self.notificationTableView.dataSource = self
        self.notificationTableView.register(cellId: .notificationListCell)
        self.notificationTableView.rowHeight = UITableView.automaticDimension
        self.notificationTableView.estimatedRowHeight = 90
        
        self.notificationTableView.showsVerticalScrollIndicator = false
        self.notificationTableView.showsHorizontalScrollIndicator = false
        
        self.emptyLabel.font = UIFont().regular(for: FontSize.size_16)
        self.emptyLabel.text = "NOTIFICATION_EMPTY_MESSAGE".localized
        
        getAllNotificationList()
//        setupRefreshControl()
    }
    
    func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        notificationTableView.refreshControl = refreshControl
    }
    
    @objc private func refreshData(_ sender: Any) {
        notificaionViewModule.clearNotificaionDetails()
        getAllNotificationList(isLoaderShow: false)
    }
    
    // Get All Notificaion List
    func getAllNotificationList(isLoaderShow:Bool = true){
        if isLoaderShow {
            showLoder()
        }
        let param = ["page":self.notificaionViewModule.notifyPageId,"page_size":notificaionViewModule.notifyPageLimit]
        notificaionViewModule.getAllNotificationList(params: param) { data, status, mes in
            hideLoader()
            self.refreshControl.endRefreshing()
            if data?.status ?? false {
                if self.notificaionViewModule.notifyDetails.isEmpty == false {
                    self.notificationTableView.reloadData()
                    self.notificationTableView.isHidden = false
                    self.emptyLabel.isHidden = true
                } else {
                    self.notificationTableView.isHidden = true
                    self.emptyLabel.isHidden = false
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Remove Notification
    func removeNotification(reference_id:Int,index: Int){
        showLoder()
        notificaionViewModule.removeNotification(reference_id: reference_id) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.notificaionViewModule.notifyDetails.remove(at: index)
                self.notificationTableView.beginUpdates()
                self.notificationTableView.deleteRows(at: [IndexPath(row: index, section: 0)], with: .left)
                self.notificationTableView.endUpdates()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
                    self.notificationTableView.reloadData()
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func navigationFlow(type: String,id: Int?) {
        switch type {
            // Move To Job
        case
            NotificationType.agencyExtendDate.rawValue, NotificationType.agencyJobComplete.rawValue,NotificationType.upcomingJobAccept.rawValue,NotificationType.agencyJobRequestBidUpdate.rawValue,NotificationType.agencyReportTrader.rawValue,NotificationType.agencyJobWithdrawCancel.rawValue :
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingDetailsViewController) as? JobListingDetailsViewController else {
                return
            }
            vc.jobId = id ?? 0
            self.navigationController?.pushViewController(vc, animated: true)
            
        case NotificationType.agencyJobAccept.rawValue :
            // Move to Work Module
            popViewController()
            moveToWorkTab?()
        case NotificationType.agencyEndorsementPost.rawValue, NotificationType.EndorsementAccepted.rawValue, NotificationType.EndorsementRejected.rawValue, NotificationType.EndorsementComment.rawValue,  NotificationType.EndorsementPostLike.rawValue, NotificationType.postComment.rawValue, NotificationType.postLike.rawValue, NotificationType.postCommentLike.rawValue:
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .PostDetailsViewController) as? PostDetailsViewController else {
                return
            }
            vc.postId = id ?? 0
            if type == NotificationType.EndorsementComment.rawValue || type == NotificationType.postCommentLike.rawValue || type == NotificationType.postComment.rawValue {
                vc.postCommentActivity = "YES"
            }
            self.navigationController?.pushViewController(vc, animated: true)
        case NotificationType.sendFriendRequest.rawValue :
            // Move to Friend Request
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ConnectionListManageViewController) as? ConnectionListManageViewController else {
                return
            }
            vc.isNotification = true
            self.navigationController?.pushViewController(vc, animated: true)
        case NotificationType.acceptFriendRequest.rawValue :
//            // Move to User Profile
//            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
//                return
//            }
//            vc.userId = id ?? 0
            // Move to Friend Request
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ConnectionListManageViewController) as? ConnectionListManageViewController else {
                return
            }
            vc.isNotification = false
            self.navigationController?.pushViewController(vc, animated: true)
        case NotificationType.friendMessageSent.rawValue ,NotificationType.agencyMessageSent.rawValue:
            // move to message details
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MessageDetailsViewController) as? MessageDetailsViewController else {
                return
            }
            vc.userId = id ?? 0
            self.navigationController?.pushViewController(vc, animated: true)
        default :
            print("")
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: TabbarViewController.self) {
                self.navigationController!.popToViewController(controller, animated: true)
                break
            }
        }
    }
}

extension NotificationViewController : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notificaionViewModule.notifyDetails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = notificationTableView.dequeue(cellId: .notificationListCell, indexPath: indexPath) as! NotificationListCell
        cell.setupNotificationDetails(notifyInfo: notificaionViewModule.notifyDetails[indexPath.row],indexPath: indexPath)
        cell.delegate = self
        
        if !notificaionViewModule.notifyLastPage {
            if (indexPath.row + 1) == notificaionViewModule.notifyDetails.count {
                notificaionViewModule.notifyPageId += 1
                getAllNotificationList()
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let type = notificaionViewModule.notifyDetails[indexPath.row].data?.type
        let id = notificaionViewModule.notifyDetails[indexPath.row].data?.id
        let notificationId = notificaionViewModule.notifyDetails[indexPath.row].id
        
        if notificaionViewModule.notifyDetails[indexPath.row].is_viewed == false {
            if let notificationId = notificationId {
                notificationMarkRead(notificationId: notificationId) { success,error in
                    if success == true {
                        self.navigationFlow(type: type ?? "", id: id)
                    } else {
                        self.showAlert(title: "COMEN_ALERT".localized, message: error )
                    }
                }
            }
        } else {
            self.navigationFlow(type: type ?? "", id: id)
        }
    }
}

extension NotificationViewController: NotificationListCellDelegate {
    func removeNotification(index: Int) {
        if let referenceId = notificaionViewModule.notifyDetails[index].id {
            self.removeNotification(reference_id: referenceId, index: index)
        }
    }
}

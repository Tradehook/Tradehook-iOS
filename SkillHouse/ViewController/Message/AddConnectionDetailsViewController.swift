//
//  AddConnectionDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/11/24.
//

import UIKit

class AddConnectionDetailsViewController: UIViewController {

    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var searchHoldView: UIView!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var connectionTableView: UITableView!
    
    var connectionViewModule = ConnectionViewModule()
    var WorkItem : DispatchWorkItem?
    var isSearchConnection : Bool = false
    override func viewDidLoad() {
        super.viewDidLoad()
//        setupUI()
        if isSearchConnection == true {
            searchTF.becomeFirstResponder()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.connectionViewModule.pageId = 1
        setupUI()
    }
    
    func setupUI() {
        searchHoldView.layer.cornerRadius = self.searchHoldView.layer.frame.size.height / 2
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        connectionTableView.delegate = self
        connectionTableView.dataSource = self
        connectionTableView.register(cellId: .addConnectionTableViewCell)
        connectionTableView.showsVerticalScrollIndicator = false
        connectionTableView.showsHorizontalScrollIndicator = false
        
        searchTF.attributedPlaceholder = NSAttributedString(
            string: "SEARCH_CONNECTION_PLACEHOLDER".localized,
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.appWhite ]
        )
        
        traderSearchConnectionList(search: searchTF.text ?? "")
        searchTF.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_HOMEFEED_EMPTY_MESSAGE".localized
        self.searchTF.font = UIFont().Bold(for: FontSize.size_15)
    }
    
    @objc func textFieldDidChange(textField: UITextField){
        WorkItem?.cancel()
        let NowWorkItem = DispatchWorkItem{
            self.connectionViewModule.clearData()
            self.connectionTableView.reloadData()
            self.traderSearchConnectionList(search: self.searchTF.text ?? "")
        }
        WorkItem = NowWorkItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: NowWorkItem)
    }
    
    // trader Search ConnectionList
    func traderSearchConnectionList(search:String){
        showLoder()
        let param = ["term":search,"page":self.connectionViewModule.pageId,"page_size":self.connectionViewModule.pageLimit] as [String : Any]
        connectionViewModule.traderSearchList(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if self.connectionViewModule.allUserDetails.data?.isEmpty == false {
                    self.connectionTableView.reloadData()
                    self.errorLabel.isHidden = true
                    self.connectionTableView.isHidden = false
                } else {
                    self.errorLabel.isHidden = false
                    self.connectionTableView.isHidden = true
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Get Connection List
    func inViteConnection(connection_id:Int,index:Int){
        showLoder()
        let params: [String: Any] = ["connection_id":connection_id]
        connectionViewModule.addConnection(params: params) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.connectionViewModule.allUserDetails.data?[index].is_request_sent = true
                    self.connectionTableView.reloadData()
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
    
    @IBAction func findFrdListButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ConnectionListManageViewController) as? ConnectionListManageViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
    
}

extension AddConnectionDetailsViewController : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return connectionViewModule.allUserDetails.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = connectionTableView.dequeue(cellId: .addConnectionTableViewCell, indexPath: indexPath) as! AddConnectionTableViewCell
        if let userDetails = connectionViewModule.allUserDetails.data?[indexPath.row] {
            cell.setupUI(users: userDetails)
            cell.inviteButton.tag = indexPath.row
        }
        cell.delegate = self
        
        if !connectionViewModule.thisAPILastPage {
            if (indexPath.row + 1) == connectionViewModule.allUserDetails.data?.count {
                connectionViewModule.pageId += 1
                traderSearchConnectionList(search: self.searchTF.text ?? "")
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 106
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let friendList = connectionViewModule.allUserDetails.data?[indexPath.row] {
//            guard let vc = self.loadViewController(Storyboard: .main, ViewController: .EditViewController) as? EditViewController else {
//                return
//            }
//            vc.userProfileVisit = true
//            vc.userId = friendList.id
//            self.navigationController?.pushViewController(vc, animated: true)
            
            guard let vc = self.loadViewController(Storyboard: .home, ViewController: .otherUserProfileViewController) as? OtherUserProfileViewController else {
                return
            }
//                vc.userProfileVisit = true
            vc.userId = friendList.id ?? 0
            self.navigationController?.pushViewController(vc, animated: true)
            
        }
    }
}

extension AddConnectionDetailsViewController: AddConnectionTableViewCellDelegate {
    func didTapInviteButton(inviteConnectionId: Int) {
        if let userDetails = connectionViewModule.allUserDetails.data?[inviteConnectionId] {
            inViteConnection(connection_id: userDetails.id ?? 0, index: inviteConnectionId)
        }
    }
}

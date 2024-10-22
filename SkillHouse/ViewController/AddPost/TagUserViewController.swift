//
//  TagUserViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/10/24.
//

import UIKit

protocol TagUserViewControllerDelegate: AnyObject {
    func didSelectUser(_ user: [UsersListInfo])
}

class TagUserViewController: UIViewController {

    @IBOutlet weak var addTagButton: UIButton!
    @IBOutlet weak var serachHoldView: UIView!
    @IBOutlet weak var userSearchTF: UITextField!
    @IBOutlet weak var userListTableView: UITableView!
    
    var userViewModule = LoginViewModule()
    var WorkItem : DispatchWorkItem?
    var delegate: TagUserViewControllerDelegate?
    var selectedUser = [UsersListInfo]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        self.serachHoldView.layer.cornerRadius = self.serachHoldView.frame.height / 2
        self.serachHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        self.serachHoldView.layer.borderWidth = 1
        
        self.userSearchTF.placeholder = "SEARCH_FOR_A_PEOPLE".localized
        self.userSearchTF.font = UIFont().semiBold(for: FontSize.size_13)
        
        self.userListTableView.delegate = self
        self.userListTableView.dataSource = self
        self.userListTableView.register(cellId: .userTagTableViewCell)
        self.userListTableView.showsVerticalScrollIndicator = false
        self.userListTableView.showsHorizontalScrollIndicator = false
        
        self.addTagButton.layer.cornerRadius = self.addTagButton.frame.height / 2
        self.addTagButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_18)
        self.addTagButton.setTitle("ADD_TAG".localized, for: .normal)
        
        getUsersList(search: userSearchTF.text ?? "")
        userSearchTF.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
    }
    
    @objc func textFieldDidChange(textField: UITextField){
        WorkItem?.cancel()
        let NowWorkItem = DispatchWorkItem{
            self.userViewModule.clearData()
            self.userListTableView.reloadData()
            self.getUsersList(search: self.userSearchTF.text ?? "")
        }
        WorkItem = NowWorkItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: NowWorkItem)
    }
    
    // Get Users List
    func getUsersList(search:String){
        showLoder()
        let param = ["term":search,"page":self.userViewModule.pageId,"page_size":self.userViewModule.pageLimit] as [String : Any]
        userViewModule.getUserList(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if let _ = data?.data {
                    self.userListTableView.reloadData()
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }

    @IBAction func addTagButton(_ sender: Any) {
        self.delegate?.didSelectUser(selectedUser)
        self.popViewController()
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
}

extension TagUserViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return userViewModule.allUserDetails.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = userListTableView.dequeue(cellId: .userTagTableViewCell, indexPath: indexPath) as! UserTagTableViewCell
        if let userDetails = userViewModule.allUserDetails.data?[indexPath.row] {
            let matchUsers = selectedUser.filter({ $0.id == userDetails.id})
            
            if matchUsers.isEmpty {
                cell.holdView.layer.borderWidth = 0
            } else {
                cell.holdView.layer.borderWidth = 1
            }
            
            cell.userDetails(users: userDetails)
        }
        
        if !userViewModule.thisAPILastPage {
            if (indexPath.row + 1) == userViewModule.allUserDetails.data?.count {
                userViewModule.pageId += 1
                getUsersList(search: self.userSearchTF.text ?? "")
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 84
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let userDetails = userViewModule.allUserDetails.data?[indexPath.row] {
            let matchUsers = selectedUser.filter({ $0.id == userDetails.id})
            
            if matchUsers.isEmpty {
                selectedUser.append(userDetails)
            } else {
                if let index = selectedUser.firstIndex(where: { $0.id == userDetails.id }) {
                    selectedUser.remove(at: index)
                }
            }
            userListTableView.reloadData()
        }
    }
}

//
//  UserPreferencesViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/10/24.
//

import UIKit

protocol UserPreferencesViewControllerDelegate: AnyObject {
    func didSelectSkill(_ skill: [UserPreferencesInfo])
}

class UserPreferencesViewController: UIViewController {

    @IBOutlet weak var addTagButton: UIButton!
    @IBOutlet weak var serachHoldView: UIView!
    @IBOutlet weak var userSearchTF: UITextField!
    @IBOutlet weak var userListTableView: UITableView!
    @IBOutlet weak var titleLabel: UILabel!

    var userViewModule = LoginViewModule()
    var WorkItem : DispatchWorkItem?
    var delegate: UserPreferencesViewControllerDelegate?
    var selectedSkills = [UserPreferencesInfo]()
    var skills: [UserPreferencesInfo]?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        self.titleLabel.font = UIFont().Bold(for: FontSize.size_16)
        self.serachHoldView.layer.cornerRadius = self.serachHoldView.frame.height / 2
        self.serachHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        self.serachHoldView.layer.borderWidth = 1
        
        self.userSearchTF.placeholder = "SEARCH_FOR_A_CATEGORY".localized
        self.userSearchTF.font = UIFont().semiBold(for: FontSize.size_13)
        
        self.userListTableView.delegate = self
        self.userListTableView.dataSource = self
        self.userListTableView.register(cellId: .UserSkillTableViewCell)
        self.userListTableView.showsVerticalScrollIndicator = false
        self.userListTableView.showsHorizontalScrollIndicator = false
        
        self.addTagButton.layer.cornerRadius = self.addTagButton.frame.height / 2
        self.addTagButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_18)
        self.addTagButton.setTitle("SAVE_SKILL".localized, for: .normal)
        
//        getUsersList(search: userSearchTF.text ?? "")
        fatchSetting()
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
    
    // Fatch User Preference API
    func fatchSetting(){
        showLoder()
        userLoginModule.fatchUserPreference { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.skills = data?.data
                self.selectedSkills = data?.data?.filter({ $0.is_selected == true}) ?? []
                self.userListTableView.reloadData()
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Set User Preference API
    func setUserPreference(skill: String){
        showLoder()
        let param = ["skill_id": skill]
        userLoginModule.updateUserPreference(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
//                self.skills = data?.data?.skills
//                self.userListTableView.reloadData()
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RefreshHomeFeedData"), object: nil)
                let alert = UIAlertController(title: "COMEN_SUCCESS".localized,
                                                  message: data?.message ?? "",
                                                  preferredStyle: UIAlertController.Style.alert)
                    
                let settingsAction = UIAlertAction(title: "Ok", style: .default, handler: { _ in
                    self.navigationController?.popViewController(animated: true)
                    })
                alert.addAction(settingsAction)
                self.present(alert, animated: true, completion: nil)
//                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "" )
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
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
        if selectedSkills.count != 0 {
            var selectedId : String = ""
            for skill in selectedSkills {
                selectedId = "\(selectedId)\(skill.id ?? 0)\("," )"
            }
            selectedId.removeLast()
            self.setUserPreference(skill: selectedId)
        } else {
            self.setUserPreference(skill: "")
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
}

extension UserPreferencesViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.skills?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = userListTableView.dequeue(cellId: .UserSkillTableViewCell, indexPath: indexPath) as! UserSkillTableViewCell
        if let userSkill = self.skills?[indexPath.row] {
            let matchUsers = selectedSkills.filter({ $0.id == userSkill.id})
            
            if matchUsers.isEmpty {
                cell.holdView.layer.borderWidth = 0
            } else {
                cell.holdView.layer.borderWidth = 1
            }
            
            cell.userSkill(skill: userSkill)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let userSkill = self.skills?[indexPath.row] {
            let matchUsers = selectedSkills.filter({ $0.id == userSkill.id})
            
            if matchUsers.isEmpty {
                selectedSkills.append(userSkill)
            } else {
                if let index = selectedSkills.firstIndex(where: { $0.id == userSkill.id }) {
                    selectedSkills.remove(at: index)
                }
            }
            userListTableView.reloadData()
        }
    }
}

//
//  AddConnectionDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 19/11/24.
//

import UIKit

class AddConnectionDetailsViewController: UIViewController {

    @IBOutlet weak var searchHoldView: UIView!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var connectionTableView: UITableView!
    
    var connectionViewModule = ConnectionViewModule()
    
    override func viewDidLoad() {
        super.viewDidLoad()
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
        getConnectionList()
    }
    
    // Get Connection List
    func getConnectionList(){
        showLoder()
        connectionViewModule.getConnectionModule() { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Get Connection List
    func inViteConnection(connection_id:Int){
        showLoder()
        var params: [String: Any] = ["connection_id":connection_id]
        connectionViewModule.addConnection(params: params) { data, status, mes in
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
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = connectionTableView.dequeue(cellId: .addConnectionTableViewCell, indexPath: indexPath) as! AddConnectionTableViewCell
        cell.setupUI(indexPath: indexPath)
        cell.delegate = self
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 106
    }
}

extension AddConnectionDetailsViewController: AddConnectionTableViewCellDelegate {
    func didTapInviteButton(inviteConnectionId: Int) {
        inViteConnection(connection_id: inviteConnectionId)
    }
}

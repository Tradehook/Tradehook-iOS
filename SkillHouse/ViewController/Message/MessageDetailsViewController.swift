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
        
    }

    @IBAction func attachButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func threeDotButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func sendButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.popViewController()
    }
}

extension MessageDetailsViewController : UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 6
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = chatTableView.dequeue(cellId: .chatTableViewCell, indexPath: indexPath) as! ChatTableViewCell
        cell.setupChatUI(indexPath: indexPath)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

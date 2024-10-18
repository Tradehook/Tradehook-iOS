//
//  CommentViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 18/10/24.
//

import UIKit

class CommentViewController: UIViewController {

    @IBOutlet weak var commentLabel: UILabel!
    @IBOutlet weak var commentTableView: UITableView!
    @IBOutlet weak var holdView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI() {
        self.commentLabel.text = "COMAN_COMMENTS".localized
        self.commentLabel.font = UIFont().Bold(for: FontSize.size_16)
        
        self.holdView.layer.cornerRadius = 30
        self.holdView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        
        self.commentTableView.delegate = self
        self.commentTableView.dataSource = self
        self.commentTableView.register(cellId: .messageListTableViewCell)
    }
}

extension CommentViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = commentTableView.dequeue(cellId: .messageListTableViewCell, indexPath: indexPath) as! MessageListTableViewCell
        return cell
    }
}

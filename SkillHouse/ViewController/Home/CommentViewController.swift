//
//  CommentViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 18/10/24.
//

import UIKit

class CommentViewController: UIViewController {

    @IBOutlet weak var sendCommenButton: UIButton!
    @IBOutlet weak var commentSendHoldView: UIView!
    @IBOutlet weak var sendCommentTF: UITextField!
    @IBOutlet weak var sepreterView: UIView!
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
        self.sepreterView.layer.cornerRadius = self.sepreterView.frame.height / 2
        
        self.commentTableView.delegate = self
        self.commentTableView.dataSource = self
        self.commentTableView.register(cellId: .commentTableViewCell)
        
        self.commentTableView.rowHeight = UITableView.automaticDimension
        self.commentTableView.estimatedRowHeight = 100
        self.commentTableView.showsVerticalScrollIndicator = false
        self.commentTableView.showsHorizontalScrollIndicator = false
        
        self.sendCommentTF.font = UIFont().regular(for: FontSize.size_15)
        self.sendCommentTF.placeholder = "TEXT_YOUR_MESSAGE".localized
        
        self.commentSendHoldView.layer.cornerRadius = self.commentSendHoldView.frame.height / 2
        self.commentSendHoldView.borderColor = UIColor.borderColor
        self.commentSendHoldView.borderWidth = 1
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(viewTapped))
        self.view.addGestureRecognizer(tapGesture)
    }
    
    @objc func viewTapped() {
        print("Tapped")
    }
    
    @IBAction func closeButtonAction(_ sender: Any) {
        self.dismissView()
    }
    
    @IBAction func sendCommenButtonAction(_ sender: Any) {
        
    }
}

extension CommentViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = commentTableView.dequeue(cellId: .commentTableViewCell, indexPath: indexPath) as! CommentTableViewCell
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

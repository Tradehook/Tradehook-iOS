//
//  CommentViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 18/10/24.
//

import UIKit

class LikesViewController: UIViewController {

    @IBOutlet weak var sendCommenButton: UIButton!
    @IBOutlet weak var commentSendHoldView: UIView!
    @IBOutlet weak var sendCommentTF: UITextField!
    @IBOutlet weak var sepreterView: UIView!
    @IBOutlet weak var commentLabel: UILabel!
    @IBOutlet weak var commentTableView: UITableView!
    @IBOutlet weak var holdView: UIView!
    open var didSelectUserLike: ((Int) -> ())?
    
    var postViewModule = PostViewModule()
    var postId = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI() {
        self.commentLabel.text = "COMAN_LIKES".localized
        self.commentLabel.font = UIFont().Bold(for: FontSize.size_16)
        
        self.holdView.layer.cornerRadius = 30
        self.holdView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        self.sepreterView.layer.cornerRadius = self.sepreterView.frame.height / 2
        
        self.commentTableView.delegate = self
        self.commentTableView.dataSource = self
        self.commentTableView.register(cellId: .likesTableViewCell)
        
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
        
        getPostLikes(post_id: postId)
    }
    
    // Add Post Comment
    func addPostComment(comment:String,post_id:Int){
        let param = ["comment":comment,"post_id":post_id] as [String : Any]
        postViewModule.addPostComment(params: param) { data, status, mes in
            if data?.status ?? false {
                if let postId = data?.data?.post_id {
                    self.getPostLikes(post_id: postId)
                    self.sendCommentTF.text = ""
                }
            }else {
                self.sendCommentTF.text = ""
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Get Post Comment
    func getPostLikes(post_id:Int){
        postViewModule.getPostLikes(postId: post_id) { data, status, mes in
            if data?.data?.count ?? 0 > 0{
                self.commentTableView.reloadData()
                self.scrollToBottom(animated: true)
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func scrollToBottom(animated: Bool) {
        let numberOfSections = commentTableView.numberOfSections
        if numberOfSections > 0 {
            let numberOfRows = commentTableView.numberOfRows(inSection: numberOfSections - 1)
            if numberOfRows > 0 {
                let indexPath = IndexPath(row: numberOfRows - 1, section: numberOfSections - 1)
                commentTableView.scrollToRow(at: indexPath, at: .bottom, animated: animated)
            }
        }
    }
    
    // Delete Post API
    func likeUnlikePost(comment_id:Int,type:Int){
//        showLoder()
        let param = ["comment_id":comment_id,"type":type] as [String : Any]
        postViewModule.commentLikeUnlikeInPost(params: param) { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
                if let likeDetails = data?.data {
                    if let _ = self.postViewModule.allLikesDetails.data?.firstIndex(where: { $0.id == likeDetails.comment_id }) {
//                        if likeDetails.type  == 1 {
//                            self.postViewModule.allLikesDetails.data?[index].user_like?.type = 1
//                            if let likeCount = self.postViewModule.allLikesDetails.data?[index].like_count {
//                                self.postViewModule.allLikesDetails.data?[index].like_count = likeCount + 1
//                            }
//                        } else {
//                            self.postViewModule.allLikesDetails.data?[index].user_like?.type = 2
//                            if let likeCount = self.postViewModule.allLikesDetails.data?[index].like_count {
//                                self.postViewModule.allLikesDetails.data?[index].like_count = likeCount - 1
//                            }
//                        }
                        self.getPostLikes(post_id: self.postId)
                        self.commentTableView.reloadData()
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @objc func viewTapped() {
        print("Tapped")
    }
    
    @IBAction func closeButtonAction(_ sender: Any) {
        self.dismissView()
    }
    
    @IBAction func sendCommenButtonAction(_ sender: Any) {
        if sendCommentTF.text?.isEmpty == false{
            if sendCommentTF.isTextWithoutWhitespace(sendCommentTF.text ?? "") {
                addPostComment(comment: sendCommentTF.text ?? "", post_id: postId)
                self.sendCommentTF.text = ""
            }
        }
    }
}

extension LikesViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return postViewModule.allLikesDetails.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = commentTableView.dequeue(cellId: .likesTableViewCell, indexPath: indexPath) as! LikesTableViewCell
        if let commentInfo = postViewModule.allLikesDetails.data?[indexPath.row] {
            cell.setComment(likeInfo: commentInfo,indexPath: indexPath)
            cell.delegate = self
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
}

extension LikesViewController: LikesTableViewCellDelegate {
    func postLikeTapped(indexPath: IndexPath) {
        if let likeUser = postViewModule.allLikesDetails.data?[indexPath.row] {
//            var loginModel = LoginModel()
//            loginModel = UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail) ?? LoginModel()
//            if likeUser.user_id == loginModel.data?.id ?? 0 {
////                guard let vc = self.loadViewController(Storyboard: .home, ViewController: .ProfileViewController) as? ProfileViewController else {
////                    return
////                }
////                vc.userId = likeUser.user_id ?? 0
////                self.navigationController?.pushViewController(vc, animated: true)
//            } else {
                
                if self.didSelectUserLike != nil {
                    self.didSelectUserLike!(likeUser.user_id ?? 0)
                }
                self.dismissView()
                
//            }

        }
    }
}

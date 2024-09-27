//
//  PostDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class PostDetailsViewController: UIViewController {

    @IBOutlet weak var postUserProfileImageView: UIImageView!
    @IBOutlet weak var postTImeLabel: UILabel!
    @IBOutlet weak var postUserNameLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var postDescripationTextView: UITextView!
    @IBOutlet weak var postTItleLabel: UILabel!
    @IBOutlet weak var workTypeHoldView: UIView!
    @IBOutlet weak var workTypeLabel: UILabel!
    @IBOutlet weak var postImagesHoldView: UIView!
    @IBOutlet weak var endrosePostButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        self.endrosePostButton.setTitle("ENDROSE_POST".localized, for: .normal)
        self.endrosePostButton.layer.cornerRadius = self.endrosePostButton.frame.height / 2
        self.workTypeHoldView.layer.cornerRadius = self.workTypeHoldView.frame.height / 2
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
    
    @IBAction func endrosePostButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func likeButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func commentButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func shareButtonAction(_ sender: Any) {
        
    }
}

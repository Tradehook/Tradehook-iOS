//
//  FeedbackView.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 21/11/24.
//

import UIKit

class FeedbackView: UIView {
    
    @IBOutlet weak var submitButton: UIButton!
    @IBOutlet weak var reportTextView: UITextView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet var contentView: UIView!
    @IBOutlet weak var textLabel: UILabel!
    
    @IBOutlet weak var fiveStar: UIImageView!
    @IBOutlet weak var fourStar: UIImageView!
    @IBOutlet weak var threeStar: UIImageView!
    @IBOutlet weak var twoStar: UIImageView!
    @IBOutlet weak var oneStar: UIImageView!
    
    var dismiss:()->Void = {}
    var submitTapped:(String,Double)->Void = {_,_ in }
    var postId = 0
    var rating = 0.0
    var isBackClick : Bool = false
    
    convenience init(titleText: String,
                     subtitleText: String) {
        self.init()
    }
    
    //initWithFrame to init view from code
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    //initWithCode to init view from xib or storyboard
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }
    
    //common func to init our view
    private func commonInit() {
        DispatchQueue.main.async {
            Bundle.main.loadNibNamed("FeedbackView", owner: self, options: nil)
            self.addSubview(self.contentView)
            self.contentView.frame = self.bounds
            self.contentView.autoresizingMask = [.flexibleHeight , .flexibleWidth]
            self.setupView()
        }
    }
    
    private func setupView() {
        self.titleLabel.text = "COMAN_FEEDBACK_INFO".localized
        self.titleLabel.font = UIFont().Bold(for: FontSize.size_18)
        self.textLabel.font = UIFont().Bold(for: FontSize.size_14)
        
        self.reportTextView.font = UIFont().regular(for: FontSize.size_14)
        self.reportTextView.layer.cornerRadius = 10
        self.reportTextView.layer.borderWidth = 1
        self.reportTextView.layer.borderColor = UIColor.borderColor?.cgColor
        
        self.submitButton.setTitle("COMAN_SUBMIT".localized, for: .normal)
        self.submitButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_17)
        //        self.submitButton.layer.cornerRadius = self.submitButton.frame.height / 2
        self.submitButton.layer.cornerRadius = 6.0
    }
    
    func setRating(rating: Double) {
        if rating == 5.0 {
            oneStar.image = UIImage(named: "ic_star")
            twoStar.image = UIImage(named: "ic_star")
            threeStar.image = UIImage(named: "ic_star")
            fourStar.image = UIImage(named: "ic_star")
            fiveStar.image = UIImage(named: "ic_star")
        } else if rating == 4.0 {
            oneStar.image = UIImage(named: "ic_star")
            twoStar.image = UIImage(named: "ic_star")
            threeStar.image = UIImage(named: "ic_star")
            fourStar.image = UIImage(named: "ic_star")
            fiveStar.image = UIImage(named: "ic_unfill_start")
        } else if rating == 3.0{
            oneStar.image = UIImage(named: "ic_star")
            twoStar.image = UIImage(named: "ic_star")
            threeStar.image = UIImage(named: "ic_star")
            fourStar.image = UIImage(named: "ic_unfill_start")
            fiveStar.image = UIImage(named: "ic_unfill_start")
        } else if rating == 2.0{
            oneStar.image = UIImage(named: "ic_star")
            twoStar.image = UIImage(named: "ic_star")
            threeStar.image = UIImage(named: "ic_unfill_start")
            fourStar.image = UIImage(named: "ic_unfill_start")
            fiveStar.image = UIImage(named: "ic_unfill_start")
        } else if rating == 1.0 {
            oneStar.image = UIImage(named: "ic_star")
            twoStar.image = UIImage(named: "ic_unfill_start")
            threeStar.image = UIImage(named: "ic_unfill_start")
            fourStar.image = UIImage(named: "ic_unfill_start")
            fiveStar.image = UIImage(named: "ic_unfill_start")
        } else {
            oneStar.image = UIImage(named: "ic_unfill_start")
            twoStar.image = UIImage(named: "ic_unfill_start")
            threeStar.image = UIImage(named: "ic_unfill_start")
            fourStar.image = UIImage(named: "ic_unfill_start")
            fiveStar.image = UIImage(named: "ic_unfill_start")
        }
    }
    
    @IBAction func closeButtonAction(_ sender: Any) {
        dismiss()
    }
    
    @IBAction func submitButtonAction(_ sender: Any) {
        let feedbackText = reportTextView.text.trimmingCharacters(in: .whitespacesAndNewlines)
        if feedbackText.count == 0 &&  rating == 0.0 {
            self.reportTextView.text = ""
            self.showAlert(title: "COMAN_ERROR".localized, message: "COMAN_FEEDBACK_INFO_EMPTY".localized)
        } else if feedbackText.count > 0 {
            if rating != 0.0 {
                submitTapped(reportTextView.text ?? "",rating)
            } else {
                self.showAlert(title: "COMAN_ERROR".localized, message: "COMAN_FEEDBACK_RATING_EMPTY".localized)
            }
        } else {
            self.showAlert(title: "COMAN_ERROR".localized, message: "COMAN_FEEDBACK_EMPTY".localized)
        }
    }
    
    @IBAction func fiveStartButton(_ sender: Any) {
        setRating(rating: 5.0)
        self.rating = 5.0
    }
    
    @IBAction func fourStartButton(_ sender: Any) {
        setRating(rating: 4.0)
        self.rating = 4.0
    }
    
    @IBAction func twoStartButton(_ sender: Any) {
        setRating(rating: 2.0)
        self.rating = 2.0
    }
    
    @IBAction func oneStartButton(_ sender: Any) {
        setRating(rating: 1.0)
        self.rating = 1.0
    }
    
    @IBAction func threeStartButton(_ sender: Any) {
        setRating(rating: 3.0)
        self.rating = 3.0
    }
}

extension FeedbackView : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == "" {
            textLabel.isHidden = true
            textView.textColor = .black
        } else {
            textLabel.isHidden = true
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text == "" {
            textLabel.isHidden = false
        } else {
            if isBackClick == false {
            }
        }
        
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        if (text == "\n") {
//            textView.resignFirstResponder()
        }
        return true
    }
    
    func textViewDidChange(_ textView: UITextView) {
    }
}

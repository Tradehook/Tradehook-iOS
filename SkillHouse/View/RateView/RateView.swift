//
//  RateView.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 21/11/24.
//

import UIKit

class RateView: UIView {

    @IBOutlet weak var submitButton: UIButton!
    @IBOutlet weak var reportTextView: UITextView!
    @IBOutlet weak var reportLabel: UILabel!
    @IBOutlet var contentView: UIView!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    @IBOutlet weak var fiveStar: UIImageView!
    @IBOutlet weak var fourStar: UIImageView!
    @IBOutlet weak var threeStar: UIImageView!
    @IBOutlet weak var twoStar: UIImageView!
    @IBOutlet weak var oneStar: UIImageView!
    
    var dismiss:()->Void = {}
    var submitTapped:(String,Double)->Void = {_,_ in }
    var postId = 0
    var rating = 0.0
    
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
            Bundle.main.loadNibNamed("RateView", owner: self, options: nil)
            self.addSubview(self.contentView)
            self.contentView.frame = self.bounds
            self.contentView.autoresizingMask = [.flexibleHeight , .flexibleWidth]
            self.setupView()
        }
    }
    
    private func setupView() {
        self.reportLabel.text = "COMAN_RATE_US".localized
        self.reportLabel.font = UIFont().Bold(for: FontSize.size_16)
        
        self.reportTextView.font = UIFont().regular(for: FontSize.size_14)
        self.reportTextView.layer.cornerRadius = 10
        self.reportTextView.layer.borderWidth = 1
        self.reportTextView.layer.borderColor = UIColor.borderColor?.cgColor
        
        self.descriptionLabel.text = "COMAN_REVIEW".localized
        self.descriptionLabel.font = UIFont().regular(for: FontSize.size_14)
        
        self.submitButton.setTitle("COMAN_SUBMIT".localized, for: .normal)
        self.submitButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_17)
        self.submitButton.layer.cornerRadius = self.submitButton.frame.height / 2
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
        if !reportTextView.text.isEmpty {
            if rating != 0.0 {
                submitTapped(reportTextView.text ?? "",rating)
            } else {
                self.showAlert(title: "COMAN_ERROR".localized, message: "COMAN_RATEUS_RATING_EMPTY".localized)
            }
        } else {
            self.showAlert(title: "COMAN_ERROR".localized, message: "COMAN_RATEUS_EMPTY".localized)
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

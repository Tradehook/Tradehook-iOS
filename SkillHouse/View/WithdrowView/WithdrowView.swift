//
//  WithdrowView.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 21/11/24.
//

import UIKit
class WithdrowView: UIView {
    
    @IBOutlet weak var submitButton: UIButton!
    @IBOutlet weak var reportTextView: UITextView!
    @IBOutlet weak var reportLabel: UILabel!
    @IBOutlet var contentView: UIView!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    var dismiss:()->Void = {}
    var submitTapped:(String,Int)->Void = {_,_ in }
    var postId = 0
    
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
            Bundle.main.loadNibNamed("WithdrowView", owner: self, options: nil)
            self.addSubview(self.contentView)
            self.contentView.frame = self.bounds
            self.contentView.autoresizingMask = [.flexibleHeight , .flexibleWidth]
            self.setupView()
        }
    }
    
    private func setupView() {
        self.reportLabel.text = "COMAN_WITHDROW".localized
        self.reportLabel.font = UIFont().Bold(for: FontSize.size_16)
        
        self.reportTextView.font = UIFont().regular(for: FontSize.size_14)
        self.reportTextView.layer.cornerRadius = 10
        self.reportTextView.layer.borderWidth = 1
        self.reportTextView.layer.borderColor = UIColor.borderColor?.cgColor
        
        self.descriptionLabel.text = "COMAN_REASON".localized
        self.descriptionLabel.font = UIFont().regular(for: FontSize.size_14)
        
        self.submitButton.setTitle("COMAN_SUBMIT".localized, for: .normal)
        self.submitButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_17)
        self.submitButton.layer.cornerRadius = self.submitButton.frame.height / 2
    }
    
    @IBAction func closeButtonAction(_ sender: Any) {
        dismiss()
    }
    
    @IBAction func submitButtonAction(_ sender: Any) {
        if !reportTextView.text.isEmpty {
            submitTapped(reportTextView.text ?? "",postId)
        } else {
            self.showAlert(title: "COMAN_ERROR".localized, message: "COMAN_WITHDROW_EMPTY".localized)
        }
    }
}

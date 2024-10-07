//
//  JobListingDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 07/10/24.
//

import UIKit

class JobListingDetailsViewController: UIViewController {

    @IBOutlet weak var applyWorkButton: UIButton!
    
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var companyNameLabel: UILabel!
    @IBOutlet weak var fiveStar: UIImageView!
    @IBOutlet weak var fourStar: UIImageView!
    @IBOutlet weak var threeStar: UIImageView!
    @IBOutlet weak var twoStar: UIImageView!
    @IBOutlet weak var oneStar: UIImageView!
    
    @IBOutlet weak var paymentValueLabel: UILabel!
    @IBOutlet weak var paymentLabel: UILabel!
    @IBOutlet weak var paymentHoldView: UIView!
    
    @IBOutlet weak var noEmployessValueLabel: UILabel!
    @IBOutlet weak var noEmployessLabel: UILabel!
    @IBOutlet weak var noEmployessView: UIView!
    
    @IBOutlet weak var endDateHoldView: UIView!
    @IBOutlet weak var endDateDisplayLabel: UILabel!
    @IBOutlet weak var endDateLabel: UILabel!
    
    @IBOutlet weak var startDateHoldView: UIView!
    @IBOutlet weak var startDateDisplayLabel: UILabel!
    @IBOutlet weak var startDateLabel: UILabel!
    
    @IBOutlet weak var jobStatusTypeLabel: UILabel!
    @IBOutlet weak var jobStatusLabel: UILabel!
    @IBOutlet weak var jobStatusHoldView: UIView!
    
    @IBOutlet weak var skillHoldView: UIView!
    @IBOutlet weak var skillTypeLabel: UILabel!
    @IBOutlet weak var skillLabel: UILabel!
    
    @IBOutlet weak var addressValueLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var addressHoldView: UIView!
    
    @IBOutlet weak var mapHoldView: UIView!
    
    @IBOutlet weak var jobDescripationHoldView: UIView!
    @IBOutlet weak var jobDescriptionLabel: UILabel!
    @IBOutlet weak var jobDescripationValueLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI() {
        applyWorkButton.setTitle("APPLY_WORK".localized, for: .normal)
        applyWorkButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_17)
        applyWorkButton.layer.cornerRadius = applyWorkButton.frame.height / 2
        
        companyNameLabel.text = "Ironworks Constructor"
        companyNameLabel.font = UIFont().Bold(for: FontSize.size_22)
        locationLabel.text = "Melbourne, Victoria"
        locationLabel.font = UIFont().regular(for: FontSize.size_15)
        
        skillHoldView.layer.cornerRadius = 20
        jobStatusHoldView.layer.cornerRadius = 20
        noEmployessView.layer.cornerRadius = 20
        paymentHoldView.layer.cornerRadius = 20
        startDateHoldView.layer.cornerRadius = 20
        endDateHoldView.layer.cornerRadius = 20
        addressHoldView.layer.cornerRadius = 20
        jobDescripationHoldView.layer.cornerRadius = 20
        mapHoldView.layer.cornerRadius = 20
        
        skillLabel.text = "SKILL".localized
        skillLabel.font = UIFont().Bold(for: FontSize.size_16)
        skillTypeLabel.font = UIFont().regular(for: FontSize.size_16)
        
        jobStatusLabel.text = "JOB_STATUS".localized
        jobStatusLabel.font = UIFont().Bold(for: FontSize.size_16)
        jobStatusTypeLabel.font = UIFont().regular(for: FontSize.size_16)
        
        noEmployessLabel.text = "NO_OF_EMPLOYESS".localized
        noEmployessLabel.font = UIFont().Bold(for: FontSize.size_16)
        noEmployessValueLabel.font = UIFont().regular(for: FontSize.size_16)
        
        paymentLabel.text = "PAYMENT".localized
        paymentLabel.font = UIFont().Bold(for: FontSize.size_16)
        paymentValueLabel.font = UIFont().regular(for: FontSize.size_16)
        
        startDateLabel.text = "START_DATE".localized
        startDateLabel.font = UIFont().Bold(for: FontSize.size_16)
        startDateDisplayLabel.font = UIFont().regular(for: FontSize.size_16)
        
        endDateLabel.text = "END_DATE".localized
        endDateLabel.font = UIFont().Bold(for: FontSize.size_16)
        endDateDisplayLabel.font = UIFont().regular(for: FontSize.size_16)
        
        addressLabel.text = "COMAN_ADDRESS".localized
        addressLabel.font = UIFont().Bold(for: FontSize.size_16)
        addressValueLabel.font = UIFont().regular(for: FontSize.size_16)
        
        jobDescriptionLabel.text = "JOB_DESCRIPTION".localized
        jobDescriptionLabel.font = UIFont().Bold(for: FontSize.size_16)
        jobDescripationValueLabel.font = UIFont().regular(for: FontSize.size_16)
    }
    
    @IBAction func applyWorkButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
}

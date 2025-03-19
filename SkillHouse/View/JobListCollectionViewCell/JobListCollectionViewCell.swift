//
//  JobListCollectionViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 07/10/24.
//

import UIKit

class JobListCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var noEmployessLabel: UILabel!
    @IBOutlet weak var endDateLabel: UILabel!
    @IBOutlet weak var startDatelabel: UILabel!
    @IBOutlet weak var skillLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var companyImageView: UIImageView!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    func setupUI() {
        holdView.layer.cornerRadius = 20
        holdView.layer.borderWidth = 1
        holdView.layer.borderColor = UIColor.borderColor?.cgColor
        companyImageView.layer.borderWidth = 1
        companyImageView.layer.cornerRadius = companyImageView.frame.height / 2
        companyImageView.layer.borderColor = UIColor.borderColor?.cgColor
        
        descriptionLabel.font = UIFont().Bold(for: FontSize.size_16)
        locationLabel.font = UIFont().regular(for: FontSize.size_13)
//        applyShadow(to: holdView)
    }
    
    func configure(with job: JobListDetails) {
        var description = ""
        description.append(job.agency?.agency_name ?? "")
//        description.append(" need ")
        description.append(" is looking for ")
        description.append("\(job.number_of_employees ?? 0) ")
        description.append(job.skill_category ?? "")
//        description.append(" skill workers ")
        description.append(" with ")
        description.append(job.experiance_range ?? "")
        description.append(" experience.")
        descriptionLabel.text = description
        
        locationLabel.text = job.location ?? ""
        
        let skillLabelAttributedString = NSMutableAttributedString()
        skillLabelAttributedString.appendNormalText("SKILL".localized, size: .size_13,color: .black)
        skillLabelAttributedString.appendBoldText(" - \(job.skill_category ?? "")", size: .size_13,color: .black)
        skillLabel.attributedText = skillLabelAttributedString
        
        let startDatelabelAttributedString = NSMutableAttributedString()
        startDatelabelAttributedString.appendNormalText("START_DATE".localized, size: .size_13,color: .black)
        startDatelabelAttributedString.appendBoldText(" - \(job.start_date?.getFormattedDate(date_string: job.start_date ?? "", resultDateFormat: "dd MMM yyyy") ?? "")", size: .size_13,color: .black)
        startDatelabel.attributedText = startDatelabelAttributedString
        
        let endDateLabelAttributedString = NSMutableAttributedString()
        endDateLabelAttributedString.appendNormalText("END_DATE".localized, size: .size_13,color: .black)
        endDateLabelAttributedString.appendBoldText(" - \(job.end_date?.getFormattedDate(date_string: job.end_date ?? "", resultDateFormat: "dd MMM yyyy") ?? "")", size: .size_13,color: .black)
        endDateLabel.attributedText = endDateLabelAttributedString
        
        let noEmployessLabelAttributedString = NSMutableAttributedString()
        noEmployessLabelAttributedString.appendNormalText("NO_EMPLOYESS".localized, size: .size_13,color: .black)
        noEmployessLabelAttributedString.appendBoldText(" - \(job.number_of_employees ?? 0)", size: .size_13,color: .black)
        noEmployessLabel.attributedText = noEmployessLabelAttributedString
        
        if let image = job.agency?.logo {
            let placeholder = UIImage(named: "ic_profile")
            self.companyImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
    }
    
    // Function to apply shadow
    func applyShadow(to view: UIView) {
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.shadowColor = UIColor.black.cgColor  // Set shadow color (black)
        view.layer.shadowOpacity = 0.15  // Set shadow opacity (15%)
        view.layer.shadowOffset = CGSize(width: 0, height: 0)  // X and Y set to 0
        view.layer.shadowRadius = 15  // Blur effect (matches the Blur parameter in Figma)
        
        // Optional: Spread effect (increases shadow bounds)
        view.layer.shadowPath = UIBezierPath(rect: view.bounds.insetBy(dx: 0, dy: 0)).cgPath
        view.layer.masksToBounds = false
    }
}

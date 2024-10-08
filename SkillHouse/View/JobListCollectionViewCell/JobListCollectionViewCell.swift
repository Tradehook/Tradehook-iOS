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
        
        descriptionLabel.font = UIFont().Bold(for: FontSize.size_16)
        descriptionLabel.text = "Ironworks need 10 carpenter  skill workers... "
        locationLabel.font = UIFont().regular(for: FontSize.size_13)
        locationLabel.text = "Melbourne, Victoria"
        
        let skillLabelAttributedString = NSMutableAttributedString()
        skillLabelAttributedString.appendNormalText("SKILL".localized, size: .size_13,color: .black)
        skillLabelAttributedString.appendBoldText(" - Wall Painting", size: .size_13,color: .black)
        skillLabel.attributedText = skillLabelAttributedString
        
        let startDatelabelAttributedString = NSMutableAttributedString()
        startDatelabelAttributedString.appendNormalText("START_DATE".localized, size: .size_13,color: .black)
        startDatelabelAttributedString.appendBoldText(" - 25 July 2024", size: .size_13,color: .black)
        startDatelabel.attributedText = startDatelabelAttributedString
        
        let endDateLabelAttributedString = NSMutableAttributedString()
        endDateLabelAttributedString.appendNormalText("END_DATE".localized, size: .size_13,color: .black)
        endDateLabelAttributedString.appendBoldText(" - 30 July 2024", size: .size_13,color: .black)
        endDateLabel.attributedText = endDateLabelAttributedString
        
        let noEmployessLabelAttributedString = NSMutableAttributedString()
        noEmployessLabelAttributedString.appendNormalText("NO_EMPLOYESS".localized, size: .size_13,color: .black)
        noEmployessLabelAttributedString.appendBoldText(" - 30", size: .size_13,color: .black)
        noEmployessLabel.attributedText = noEmployessLabelAttributedString
//        applyShadow(to: holdView)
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

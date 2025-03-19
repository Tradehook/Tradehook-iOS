//
//  WorkListingTableViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class WorkListingTableViewCell: UITableViewCell {

    @IBOutlet weak var workTypeLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var companyDetailLabel: UILabel!
    @IBOutlet weak var companyLogoImageView: UIImageView!
    @IBOutlet weak var holdView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUIForCell()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUIForCell() {
        
        self.contentView.layer.cornerRadius = 20
        self.holdView.layer.cornerRadius = 20
        self.companyLogoImageView.layer.cornerRadius = self.companyLogoImageView.frame.height / 2
        self.companyLogoImageView.borderColor = UIColor.borderColor
        self.companyLogoImageView.borderWidth = 1
    }
    
    func configure(with job: JobListDetails) {
        if let image = job.agency?.logo {
            let placeholder = UIImage(named: "ic_profile")
            self.companyLogoImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
        }
        
        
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
        self.companyDetailLabel.text = description
        if let firstPart = job.location?.components(separatedBy: ",").first {
            self.locationLabel.text = firstPart
        }
        self.workTypeLabel.text = job.skill_category ?? ""
    }
}

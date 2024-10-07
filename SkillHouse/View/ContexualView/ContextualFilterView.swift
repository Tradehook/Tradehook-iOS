//
//  ContextualFilterView.swift
//  Playfora
//
//  Created by Jaykumar on 19/09/23.
//  Copyright © 2023 Playfora. All rights reserved.
//

import UIKit

class ContextualFilterView: UIView {
    
    @IBOutlet weak var listViewCheckmarkButton: UIButton!
    @IBOutlet weak var mapViewCheckmarkButton: UIButton!
    @IBOutlet weak var mapViewLabel: UILabel!
    @IBOutlet weak var listViewLabel: UILabel!
    @IBOutlet weak var layoutLabel: UILabel!
    @IBOutlet weak var filterLabel: UILabel!
    @IBOutlet var contentView: UIView!
    @IBOutlet weak var filterCollectionView: UICollectionView!
    
    var dismiss:()->Void = {}
    var filterTapped:(String)->Void = {_ in }
//    var selectedFilterType = UserDefaults.hasFollowedFilter().statusString.uppercased()
    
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
        Bundle.main.loadNibNamed("ContextualFilterView", owner: self, options: nil)
        translatesAutoresizingMaskIntoConstraints = false
        
        if contentView != nil {
            addSubview(contentView)
//            fill(containerView: self, with: contentView)
        }
        setupView()
    }
    
    private func setupView() {
//        filterCollectionView.delegate = self
//        filterCollectionView.dataSource = self
//        filterCollectionView.register(UINib(nibName: "FilterCell", bundle: nil), forCellReuseIdentifier: "FilterCell")
    }
    
    @IBAction func dismissTapped(_ sender: UIButton) {
        dismiss()
    }
    
    @IBAction func mapViewCheckmarkButton(_ sender: Any) {
        
    }
    
    @IBAction func listViewCheckmarkButtonAction(_ sender: Any) {
        
    }
}

// TableView Delegate Setup
//extension ContextualFilterView : UITableViewDelegate , UITableViewDataSource {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return CampaignDisplayStatus.allCases.count - 1
//    }
//    
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = tableView.dequeueReusableCell(withIdentifier: "FilterCell") as! FilterCell
//        let filterType = CampaignDisplayStatus.allCases[indexPath.row].statusString
//        if filterType == CampaignDisplayStatus.cancelled.statusString {
//            cell.filterLabel.text = "CANCELED".localized()
//        } else {
//            cell.filterLabel.text = filterType
//        }
//        
//        if selectedFilterType.capitalized == filterType {
//            cell.holdView.backgroundColor = AppColors.gray5151
//            cell.checkmarkImage.isHidden = false
//            cell.filterLabel.font = .appFont(ofSize: 16,weight: .medium)
//        } else {
//            cell.holdView.backgroundColor = .white
//            cell.checkmarkImage.isHidden = true
//            cell.filterLabel.font = .appFont(ofSize: 16,weight: .regular)
//        }
//        return cell
//    }
//    
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        filterTapped(CampaignDisplayStatus.allCases[indexPath.row].statusString.uppercased())
//        selectedFilterType = CampaignDisplayStatus.allCases[indexPath.row].statusString.uppercased()
//        filterTableList.reloadData()
//        dismiss()
//    }
//    
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 50
//    }
//}

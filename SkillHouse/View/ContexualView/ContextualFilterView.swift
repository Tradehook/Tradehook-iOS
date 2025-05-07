//
//  ContextualFilterView.swift
//  Playfora
//
//  Created by Jaykumar on 19/09/23.
//  Copyright © 2023 Playfora. All rights reserved.
//

import UIKit

protocol ContextualFilterViewDelegate: AnyObject {
    func tappedMap()
}

class ContextualFilterView: UIView {
    
    @IBOutlet weak var mapAddressLabel: UILabel!
    @IBOutlet weak var applyFilter: UIButton!
    @IBOutlet weak var skillCategoryLabel: UILabel!
    @IBOutlet weak var listViewCheckmarkButton: UIButton!
    @IBOutlet weak var mapViewCheckmarkButton: UIButton!
    @IBOutlet weak var mapViewLabel: UILabel!
    @IBOutlet weak var listViewLabel: UILabel!
    @IBOutlet weak var layoutLabel: UILabel!
    @IBOutlet weak var filterLabel: UILabel!
    @IBOutlet var contentView: UIView!
    @IBOutlet weak var clearFilterButton: UIButton!
    @IBOutlet weak var filterCollectionView: UICollectionView!
    
    var dismiss:()->Void = {}
    var filterTapped:(Bool,[FatchSettingSubInfo])->Void = {_,_ in }
    var clearFilterTapped:(Bool,[FatchSettingSubInfo])->Void = {_,_ in }
    var skillId = 0
    var experienceId = 0
    var delegate : ContextualFilterViewDelegate?
    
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
            Bundle.main.loadNibNamed("ContextualFilterView", owner: self, options: nil)
            self.addSubview(self.contentView)
            self.contentView.frame = self.bounds
            self.contentView.autoresizingMask = [.flexibleHeight , .flexibleWidth]
            self.setupView()
        }
    }
    
    private func setupView() {
        self.contentView.layer.cornerRadius = 30
        self.contentView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        self.filterLabel.text = "FILTER".localized
        self.layoutLabel.text = "LAYOUT_VIEW".localized
        self.mapViewLabel.text = "MAP_VIEW".localized
        self.listViewLabel.text = "LIST_VIEW".localized
        self.skillCategoryLabel.text = "SKILL_CATEGORY".localized
        
        self.applyFilter.setTitle("APPLY".localized, for: .normal)
        self.applyFilter.titleLabel?.font = UIFont().Bold(for: FontSize.size_17)
        self.mapAddressLabel.font = UIFont().regular(for: FontSize.size_14)
        self.applyFilter.layer.cornerRadius = self.applyFilter.frame.height / 2
        
        self.filterLabel.font = UIFont().Bold(for: FontSize.size_20)
        self.layoutLabel.font = UIFont().regular(for: FontSize.size_16)
        self.mapViewLabel.font = UIFont().regular(for: FontSize.size_16)
        self.listViewLabel.font = UIFont().regular(for: FontSize.size_16)
        self.skillCategoryLabel.font = UIFont().regular(for: FontSize.size_16)
        self.clearFilterButton.titleLabel?.font = UIFont().regular(for: FontSize.size_16)
        // Create the collection view layout
        let layout = LeftAlignedFlowLayout()
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
//        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        
        // Initialize collection view
        filterCollectionView.collectionViewLayout = layout
        filterCollectionView.delegate = self
        filterCollectionView.dataSource = self
        filterCollectionView.register(cellId: .SkillCategoryCollectionView)
        
        
        if isMapSelected {
            self.mapViewCheckmarkButton.setImage(UIImage(named: "ic_checkmark"), for: .normal)
            self.listViewCheckmarkButton.setImage(UIImage(named: "ic_uncheckmark"), for: .normal)
        } else {
            self.mapViewCheckmarkButton.setImage(UIImage(named: "ic_uncheckmark"), for: .normal)
            self.listViewCheckmarkButton.setImage(UIImage(named: "ic_checkmark"), for: .normal)
        }
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        delegate?.tappedMap()
    }
    
    @IBAction func clearFilterButtonAction(_ sender: Any) {
        if var skills = userLoginModule.fetchSettingDetails.data?.skills {
            for i in skills.indices {
                skills[i].isSelected = false
            }
            userLoginModule.fetchSettingDetails.data?.skills = skills
        }
        clearFilterTapped(isMapSelected,[FatchSettingSubInfo]())
    }
    
    @IBAction func dismissTapped(_ sender: UIButton) {
        dismiss()
    }
    
    @IBAction func mapViewCheckmarkButton(_ sender: Any) {
        self.mapViewCheckmarkButton.setImage(UIImage(named: "ic_checkmark"), for: .normal)
        self.listViewCheckmarkButton.setImage(UIImage(named: "ic_uncheckmark"), for: .normal)
        isMapSelected = true
    }
    
    @IBAction func applyFilterButtonAction(_ sender: Any) {
        let selectedSkills = userLoginModule.fetchSettingDetails.data?.skills?.filter( { $0.isSelected == true }) ?? [FatchSettingSubInfo]()
        filterTapped(isMapSelected, selectedSkills)
    }
    
    @IBAction func listViewCheckmarkButtonAction(_ sender: Any) {
        self.mapViewCheckmarkButton.setImage(UIImage(named: "ic_uncheckmark"), for: .normal)
        self.listViewCheckmarkButton.setImage(UIImage(named: "ic_checkmark"), for: .normal)
        isMapSelected = false
    }
}

extension ContextualFilterView: UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return userLoginModule.fetchSettingDetails.data?.skills?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeue(cellId: .SkillCategoryCollectionView, indexPath: indexPath) as! SkillCategoryCollectionView
        let skill = userLoginModule.fetchSettingDetails.data?.skills?[indexPath.row].name ?? ""
        let isSelected = userLoginModule.fetchSettingDetails.data?.skills?[indexPath.row].isSelected ?? false
        cell.setupUI(categoryName: skill, isSelected: isSelected)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        // Calculate dynamic size based on text content
//        let skill = userLoginModule.fetchSettingDetails.data?.skills?[indexPath.row].name ?? ""
//        let width = skill.size(withAttributes: [NSAttributedString.Key.font : UIFont().regular(for: FontSize.size_16)]).width + 60 // Add padding to the cell
        
        let label = UILabel()
        label.text = userLoginModule.fetchSettingDetails.data?.skills?[indexPath.row].name ?? ""
        label.font = UIFont().regular(for: FontSize.size_16)
        label.sizeToFit()
        
        return CGSize(width: label.frame.width + 60, height: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let isSelected = userLoginModule.fetchSettingDetails.data?.skills?[indexPath.row].isSelected ?? false
        userLoginModule.fetchSettingDetails.data?.skills?[indexPath.row].isSelected = !isSelected
        filterCollectionView.reloadData()
    }
    
    // Set the minimum spacing between cells
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10 // Space between items in the same row
    }
    
    // Set the minimum line spacing (vertical) between rows
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10 // Space between rows
    }
}

class LeftAlignedFlowLayout: UICollectionViewFlowLayout {
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        guard let attributes = super.layoutAttributesForElements(in: rect) else { return nil }
        
        var leftMargin = sectionInset.left
        var maxY: CGFloat = -1.0
        
        for layoutAttribute in attributes {
            if layoutAttribute.representedElementCategory == .cell {
                if layoutAttribute.frame.origin.y >= maxY {
                    leftMargin = sectionInset.left
                }
                layoutAttribute.frame.origin.x = leftMargin
                leftMargin += layoutAttribute.frame.width + minimumInteritemSpacing
                maxY = max(layoutAttribute.frame.maxY, maxY)
            }
        }
        return attributes
    }
}

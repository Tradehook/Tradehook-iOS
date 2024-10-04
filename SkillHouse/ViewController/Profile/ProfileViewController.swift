//
//  ProfileViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class ProfileViewController: UIViewController {

    @IBOutlet weak var badgeLabel: UILabel!
    @IBOutlet weak var skillLabel: UILabel!
    @IBOutlet weak var postLabel: UILabel!
    @IBOutlet weak var connectLabel: UILabel!
    @IBOutlet weak var connectNumberLabel: UILabel!
    @IBOutlet weak var postNumberLabel: UILabel!
    @IBOutlet weak var skillTypeLabel: UILabel!
    @IBOutlet weak var badgeTypeLabel: UILabel!
    @IBOutlet weak var topHoldView: UIView!
    @IBOutlet weak var fiveStar: UIImageView!
    @IBOutlet weak var fourStar: UIImageView!
    @IBOutlet weak var threeStar: UIImageView!
    @IBOutlet weak var twoStar: UIImageView!
    @IBOutlet weak var oneStar: UIImageView!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var verifyIcon: UIImageView!
    
    @IBOutlet weak var postSectionLabel: UILabel!
    @IBOutlet weak var videoLabel: UILabel!
    @IBOutlet weak var photoLabel: UILabel!
    @IBOutlet weak var postHoldView: UIView!
    @IBOutlet weak var videoHoldView: UIView!
    @IBOutlet weak var photoHoldView: UIView!
    
    @IBOutlet weak var collectionViewHeightConst: NSLayoutConstraint!
    @IBOutlet weak var gridCollectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
        let layout = PinterestLayout()
        gridCollectionView.collectionViewLayout = layout
        gridCollectionView.backgroundColor = .clear
        gridCollectionView.delegate = self
        gridCollectionView.dataSource = self
        gridCollectionView.register(cellId: .GridPhotoCollectionViewCell)
        
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        self.photoHoldView.layer.cornerRadius = self.photoHoldView.frame.height / 2
        self.videoHoldView.layer.cornerRadius = self.videoHoldView.frame.height / 2
        self.postHoldView.layer.cornerRadius = self.postHoldView.frame.height / 2
        self.profileImage.layer.cornerRadius = self.profileImage.frame.height / 2
        
        self.photoLabel.text = "PHOTO".localized
        self.videoLabel.text = "VIDEOS".localized
        self.postSectionLabel.text = "POSTS".localized
        
        self.badgeLabel.text = "BADGE".localized
        self.skillLabel.text = "SKILL".localized
        self.postLabel.text = "POST".localized
        self.connectLabel.text = "CONNECTIONS".localized
        
        DispatchQueue.main.async {
            let viewHeight = self.view.frame.size.height
            self.collectionViewHeightConst.constant = (viewHeight - 410)
        }
    }
    
    func setupTopTabbarUI (tabView: UIView,tabLabel: UILabel) {
        UIView.animate(withDuration: 1.0) {
            self.videoHoldView.backgroundColor = .white
            self.postHoldView.backgroundColor = .white
            self.photoHoldView.backgroundColor = .white
            tabView.backgroundColor = .appBlue
            
            self.videoLabel.textColor = .black
            self.postSectionLabel.textColor = .black
            self.photoLabel.textColor = .black
            
            tabLabel.textColor = .white
        }
    }
    
    func createLayout() -> UICollectionViewLayout {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        // Define group sizes: two different heights for items
        let groupSizeShort = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .absolute(200))
        let groupSizeTall = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .absolute(250))
        
        // Two different group types for variety
        let groupShort = NSCollectionLayoutGroup.vertical(layoutSize: groupSizeShort, subitems: [item])
        let groupTall = NSCollectionLayoutGroup.vertical(layoutSize: groupSizeTall, subitems: [item])
        
        // Combine into a section
        let section = NSCollectionLayoutSection(group: groupTall) // Example for taller group
        section.orthogonalScrollingBehavior = .none
        
        return UICollectionViewCompositionalLayout(section: section)
    }
    
    @IBAction func editButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func chatMessageAction(_ sender: Any) {
        
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func sideMenuButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .SideMenuViewController) as? SideMenuViewController else {
            return
        }
        let transition = CATransition()
        transition.duration = 0.3
        transition.type = CATransitionType.moveIn
        transition.subtype = CATransitionSubtype.fromLeft
        self.navigationController?.view.layer.add(transition, forKey: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func postButtonAction(_ sender: Any) {
        setupTopTabbarUI(tabView: self.postHoldView,tabLabel: postSectionLabel)
    }
    
    @IBAction func videoButtonAction(_ sender: Any) {
        setupTopTabbarUI(tabView: self.videoHoldView,tabLabel: videoLabel)
    }
    
    @IBAction func photoButtonAction(_ sender: Any) {
        setupTopTabbarUI(tabView: self.photoHoldView,tabLabel: photoLabel)
    }
}

extension ProfileViewController: UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeue(cellId: .GridPhotoCollectionViewCell, indexPath: indexPath) as! GridPhotoCollectionViewCell
        cell.backgroundColor = .lightGray
        return cell
    }
    
}

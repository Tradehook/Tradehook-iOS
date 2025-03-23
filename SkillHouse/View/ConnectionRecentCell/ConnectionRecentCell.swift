
import Foundation
import UIKit


class ConnectionRecentCell: UICollectionViewCell {
    
    
    // MARK: - Outlets
    
    @IBOutlet private(set) weak var nameLabel: UILabel!
    @IBOutlet private(set) weak var connectionImage: UIImageView!
    @IBOutlet private(set) weak var connectionBackgroundView: UIView!
    @IBOutlet private(set) weak var middleTileLabel: UILabel!
    @IBOutlet private(set) weak var checkMarkImage: UIImageView!

    @IBOutlet private weak var connectionViewWidth : NSLayoutConstraint!
    @IBOutlet private weak var connectionViewHeight : NSLayoutConstraint!
    // MARK: - Properties
    
    override var isSelected: Bool {
        didSet {
        }
    }
    
    
    // MARK: - Overriden methods
    
    override func awakeFromNib() {
        super.awakeFromNib()
        connectionViewWidth.constant = (UIScreen.main.bounds.size.width - 72)/4 - 4
        connectionViewWidth.constant = (UIScreen.main.bounds.size.width - 72)/4 - 4
        contentView.backgroundColor = .clear
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        nameLabel.font = UIFont().regular(for: FontSize.size_14)
        connectionImage.layer.cornerRadius = connectionViewHeight.constant/2
        connectionImage.layer.masksToBounds = true
        connectionImage.layer.borderWidth = 2.0
        connectionImage.layer.borderColor = UIColor.init(red: 161.0/255.0, green: 161.0/255.0, blue: 161.0/255.0, alpha: 0.2).cgColor
        
        connectionImage.layer.masksToBounds = true
        connectionImage.layer.shadowOffset = CGSize(width: 0.0, height: 0.0)
        connectionImage.layer.shadowRadius = 2.0
        connectionImage.layer.shadowOpacity = 0.15
    }
    
    
    // MARK: - Interface
    
    func setup(firstName: String, lastName: String,imageUrl: String, isSelectd : Bool) {
        let placeholder = UIImage(named: "ic_profile")
        self.nameLabel.text = firstName + " " + lastName
        if imageUrl == "" {
            self.connectionImage.sd_setImage(with: URL(string: imageUrl), placeholderImage: placeholder, options: [], completed: nil)
        } else {
            self.connectionImage.image = placeholder
        }
        middleTileLabel.text = ""
        self.checkMarkImage.isHidden = !isSelectd
    }
    
}



import Foundation
import UIKit

/// Extension of UITableView
/// It is useful feature that helps in adding more functionality to an existing Class
extension UITableView {
    /// Set empty tableView placeholder message
    /// - Parameters:
    ///   - title: title in String
    ///   - message: message in String
    ///   - messageImage: messageImage in UIImage
    func setEmptyView(title: String, message: String = "", messageImage: UIImage? = nil) {
        
        let emptyView = UIView(frame: CGRect(x: self.center.x, y: self.center.y, width: self.bounds.size.width, height: self.bounds.size.height))
        
        let messageImageView = UIImageView()
        let titleLabel = UILabel()
        let messageLabel = UILabel()
        
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.textColor = UIColor.black
//        titleLabel.font = UIFont(name: FontName.semiBold.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_20))
//        
//        messageLabel.textColor = UIColor.lightGray
//        messageLabel.font = UIFont(name: FontName.medium.rawValue, size: setFontSizeAsPerDeviceHeight(currentSize: .size_14))
        
        emptyView.addSubview(titleLabel)
        emptyView.addSubview(messageLabel)
        
        if messageImage != nil {
            messageImageView.backgroundColor = .clear
            messageImageView.translatesAutoresizingMaskIntoConstraints = false
            emptyView.addSubview(messageImageView)
            messageImageView.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor).isActive = true
            messageImageView.topAnchor.constraint(equalTo: emptyView.topAnchor).isActive = true
            messageImageView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width * 300 / 375).isActive = true
            messageImageView.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.width * 250 / 375).isActive = true
            titleLabel.topAnchor.constraint(equalTo: messageImageView.bottomAnchor, constant: 10).isActive = true
            titleLabel.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor).isActive = true
        }
        else {
            titleLabel.centerYAnchor.constraint(equalTo: emptyView.centerYAnchor, constant: -20).isActive = true
            titleLabel.leadingAnchor.constraint(equalTo: emptyView.leadingAnchor, constant: 15).isActive = true
            titleLabel.trailingAnchor.constraint(equalTo: emptyView.trailingAnchor, constant: -15).isActive = true
        }
        
        messageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10).isActive = true
        messageLabel.leadingAnchor.constraint(equalTo: emptyView.leadingAnchor, constant: 15).isActive = true
        messageLabel.trailingAnchor.constraint(equalTo: emptyView.trailingAnchor, constant: -15).isActive = true
        messageLabel.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor).isActive = true
        
        
        messageImageView.image = messageImage
        
        titleLabel.text = title
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        
        messageLabel.text = message
        messageLabel.numberOfLines = 0
        messageLabel.textAlignment = .center
        
//        UIView.animate(withDuration: 1, animations: {
//
//            messageImageView.transform = CGAffineTransform(rotationAngle: .pi / 10)
//        }, completion: { (finish) in
//            UIView.animate(withDuration: 1, animations: {
//                messageImageView.transform = CGAffineTransform(rotationAngle: -1 * (.pi / 10))
//            }, completion: { (finishh) in
//                UIView.animate(withDuration: 1, animations: {
//                    messageImageView.transform = CGAffineTransform.identity
//                })
//            })
//
//        })
        
        self.backgroundView = emptyView
        self.separatorStyle = .none
    }
    
    /// Restore tableview (Remove background view)
    func restore() {
        self.backgroundView = nil
        self.separatorStyle = .none
        
    }
    
    /// Convenient method to register cells
    /// - Parameters:
    /// - cellId: cell id with type TableViewCellIdentifiers
    func register(cellId: TableViewCellIdentifiers) {
        register(UINib(nibName: cellId.rawValue, bundle: nil), forCellReuseIdentifier: cellId.rawValue)
    }

    func dequeue(cellId: TableViewCellIdentifiers, indexPath: IndexPath) -> UITableViewCell {
        return dequeueReusableCell(withIdentifier: cellId.rawValue, for: indexPath)
    }
    
    func scrollToBottom(){
        
        DispatchQueue.main.async {
            let indexPath = IndexPath(
                row: self.numberOfRows(inSection:  self.numberOfSections-1) - 1,
                section: self.numberOfSections - 1)
            if self.hasRowAtIndexPath(indexPath: indexPath) {
                self.scrollToRow(at: indexPath, at: .bottom, animated: true)
            }
        }
    }
    
    func hasRowAtIndexPath(indexPath: IndexPath) -> Bool {
        return indexPath.section < self.numberOfSections && indexPath.row < self.numberOfRows(inSection: indexPath.section)
    }
}


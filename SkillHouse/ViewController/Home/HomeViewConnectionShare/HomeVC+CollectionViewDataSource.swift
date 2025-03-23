
import Foundation
import UIKit

// MARK: - UICollectionViewDataSource -

extension HomeViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return connectionViewModule.friendListDetails.data?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueCell(ConnectionRecentCell.self, withIdentifier: ConnectionRecentCell.reuseIdentifier, for: indexPath)
    
        if indexPath.row < connectionViewModule.friendListDetails.data?.count ?? 0 {
            if let connectionData = connectionViewModule.friendListDetails.data?[indexPath.row] {
              
                var isSelected : Bool = false
                if self.selectedConnections.count > 0 {
                    let exists = selectedConnections.contains { $0.id == connectionData.id }
                    isSelected = exists
                }
                cell.setup(firstName: connectionData.first_name ?? "", lastName: connectionData.last_name ?? "", imageUrl: connectionData.profile_picture ?? "", isSelectd:isSelected)
            }
        }
        return cell
    }
    
}


import Foundation
import UIKit

// MARK: - UICollectionViewDelegate -

extension HomeViewController: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        
        if indexPath.row < connectionViewModule.friendListDetails.data?.count ?? 0 {
            if let connectionData = connectionViewModule.friendListDetails.data?[indexPath.row] {
                self.shareWithConnection(selecteduserInfo: connectionData)
            }
        }
     
        return true
        
    }
    
}

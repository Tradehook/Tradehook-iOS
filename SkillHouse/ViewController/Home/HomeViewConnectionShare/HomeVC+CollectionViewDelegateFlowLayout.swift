
import Foundation
import UIKit

// MARK: - UICollectionViewDelegateFlowLayout -

extension HomeViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if (UIDevice.current.userInterfaceIdiom == .pad) {
            return CGSize(width: (UIScreen.main.bounds.size.width - 72)/4 , height: (UIScreen.main.bounds.size.width - 72)/4 + 50)
        } else {
            return CGSize(width: (UIScreen.main.bounds.size.width - 72)/4 , height: (UIScreen.main.bounds.size.width - 72)/4 + 50)
        }

    }
}

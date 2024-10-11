//
//  MapListingViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 07/10/24.
//

import UIKit
import GoogleMaps

class MapListingViewController: UIViewController {

    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var jobListCollectionViewHoldView: UIView!
    @IBOutlet weak var searchHoldView: UIView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var jobListCollectionView: UICollectionView!
    
    var homeModule = JobViewModule()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI() {
        self.searchHoldView.layer.cornerRadius = self.searchHoldView.frame.height / 2
        self.searchHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        self.searchHoldView.layer.borderWidth = 1
        self.searchTF.placeholder = "SEARCH_PLACEHOLDER".localized
        DispatchQueue.main.async {
            self.searchTF.font = UIFont().Bold(for: FontSize.size_16)
        }
        
        self.jobListCollectionView.delegate = self
        self.jobListCollectionView.dataSource = self
        self.jobListCollectionView.register(cellId: .JobListCollectionViewCell)
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
//        setupMapView()
        getJobListing()
    }
    
    func setupMapView() {
        let options = GMSMapViewOptions()
        options.camera = GMSCameraPosition.camera(withLatitude: -33.86, longitude: 151.20, zoom: 6.0)
        options.frame = self.view.bounds
        
        let mapView = GMSMapView(options: options)
        self.holdView.addSubview(mapView)
        
        // Creates a marker in the center of the map.
        let marker = GMSMarker()
        marker.position = CLLocationCoordinate2D(latitude: -33.86, longitude: 151.20)
        marker.title = "Sydney"
        marker.snippet = "Australia"
        marker.map = mapView
    }
    
    // Home Feed Get API
    func getJobListing(){
        showLoder()
        let param = ["latitude":30.9010,"logitude":75.8573,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit] as [String : Any]
        homeModule.jobListing(params: param) { data, status, mes in
            hideLoader()
//            if data?.status ?? false {
//                
//            }else {
//                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
//            }
            self.jobListCollectionView.reloadData()
        }
    }
    
    @IBAction func filterButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .FilterViewController) as? FilterViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        present(vc, animated: false, completion: nil)
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        dismissViewController(animated: false)
    }
}

extension MapListingViewController: UICollectionViewDelegate, UICollectionViewDataSource , UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return homeModule.jobListDetails.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeue(cellId: .JobListCollectionViewCell, indexPath: indexPath) as! JobListCollectionViewCell
        cell.configure(with: homeModule.jobListDetails[indexPath.row])
        
        if !homeModule.thisAPILastPage {
            if (indexPath.row + 1) == homeModule.jobListDetails.count {
                homeModule.pageId += 1
                getJobListing()
            }
        }
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.view.frame.size.width / 1.4, height: jobListCollectionView.frame.size.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingDetailsViewController) as? JobListingDetailsViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

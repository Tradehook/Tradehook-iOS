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
    var WorkItem : DispatchWorkItem?
    var skils = [FatchSettingSubInfo]()
    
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
        let skillIds = self.skils.map { $0.id }
        self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds)
        searchTF.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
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
    
    @objc func textFieldDidChange(textField: UITextField){
        WorkItem?.cancel()
        let NowWorkItem = DispatchWorkItem{
            self.homeModule.clearData()
            self.jobListCollectionView.reloadData()
            let skillIds = self.skils.map { $0.id }
            self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds)
        }
        WorkItem = NowWorkItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: NowWorkItem)
    }
    
    // Home Feed Get API
    func getJobListing(search:String,skillId:[Int?]){
        showLoder()
        var param = [String:Any]()
        if search.isEmpty {
            param =  ["latitude":30.9010,"logitude":75.8573,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit,"skill_id":skillId] as [String : Any]
        } else {
            param = ["latitude":30.9010,"logitude":75.8573,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit,"search":search,"skill_id":skillId] as [String : Any]
        }
        
        homeModule.jobListing(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.jobListCollectionView.reloadData()
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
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
                let skillIds = self.skils.map { $0.id }
                getJobListing(search: searchTF.text ?? "", skillId: skillIds)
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
        let navController = UINavigationController(rootViewController: vc)
        navController.modalPresentationStyle = .fullScreen  // Optional
        vc.isFlowMaping = true
        vc.jobDetails = homeModule.jobListDetails[indexPath.row]
        present(navController, animated: true, completion: nil)
    }
}

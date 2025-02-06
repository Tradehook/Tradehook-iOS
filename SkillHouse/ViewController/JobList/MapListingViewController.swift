//
//  MapListingViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 07/10/24.
//

import UIKit
import GoogleMaps
import MapKit
import CoreLocation

class MapListingViewController: UIViewController {

    @IBOutlet weak var mapView: GMSMapView!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var jobListCollectionViewHoldView: UIView!
    @IBOutlet weak var searchHoldView: UIView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var jobListCollectionView: UICollectionView!
    
    var homeModule = JobViewModule()
    var WorkItem : DispatchWorkItem?
    var skils = [FatchSettingSubInfo]()
    var locationManagerHalper = LocationManager()
    var coordinates : Coordinates?
    var locationAddress : String?
    var marker = GMSMarker()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    
    override func viewWillAppear(_ animated: Bool) {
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
        
        let skillIds = self.skils.map { $0.id }
        searchTF.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        
        locationManagerHalper.delegate = self
        locationManagerHalper.requestLocationPermission()
        locationManagerHalper.startUpdatingLocation()
        self.mapView.isHidden = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            if self.coordinates?.latitude != nil {
                self.mapView.isHidden = false
                self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: self.coordinates?.longitude ?? 0.0,latitude: self.coordinates?.latitude ?? 0.0)
                self.setupMap(logitude: self.coordinates?.longitude ?? 0.0, latitude: self.coordinates?.latitude ?? 0.0)
                self.addPinToMap(latitude: self.coordinates?.latitude ?? 0, longitude: self.coordinates?.longitude ?? 0, title: "")
                
            } else {
                if let location = self.locationManagerHalper.currentLocation {
                    self.mapView.isHidden = false
                    self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                    self.setupMap(logitude: location.coordinate.longitude, latitude: location.coordinate.latitude)
                }
            }
        }
    }
    
    //MARK: - Map Method
    func setupMap(logitude: Double,latitude: Double){
        let camera = GMSCameraPosition.camera(withLatitude:latitude , longitude: logitude, zoom: 10.5)
        mapView.camera = camera
        mapView.delegate = self
        mapView.isMyLocationEnabled = true
        do{
            if let styleURL = Bundle.main.url(forResource: "style", withExtension: "json") {
                mapView.mapStyle = try GMSMapStyle(contentsOfFileURL: styleURL)
            } else {
                print("Unable to find style.json")
            }
        } catch {
            print("not working")
        }
    }
    
    func addPinToMap(latitude:Double, longitude:Double, title:String) {
        // Create a marker
        let marker = GMSMarker()
        marker.position = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        marker.title = title
        if title.isEmpty == true {
            marker.icon = UIImage(named: "ic_searchLocationPin")
        } else {
            marker.icon = UIImage(named: "ic_map_blue_pin")
        }
        marker.map = mapView
    }
    
    // GMSMapViewDelegate - Custom Info Window
    func mapView(_ mapView: GMSMapView, markerInfoWindow marker: GMSMarker) -> UIView? {
        // You can return a custom UIView here or return nil for the default info window
        return nil // Default info window will be used
    }
    
    @objc func textFieldDidChange(textField: UITextField){
        WorkItem?.cancel()
        let NowWorkItem = DispatchWorkItem{
            self.homeModule.clearData()
            self.marker.map = nil
            self.jobListCollectionView.reloadData()
            let skillIds = self.skils.map { $0.id }
            if self.coordinates?.latitude != nil {
                self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: self.coordinates?.longitude ?? 0.0,latitude: self.coordinates?.latitude ?? 0.0)
            } else {
                if let location = self.locationManagerHalper.currentLocation {
                    self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                }
            }
        }
        WorkItem = NowWorkItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: NowWorkItem)
    }
    
    // Home Feed Get API
    func getJobListing(search:String,skillId:[Int?],logitude: Double,latitude: Double){
        showLoder()
        let skillIds = skillId.compactMap { $0 }.map { String($0) }.joined(separator: ",")
        var param = [String:Any]()
        if search.isEmpty {
            param =  ["latitude":latitude,"logitude":logitude,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit,"skill_id":skillIds] as [String : Any]
        } else {
            param = ["latitude":latitude,"logitude":logitude,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit,"address":search,"skill_id":skillIds] as [String : Any]
        }
        
        homeModule.jobListingForMap(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if data?.data?.isEmpty == false {
                    for index in 0...(self.homeModule.jobListDetails.count - 1) {
                        self.addPinToMap(latitude: Double(self.homeModule.jobListDetails[index].latitude ?? "") ?? 0.0, longitude: Double(self.homeModule.jobListDetails[index].longitude ?? "") ?? 0.0, title: self.homeModule.jobListDetails[index].agency?.agency_name ?? "")
                        print("pin added",self.homeModule.jobListDetails[index].latitude ?? "")
                        print("pin added",self.homeModule.jobListDetails[index].longitude ?? "")
                    }
                    self.jobListCollectionView.reloadData()
                }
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
        if coordinates?.latitude != nil && coordinates?.longitude != nil {
            vc.coordinates = coordinates ?? Coordinates()
            vc.locationAddress = locationAddress ?? ""
        }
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
        DispatchQueue.main.async {
            cell.configure(with: self.homeModule.jobListDetails[indexPath.row])
        }
        if !homeModule.thisAPILastPage {
            if (indexPath.row + 1) == homeModule.jobListDetails.count {
                homeModule.pageId += 1
                let skillIds = self.skils.map { $0.id }
                if self.coordinates?.latitude != nil {
                    self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: self.coordinates?.longitude ?? 0.0,latitude: self.coordinates?.latitude ?? 0.0)
                } else {
                    if let location = self.locationManagerHalper.currentLocation {
                        self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                    }
                }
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
        vc.jobId = homeModule.jobListDetails[indexPath.row].id ?? 0
        vc.jobDetails = homeModule.jobListDetails[indexPath.row]
        present(navController, animated: true, completion: nil)
    }
}

extension MapListingViewController : GMSMapViewDelegate {
    
    func mapView(_ mapView: GMSMapView, didTapAt coordinate: CLLocationCoordinate2D) {
        
    }
    
    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
        return true
    }
}

extension MapListingViewController: LocationManagerDelegate {
    func locationUpdated(_ location: CLLocation) {
        
    }
}


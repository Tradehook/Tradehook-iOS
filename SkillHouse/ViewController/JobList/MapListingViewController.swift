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
import GooglePlaces

class MapListingViewController: UIViewController {

    @IBOutlet weak var mapView: GMSMapView!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var jobListCollectionViewHoldView: UIView!
    @IBOutlet weak var searchHoldView: UIView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var jobListCollectionView: UICollectionView!
    @IBOutlet weak var notificationCounterLabel: UILabel!
    @IBOutlet weak var mapLocationButton: UIButton!

    @IBOutlet weak var listView: UIView!
    @IBOutlet weak var listingViewSearchHoldView: UIView!
    @IBOutlet weak var listingViewSearchTF: UITextField!
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var jobListTableView: UITableView!
    @IBOutlet weak var listingViewNotificationCounterLabel: UILabel!
    @IBOutlet weak var listLocationButton: UIButton!
    @IBOutlet weak var jobDetailsContainerView: UIView!

    var homeModule = JobViewModule()
    var WorkItem : DispatchWorkItem?
    var skils = [FatchSettingSubInfo]()
    var locationManagerHalper = LocationManager()
    var coordinates : Coordinates?
    var locationAddress : String?
    var marker = GMSMarker()
    var isTabBarClicked: Bool?
    var markers: [GMSMarker] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "JobsTabbarClicked"), object: nil)
        NotificationCenter.default.addObserver(self,
            selector: #selector(JobsTabbarClicked(_:)),
            name: NSNotification.Name("JobsTabbarClicked"),
            object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        setupUI()
    }
    
    func setupUI() {
        self.notificationCounterLabel.font = UIFont().Bold(for: .size_12)
        self.notificationCounterLabel.layer.cornerRadius = self.notificationCounterLabel.frame.height / 2
        self.notificationCounterLabel.layer.masksToBounds = true
        self.notificationCounterLabel.layer.borderColor = UIColor.white.cgColor
        self.notificationCounterLabel.layer.borderWidth = 1
        
        self.searchHoldView.layer.cornerRadius = self.searchHoldView.frame.height / 2
        self.searchHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        self.searchHoldView.layer.borderWidth = 1
        self.searchTF.placeholder = "SEARCH_PLACEHOLDER".localized
        
        self.listingViewNotificationCounterLabel.font = UIFont().Bold(for: .size_12)
        self.listingViewNotificationCounterLabel.layer.cornerRadius = self.listingViewNotificationCounterLabel.frame.height / 2
        self.listingViewNotificationCounterLabel.layer.masksToBounds = true
        self.listingViewNotificationCounterLabel.layer.borderColor = UIColor.white.cgColor
        self.listingViewNotificationCounterLabel.layer.borderWidth = 1
        
        self.listingViewSearchHoldView.layer.cornerRadius = self.listingViewSearchHoldView.frame.height / 2
        self.listingViewSearchHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        self.listingViewSearchHoldView.layer.borderWidth = 1
        self.listingViewSearchTF.placeholder = "SEARCH_PLACEHOLDER".localized
        
        DispatchQueue.main.async {
            self.searchTF.font = UIFont().Bold(for: FontSize.size_16)
            self.listingViewSearchTF.font = UIFont().Bold(for: FontSize.size_16)
        }
        
        self.jobListCollectionView.delegate = self
        self.jobListCollectionView.dataSource = self
        self.jobListCollectionView.register(cellId: .JobListCollectionViewCell)
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        
        self.jobListTableView.delegate = self
        self.jobListTableView.dataSource = self
        self.jobListTableView.register(cellId: .workListingTableViewCell)
        self.jobListTableView.showsVerticalScrollIndicator = false
        self.jobListTableView.showsHorizontalScrollIndicator = false
        
        let skillIds = self.skils.map { $0.id }
        searchTF.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        listingViewSearchTF.addTarget(self, action: #selector(litsingViewTextFieldDidChange), for: .editingChanged)
        
        locationManagerHalper.delegate = self
        locationManagerHalper.requestLocationPermission()
        locationManagerHalper.startUpdatingLocation()
        self.mapView.isHidden = true
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_HOMEFEED_EMPTY_MESSAGE".localized
        if listView.isHidden == true {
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
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                let skillIds = self.skils.map { $0.id }
                if self.coordinates?.latitude != nil {
                    self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: self.coordinates?.longitude ?? 0.0,latitude: self.coordinates?.latitude ?? 0.0)
                } else {
                    if let location = self.locationManagerHalper.currentLocation {
                        self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                    }
                }
            }
        }
    }
    
    func setupNavNotificationCount() {
        self.notificationCounterLabel.text = String(notificationCounter)
        self.notificationCounterLabel.isHidden = notificationCounter > 0 ? false : true
        self.listingViewNotificationCounterLabel.text = String(notificationCounter)
        self.listingViewNotificationCounterLabel.isHidden = notificationCounter > 0 ? false : true
    }
    
    @objc func JobsTabbarClicked(_ notification: Notification) {
        isTabBarClicked = true
        self.jobDetailsContainerView.isHidden = true
        // 👉 Show details as child only if more than one job exists
//        if self.homeModule.jobListDetails.count >= 1 && self.isTabBarClicked == true {
//            self.jobDetailsContainerView.isHidden = false
//            self.showJobDetailsAsChild()
//        } else {
//            self.jobDetailsContainerView.isHidden = true
//        }
        
        if listView.isHidden == false {
//            self.skils = skils
//            self.coordinates = coordinates
//            self.locationAddress = address
            self.searchTF.text = ""
            self.listView.isHidden = true
            self.homeModule.clearData()
            self.jobListCollectionView.reloadData()
            let skillIds = self.skils.map { $0.id }
            if coordinates?.latitude != nil {
                self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: coordinates?.longitude ?? 0.0,latitude: coordinates?.latitude ?? 0.0)
            } else {
                if let location = self.locationManagerHalper.currentLocation {
                    self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                }
            }
        }
    }
    
    func showJobDetailsAsChild(for jobIndex: Int = 0) {
        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobDetailsViewController) as? JobDetailsViewController else {
            return
        }
        UserDefaults.standard.set(false, forKey: "SkipOverlayScreen")  // store flag

        vc.isFlowMaping = true
        vc.jobId = homeModule.jobListDetails[jobIndex].id ?? 0
        vc.jobDetails = homeModule.jobListDetails[jobIndex]

        // 👉 Hide tab bar
        NotificationCenter.default.post(name: NSNotification.Name("HideCustomTabbar"), object: true)

        // Add as child
        addChild(vc)
        vc.view.frame = jobDetailsContainerView.bounds
        jobDetailsContainerView.addSubview(vc.view)
        vc.didMove(toParent: self)
    }
    
    func removeChildVC() {
        // 👉 Show tab bar again
        NotificationCenter.default.post(name: NSNotification.Name("HideCustomTabbar"), object: false)
        
        if let child = children.first(where: { $0 is JobDetailsViewController }) {
            child.willMove(toParent: nil)
            child.view.removeFromSuperview()
            child.removeFromParent()
        }
        self.jobDetailsContainerView.isHidden = true

    }
    
//    func showOtherJobDetailsAsChild(for jobIndex: Int = 0) {
//        removeOtherChildVC()
//
//        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobDetailsViewController) as? JobDetailsViewController else { return }
//
//        vc.isFlowMaping = true
//        let job = homeModule.jobListDetails[jobIndex]
//        vc.jobId = job.id ?? 0
//        vc.jobDetails = job
//
//        addChild(vc)
//        vc.view.frame = jobDetailsContainerView.bounds
//        jobDetailsContainerView.addSubview(vc.view)
//        vc.didMove(toParent: self)
//
//        // Directly set up UI without waiting for API
//        vc.setupUI()
//    }
    
    func showOtherJobDetailsAsChild(for jobIndex: Int, direction: UISwipeGestureRecognizer.Direction) {
        guard let newVC = self.loadViewController(Storyboard: .jobList, ViewController: .JobDetailsViewController) as? JobDetailsViewController else { return }
        
        let job = homeModule.jobListDetails[jobIndex]
        newVC.isFlowMaping = true
        newVC.jobId = job.id ?? 0
        newVC.jobDetails = job
        
        addChild(newVC)
        newVC.view.frame = jobDetailsContainerView.bounds.offsetBy(
            dx: direction == .left ? jobDetailsContainerView.bounds.width : -jobDetailsContainerView.bounds.width,
            dy: 0
        )
        jobDetailsContainerView.addSubview(newVC.view)
        
        // Animate transition
        if let oldVC = children.first(where: { $0 is JobDetailsViewController }) {
            UIView.animate(withDuration: 0.3, animations: {
                newVC.view.frame = self.jobDetailsContainerView.bounds
                oldVC.view.frame = self.jobDetailsContainerView.bounds.offsetBy(
                    dx: direction == .left ? -self.jobDetailsContainerView.bounds.width : self.jobDetailsContainerView.bounds.width,
                    dy: 0
                )
            }, completion: { _ in
                oldVC.willMove(toParent: nil)
                oldVC.view.removeFromSuperview()
                oldVC.removeFromParent()
                newVC.didMove(toParent: self)
                newVC.setupUI()
            })
        } else {
            // First load
            newVC.view.frame = jobDetailsContainerView.bounds
            jobDetailsContainerView.addSubview(newVC.view)
            newVC.didMove(toParent: self)
            newVC.setupUI()
        }
    }
    
    func removeOtherChildVC() {
        // 👉 Show tab bar again
//        NotificationCenter.default.post(name: NSNotification.Name("HideCustomTabbar"), object: false)
        
        if let child = children.first(where: { $0 is JobDetailsViewController }) {
            child.willMove(toParent: nil)
            child.view.removeFromSuperview()
            child.removeFromParent()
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
        markers.append(marker)  // keep reference
    }
    
    func removeAllPins() {
        for marker in markers {
            marker.map = nil  // removes marker from map
        }
        markers.removeAll()
    }

    func removeLastPin() {
        if let marker = markers.popLast() {
            marker.map = nil
        }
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
    
    @objc func litsingViewTextFieldDidChange(textField: UITextField){
        WorkItem?.cancel()
        let NowWorkItem = DispatchWorkItem{
            self.homeModule.clearData()
            self.jobListTableView.reloadData()
            let skillIds = self.skils.map { $0.id }
            if self.coordinates?.latitude != nil {
                self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: self.coordinates?.longitude ?? 0.0,latitude: self.coordinates?.latitude ?? 0.0)
            } else {
                if let location = self.locationManagerHalper.currentLocation {
                    self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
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
                self.removeAllPins()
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
    
    func getJobListingView(search:String,skillId:[Int?],logitude: Double,latitude: Double){
        var param = [String:Any]()
        let skillIds = skillId.compactMap { $0 }.map { String($0) }.joined(separator: ",")
        showLoder()
        if search.isEmpty {
            param =  ["latitude":latitude,"logitude":logitude,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit,"skill_id":skillIds] as [String : Any]
        } else {
            param = ["latitude":latitude,"logitude":logitude,"page":self.homeModule.pageId,"page_size":self.homeModule.pageLimit,"address":search,"skill_id":skillIds] as [String : Any]
        }
        homeModule.jobListingForMap(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if self.homeModule.jobListDetails.count != 0 {
                    self.errorLabel.isHidden = true
                    self.jobListTableView.isHidden = false
                    self.jobListTableView.reloadData()
                } else {
                    self.errorLabel.isHidden = false
                    self.jobListTableView.isHidden = true
                    self.jobListTableView.reloadData()
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func filterJobsBasedOnLocation(location: Coordinates?,address : String) {
        self.coordinates = location
        self.locationAddress = address
        if listView.isHidden == true {
            self.searchTF.text = ""
            self.listView.isHidden = true
            self.homeModule.clearData()
            self.jobListCollectionView.reloadData()
            let skillIds = self.skils.map { $0.id }
            if coordinates?.latitude != nil {
                self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: coordinates?.longitude ?? 0.0,latitude: coordinates?.latitude ?? 0.0)
            } else {
                if let location = self.locationManagerHalper.currentLocation {
                    self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                }
            }
        } else  {
            self.listingViewSearchTF.text = ""
            self.listView.isHidden = false
            self.homeModule.clearData()
            self.jobListTableView.reloadData()
            let skillIds = self.skils.map { $0.id }
            if coordinates?.latitude != nil {
                self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: coordinates?.longitude ?? 0.0,latitude: coordinates?.latitude ?? 0.0)
            } else {
                if let location = self.locationManagerHalper.currentLocation {
                    self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                }
            }
        }
    }
    
    @IBAction func mapLocationButtonAction(_ sender: Any) {
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = self
        present(autocompleteController, animated: true) { [weak self] in
            guard let self = self,
                  let address = self.locationAddress,
                  !address.isEmpty else { return }

            // Retry setting text until the field is ready
            self.trySetSearchText(on: autocompleteController, text: address, attempts: 8)
        }
    }
    
    @IBAction func listLocationButtonAction(_ sender: Any) {
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = self
        present(autocompleteController, animated: true) { [weak self] in
            guard let self = self,
                  let address = self.locationAddress,
                  !address.isEmpty else { return }

            // Retry setting text until the field is ready
            self.trySetSearchText(on: autocompleteController, text: address, attempts: 8)
        }
    }
    
    private func trySetSearchText(on controller: GMSAutocompleteViewController, text: String, attempts: Int) {
            guard attempts > 0 else { return }

            if let tf = findSearchTextField(in: controller.view) {
                tf.text = text
                tf.becomeFirstResponder()

                // Move cursor to end
                if let end = tf.endOfDocument as UITextPosition? {
                    tf.selectedTextRange = tf.textRange(from: end, to: end)
                }
            } else {
                // Retry after a short delay
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.07) { [weak self] in
                    self?.trySetSearchText(on: controller, text: text, attempts: attempts - 1)
                }
            }
        }

        private func findSearchTextField(in view: UIView) -> UITextField? {
            if let tf = view as? UITextField {
                return tf
            }
            for subview in view.subviews {
                if let found = findSearchTextField(in: subview) {
                    return found
                }
            }
            return nil
        }

    
    @IBAction func filterButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .FilterViewController) as? FilterViewController else {
            return
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        if listView.isHidden == true {
            isMapSelected = true
        } else {
            isMapSelected = false
        }
        if coordinates?.latitude != nil && coordinates?.longitude != nil {
            vc.coordinates = coordinates ?? Coordinates()
            vc.locationAddress = locationAddress ?? ""
        }
        filterTypeHandlerAndPresent = { isMap, skils, coordinates, address, isClearFilter in
            
            if isClearFilter || address == "" {
                self.mapLocationButton.setBackgroundImage(UIImage.init(named:"unSelectedLocationIcon"), for: .normal)
                self.listLocationButton.setBackgroundImage(UIImage.init(named:"unSelectedLocationIcon"), for: .normal)
            } else {
                self.mapLocationButton.setBackgroundImage(UIImage.init(named:"SelectedLocationIcon"), for: .normal)
                self.listLocationButton.setBackgroundImage(UIImage.init(named:"SelectedLocationIcon"), for: .normal)
            }
            self.skils = skils
            self.coordinates = coordinates
            self.locationAddress = address
            if isMap {
                self.searchTF.text = ""
                self.listView.isHidden = true
                self.homeModule.clearData()
                self.jobListCollectionView.reloadData()
                let skillIds = self.skils.map { $0.id }
                if coordinates?.latitude != nil {
                    
                    let cameraUpdate = GMSCameraUpdate.setCamera(
                        GMSCameraPosition.camera(
                            withLatitude: coordinates?.latitude ?? 0.0,
                            longitude: coordinates?.longitude ?? 0.0,
                            zoom: 10.5
                        )
                    )
                    self.mapView.animate(with: cameraUpdate)
                    self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: coordinates?.longitude ?? 0.0,latitude: coordinates?.latitude ?? 0.0)
                    
                } else {
                    if let location = self.locationManagerHalper.currentLocation {
                        
                        let cameraUpdate = GMSCameraUpdate.setCamera(
                            GMSCameraPosition.camera(
                                withLatitude: location.coordinate.latitude,
                                longitude: location.coordinate.longitude,
                                zoom: 10.5
                            )
                        )
                        self.mapView.animate(with: cameraUpdate)
                        self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                    }
                }
                
            } else  {
                self.listingViewSearchTF.text = ""
                self.listView.isHidden = false
                self.homeModule.clearData()
                self.jobListTableView.reloadData()
                let skillIds = self.skils.map { $0.id }
                if coordinates?.latitude != nil {
                    
                    let cameraUpdate = GMSCameraUpdate.setCamera(
                        GMSCameraPosition.camera(
                            withLatitude: coordinates?.latitude ?? 0.0,
                            longitude: coordinates?.longitude ?? 0.0,
                            zoom: 10.5
                        )
                    )
                    self.mapView.animate(with: cameraUpdate)
                    self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: coordinates?.longitude ?? 0.0,latitude: coordinates?.latitude ?? 0.0)
                } else {
                    if let location = self.locationManagerHalper.currentLocation {
                        
                        let cameraUpdate = GMSCameraUpdate.setCamera(
                            GMSCameraPosition.camera(
                                withLatitude: location.coordinate.latitude,
                                longitude: location.coordinate.longitude,
                                zoom: 10.5
                            )
                        )
                        self.mapView.animate(with: cameraUpdate)
                        self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                    }
                }
            }

        }
        present(vc, animated: false, completion: nil)
    }
    
    //    @IBAction func backButtonAction(_ sender: Any) {
    //        dismissViewController(animated: false)
    //    }
        @IBAction func backButtonAction(_ sender: Any) {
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
    @IBAction func messageButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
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
//        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingDetailsViewController) as? JobListingDetailsViewController else {
//            return
//        }
//        let navController = UINavigationController(rootViewController: vc)
//        navController.modalPresentationStyle = .fullScreen  // Optional
//        vc.isFlowMaping = true
//        vc.jobId = homeModule.jobListDetails[indexPath.row].id ?? 0
//        vc.jobDetails = homeModule.jobListDetails[indexPath.row]
//        present(navController, animated: true, completion: nil)
        
        self.jobDetailsContainerView.isHidden = false
        self.showJobDetailsAsChild(for: indexPath.row)
    }
}

extension MapListingViewController: UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return homeModule.jobListDetails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = jobListTableView.dequeue(cellId: .workListingTableViewCell, indexPath: indexPath) as! WorkListingTableViewCell
        cell.configure(with: homeModule.jobListDetails[indexPath.row])
        
        if !homeModule.thisAPILastPage {
            if (indexPath.row + 1) == homeModule.jobListDetails.count {
                homeModule.pageId += 1
                let skillIds = self.skils.map { $0.id }
                if self.coordinates?.latitude != nil {
                    self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: self.coordinates?.longitude ?? 0.0,latitude: self.coordinates?.latitude ?? 0.0)
                } else {
                    if let location = self.locationManagerHalper.currentLocation {
                        self.getJobListingView(search: self.listingViewSearchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                    }
                }
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 105
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
//        guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingDetailsViewController) as? JobListingDetailsViewController else {
//            return
//        }
//        let navController = UINavigationController(rootViewController: vc)
//        navController.modalPresentationStyle = .fullScreen  // Optional
//        vc.isFlowMaping = true
//        vc.jobId = homeModule.jobListDetails[indexPath.row].id ?? 0
//        vc.jobDetails = homeModule.jobListDetails[indexPath.row]
//        present(navController, animated: true, completion: nil)
        
        self.jobDetailsContainerView.isHidden = false
        self.showJobDetailsAsChild(for: indexPath.row)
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

extension MapListingViewController: GMSAutocompleteViewControllerDelegate {
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        let updatedCoordinates = Coordinates(
            latitude: place.coordinate.latitude,
            longitude: place.coordinate.longitude
        )
        // Retrieve the formatted address
        if let address = place.formattedAddress {
            locationAddress = address
        }
        if updatedCoordinates.latitude != nil {
            let cameraUpdate = GMSCameraUpdate.setCamera(
                GMSCameraPosition.camera(
                    withLatitude: updatedCoordinates.latitude ?? 0.0,
                    longitude: updatedCoordinates.longitude ?? 0.0,
                    zoom: 10.5
                )
            )
            self.mapView.animate(with: cameraUpdate)
        }
        self.mapLocationButton.setBackgroundImage(UIImage.init(named:"SelectedLocationIcon"), for: .normal)
        self.listLocationButton.setBackgroundImage(UIImage.init(named:"SelectedLocationIcon"), for: .normal)
        self.filterJobsBasedOnLocation(location: updatedCoordinates, address: locationAddress ?? "")
        self.dismiss(animated: true, completion: nil)
        
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: any Error) {
        dismiss(animated: true, completion: nil)
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        if let location = self.locationManagerHalper.currentLocation {
            let cameraUpdate = GMSCameraUpdate.setCamera(
                GMSCameraPosition.camera(
                    withLatitude: location.coordinate.latitude,
                    longitude: location.coordinate.longitude,
                    zoom: 10.5
                )
            )
            self.mapView.animate(with: cameraUpdate)
        }
        self.mapLocationButton.setBackgroundImage(UIImage.init(named:"unSelectedLocationIcon"), for: .normal)
        self.listLocationButton.setBackgroundImage(UIImage.init(named:"unSelectedLocationIcon"), for: .normal)
        self.filterJobsBasedOnLocation(location: nil, address: "")
        self.dismiss(animated: true, completion: nil)
    }
}

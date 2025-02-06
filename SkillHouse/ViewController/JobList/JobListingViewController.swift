//
//  JobListingViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 07/10/24.
//

import UIKit
import CoreLocation

class JobListingViewController: UIViewController {
    
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var searchHoldView: UIView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var jobListTableView: UITableView!
    
    var homeModule = JobViewModule()
    var WorkItem : DispatchWorkItem?
    var skils = [FatchSettingSubInfo]()
    var locationManagerHalper = LocationManager()
    var coordinates : Coordinates?
    var locationAddress : String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        setupUI()
    }
    
    func setupUI () {
        self.searchHoldView.layer.cornerRadius = self.searchHoldView.frame.height / 2
        self.searchHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        self.searchHoldView.layer.borderWidth = 1
        self.searchTF.placeholder = "SEARCH_PLACEHOLDER".localized
        DispatchQueue.main.async {
            self.searchTF.font = UIFont().Bold(for: FontSize.size_16)
        }
        
        self.jobListTableView.delegate = self
        self.jobListTableView.dataSource = self
        self.jobListTableView.register(cellId: .workListingTableViewCell)
        self.jobListTableView.showsVerticalScrollIndicator = false
        self.jobListTableView.showsHorizontalScrollIndicator = false
        let skillIds = self.skils.map { $0.id }
        searchTF.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        
        locationManagerHalper.delegate = self
        locationManagerHalper.requestLocationPermission()
        locationManagerHalper.startUpdatingLocation()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            if self.coordinates?.latitude != nil {
                self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: self.coordinates?.longitude ?? 0.0,latitude: self.coordinates?.latitude ?? 0.0)
            } else {
                if let location = self.locationManagerHalper.currentLocation {
                    self.getJobListing(search: self.searchTF.text ?? "", skillId: skillIds,logitude: location.coordinate.longitude,latitude: location.coordinate.latitude)
                }
            }
        }
        
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_HOMEFEED_EMPTY_MESSAGE".localized
    }
    
    @objc func textFieldDidChange(textField: UITextField){
        WorkItem?.cancel()
        let NowWorkItem = DispatchWorkItem{
            self.homeModule.clearData()
            self.jobListTableView.reloadData()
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

extension JobListingViewController: UITableViewDelegate , UITableViewDataSource {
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
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 105
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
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

extension JobListingViewController: LocationManagerDelegate {
    func locationUpdated(_ location: CLLocation) {
        
    }
}

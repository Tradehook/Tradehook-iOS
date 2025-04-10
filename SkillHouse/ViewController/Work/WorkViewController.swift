//
//  WorkViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit
import CoreLocation

class WorkViewController: UIViewController {

    @IBOutlet weak var notificationCounterLabel: UILabel!
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var complatedLabel: UILabel!
    @IBOutlet weak var newLabel: UILabel!
    @IBOutlet weak var upcomingLabel: UILabel!
    @IBOutlet weak var onGoingLabel: UILabel!
    @IBOutlet weak var completedHoldView: UIView!
    @IBOutlet weak var newHoldView: UIView!
    @IBOutlet weak var upcomingHoldView: UIView!
    @IBOutlet weak var onGoingHoldView: UIView!
    @IBOutlet weak var workListingTableView: UITableView!
    
    var homeModule = JobViewModule()
    var worktype: workType = .new
    let refreshControl = UIRefreshControl()
    var locationManagerHalper = LocationManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "RefreshWorkScreenData"), object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(RefreshWorkScreenData(notification:)),
                                               name: NSNotification.Name(rawValue: "RefreshWorkScreenData"),
                                               object: nil)
    }
    
    func setupUI () {
        self.notificationCounterLabel.font = UIFont().Bold(for: .size_12)
        self.notificationCounterLabel.layer.cornerRadius = self.notificationCounterLabel.frame.height / 2
        self.notificationCounterLabel.layer.masksToBounds = true
        self.notificationCounterLabel.layer.borderColor = UIColor.white.cgColor
        self.notificationCounterLabel.layer.borderWidth = 1
        
        self.workListingTableView.delegate = self
        self.workListingTableView.dataSource = self
        self.workListingTableView.register(cellId: .workListingTableViewCell)
        
        self.onGoingHoldView.layer.cornerRadius = self.onGoingHoldView.frame.height / 2
        self.upcomingHoldView.layer.cornerRadius = self.upcomingHoldView.frame.height / 2
        self.newHoldView.layer.cornerRadius = self.newHoldView.frame.height / 2
        self.completedHoldView.layer.cornerRadius = self.completedHoldView.frame.height / 2
        
        self.onGoingLabel.text = "ONGOING".localized
        self.upcomingLabel.text = "UPCOMING".localized
        self.newLabel.text = "NEW".localized
        self.complatedLabel.text = "COMPLATED".localized
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_NEW_ERROR_MESSAGE".localized
        
        workListingTableView.showsVerticalScrollIndicator = false
        workListingTableView.showsHorizontalScrollIndicator = false
        
        setupRefreshControl()
        locationManagerHalper.delegate = self
        locationManagerHalper.requestLocationPermission()
        locationManagerHalper.startUpdatingLocation()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.getJobListing(status: workType.new.rawValue,pageId: self.homeModule.onGoingJobPageId,loaderShow: false)
        }
        
        setupTopTabbarUI(tabView: self.newHoldView,tabLabel: newLabel)
    }
    
    @objc func RefreshWorkScreenData(notification: NSNotification) {
        self.worktype = .new
        self.errorLabel.isHidden = true
        self.workListingTableView.isHidden = true
        if homeModule.newJobListDetails.count == 0 {
            getJobListing(status: workType.new.rawValue,pageId: homeModule.newJobPageId)
        } else {
            homeModule.newClearData()
            getJobListing(status: workType.new.rawValue,pageId: homeModule.newJobPageId,loaderShow: false)
        }
        setupTopTabbarUI(tabView: self.newHoldView,tabLabel: newLabel)
    }
    
    func setupNavNotificationCount() {
        self.notificationCounterLabel.text = String(notificationCounter)
        self.notificationCounterLabel.isHidden = notificationCounter > 0 ? false : true
    }
    
    func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        workListingTableView.refreshControl = refreshControl
    }
    
    @objc private func refreshData(_ sender: Any) {
        if self.worktype == .ongoing {
            homeModule.onGoingClearData()
            getJobListing(status: workType.ongoing.rawValue,pageId: homeModule.onGoingJobPageId,loaderShow: false)
        } else if self.worktype == .completed {
            homeModule.complatedClearData()
            getJobListing(status: workType.completed.rawValue,pageId: homeModule.complatedJobPageId,loaderShow: false)
        }  else if self.worktype == .new {
            homeModule.newClearData()
            getJobListing(status: workType.new.rawValue,pageId: homeModule.newJobPageId,loaderShow: false)
        } else if self.worktype == .upcomimg {
            homeModule.upcomingClearData()
            getJobListing(status: workType.upcomimg.rawValue,pageId: homeModule.upComingJobPageId,loaderShow: false)
        }
    }
    
    func setupTopTabbarUI (tabView: UIView,tabLabel: UILabel) {
        UIView.animate(withDuration: 1.0) {
            self.onGoingHoldView.backgroundColor = .white
            self.upcomingHoldView.backgroundColor = .white
            self.newHoldView.backgroundColor = .white
            self.completedHoldView.backgroundColor = .white
            tabView.backgroundColor = .appBlue
            
            self.onGoingLabel.textColor = .black
            self.upcomingLabel.textColor = .black
            self.newLabel.textColor = .black
            self.complatedLabel.textColor = .black
            
            tabLabel.textColor = .white
        }
    }
    
    func mapFilterSetup (isMap: Bool) {
        if isMap {
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .MapListingViewController) as? MapListingViewController else {
                return
            }
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.present(vc, animated: false, completion: nil)
        } else {
            guard let vc = self.loadViewController(Storyboard: .jobList, ViewController: .JobListingViewController) as? JobListingViewController else {
                return
            }
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.present(vc, animated: false, completion: nil)
        }
    }
    
    // Home Feed Get API
    func getJobListing(status:String,pageId:Int,loaderShow:Bool = true){
        if let location = locationManagerHalper.currentLocation {
            if loaderShow {
                showLoder()
            }
            let param = ["latitude":location.coordinate.latitude,"logitude":location.coordinate.longitude,"page":pageId,"page_size":self.homeModule.pageLimit,"status":status] as [String : Any]
            
            homeModule.jobListing(params: param,statusType: worktype) { data, status, mes in
                if loaderShow {
                    hideLoader()
                }
                self.refreshControl.endRefreshing()
                if data?.status ?? false {
                    if self.worktype == .completed {
                        if self.homeModule.complatedJobListDetails.count != 0 {
                            self.workListingTableView.reloadData()
                            self.errorLabel.isHidden = true
                            self.workListingTableView.isHidden = false
                        } else {
                            self.workListingTableView.isHidden = true
                            self.errorLabel.isHidden = false
                            self.errorLabel.text = "COMEN_COMPLATED_ERROR_MESSAGE".localized
                        }
                    } else if self.worktype == .new {
                        if self.homeModule.newJobListDetails.count != 0 {
                            self.workListingTableView.reloadData()
                            self.errorLabel.isHidden = true
                            self.workListingTableView.isHidden = false
                        } else {
                            self.workListingTableView.isHidden = true
                            self.errorLabel.isHidden = false
                            self.errorLabel.text = "COMEN_NEW_ERROR_MESSAGE".localized
                        }
                    } else if self.worktype == .ongoing {
                        if self.homeModule.onGoingJobListDetails.count != 0 {
                            self.workListingTableView.reloadData()
                            self.errorLabel.isHidden = true
                            self.workListingTableView.isHidden = false
                        } else {
                            self.workListingTableView.isHidden = true
                            self.errorLabel.isHidden = false
                            self.errorLabel.text = "COMEN_ONGOING_ERROR_MESSAGE".localized
                        }
                    } else if self.worktype == .upcomimg{
                        if self.homeModule.upComingJobListDetails.count != 0 {
                            self.workListingTableView.reloadData()
                            self.errorLabel.isHidden = true
                            self.workListingTableView.isHidden = false
                        } else {
                            self.workListingTableView.isHidden = true
                            self.errorLabel.isHidden = false
                            self.errorLabel.text = "COMEN_UPCOMING_ERROR_MESSAGE".localized
                        }
                    }
                }else {
                    hideLoader()
                    self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
                }
            }
        } else {
            self.refreshControl.endRefreshing()
        }
    }

    @IBAction func sideMenuButtonAction(_ sender: Any) {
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
    
    @IBAction func onGoingButtonAction(_ sender: Any) {
        self.worktype = .ongoing
        self.errorLabel.isHidden = true
        self.workListingTableView.isHidden = true
        if homeModule.onGoingJobListDetails.count == 0 {
            getJobListing(status: workType.ongoing.rawValue,pageId: homeModule.onGoingJobPageId)
        } else {
            homeModule.onGoingClearData()
            getJobListing(status: workType.ongoing.rawValue,pageId: homeModule.onGoingJobPageId,loaderShow: false)
//            self.workListingTableView.reloadData()
//            self.workListingTableView.isHidden = false
        }
        setupTopTabbarUI(tabView: self.onGoingHoldView,tabLabel: onGoingLabel)
    }
    
    @IBAction func upcomingButtonAction(_ sender: Any) {
        self.worktype = .upcomimg
        self.errorLabel.isHidden = true
        self.workListingTableView.isHidden = true
        if homeModule.upComingJobListDetails.count == 0 {
            getJobListing(status: workType.upcomimg.rawValue,pageId: homeModule.upComingJobPageId)
        } else {
            homeModule.upcomingClearData()
            getJobListing(status: workType.upcomimg.rawValue,pageId: homeModule.upComingJobPageId,loaderShow: false)
//            self.workListingTableView.reloadData()
//            self.workListingTableView.isHidden = false
        }
        setupTopTabbarUI(tabView: self.upcomingHoldView,tabLabel: upcomingLabel)
    }
    
    @IBAction func newButtonAction(_ sender: Any) {
        self.worktype = .new
        self.errorLabel.isHidden = true
        self.workListingTableView.isHidden = true
        if homeModule.newJobListDetails.count == 0 {
            getJobListing(status: workType.new.rawValue,pageId: homeModule.newJobPageId)
        } else {
            homeModule.newClearData()
            getJobListing(status: workType.new.rawValue,pageId: homeModule.newJobPageId,loaderShow: false)
//            self.workListingTableView.reloadData()
//            self.workListingTableView.isHidden = false
        }
        setupTopTabbarUI(tabView: self.newHoldView,tabLabel: newLabel)
    }
    
    @IBAction func complatedButtonAction(_ sender: Any) {
        self.worktype = .completed
        self.errorLabel.isHidden = true
        self.workListingTableView.isHidden = true
        if homeModule.complatedJobListDetails.count == 0 {
            getJobListing(status: workType.completed.rawValue,pageId: homeModule.complatedJobPageId)
        } else {
            homeModule.complatedClearData()
            getJobListing(status: workType.completed.rawValue,pageId: homeModule.complatedJobPageId,loaderShow: false)
//            self.workListingTableView.reloadData()
//            self.workListingTableView.isHidden = false
        }
        setupTopTabbarUI(tabView: self.completedHoldView,tabLabel: complatedLabel)
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
//        messageButtonTappedCloaser?()
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .NotificationViewController) as? NotificationViewController else {
            return
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        mapFilterSetup(isMap: isMapSelected)
    }
}

extension WorkViewController: UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if worktype == .completed {
            return homeModule.complatedJobListDetails.count
        } else if worktype == .new {
            return homeModule.newJobListDetails.count
        } else if worktype == .ongoing {
            return homeModule.onGoingJobListDetails.count
        } else if worktype == .upcomimg{
            return homeModule.upComingJobListDetails.count
        } else {
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = workListingTableView.dequeue(cellId: .workListingTableViewCell, indexPath: indexPath) as! WorkListingTableViewCell
        if worktype == .completed {
            if indexPath.row < homeModule.complatedJobListDetails.count {
                cell.configure(with: homeModule.complatedJobListDetails[indexPath.row])
                if !homeModule.complatedAPILastPage {
                    if (indexPath.row + 1) == homeModule.complatedJobListDetails.count {
                        homeModule.complatedJobPageId += 1
                        getJobListing(status: self.worktype.rawValue, pageId: homeModule.complatedJobPageId)
                    }
                }
            }
        } else if worktype == .new {
            if indexPath.row < homeModule.newJobListDetails.count {
                cell.configure(with: homeModule.newJobListDetails[indexPath.row])
                if !homeModule.newJobAPILastPage {
                    if (indexPath.row + 1) == homeModule.newJobListDetails.count {
                        homeModule.newJobPageId += 1
                        getJobListing(status: self.worktype.rawValue, pageId: homeModule.newJobPageId)
                    }
                }
            }
        } else if worktype == .ongoing {
            if indexPath.row < homeModule.onGoingJobListDetails.count {
                cell.configure(with: homeModule.onGoingJobListDetails[indexPath.row])
                if !homeModule.onGoingJobAPILastPage {
                    if (indexPath.row + 1) == homeModule.onGoingJobListDetails.count {
                        homeModule.onGoingJobPageId += 1
                        getJobListing(status: self.worktype.rawValue, pageId: homeModule.onGoingJobPageId)
                    }
                }
            }
        } else {
            if indexPath.row < homeModule.upComingJobListDetails.count {
                cell.configure(with: homeModule.upComingJobListDetails[indexPath.row])
                if !homeModule.upComingAPILastPage {
                    if (indexPath.row + 1) == homeModule.upComingJobListDetails.count {
                        homeModule.upComingJobPageId += 1
                        getJobListing(status: self.worktype.rawValue, pageId: homeModule.upComingJobPageId)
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
        if worktype == .completed {
            vc.jobId = homeModule.complatedJobListDetails[indexPath.row].id ?? 0
            vc.jobDetails = homeModule.complatedJobListDetails[indexPath.row]
        } else if worktype == .upcomimg {
            vc.jobId = homeModule.upComingJobListDetails[indexPath.row].id ?? 0
            vc.jobDetails = homeModule.upComingJobListDetails[indexPath.row]
        } else if worktype == .ongoing {
            vc.jobId = homeModule.onGoingJobListDetails[indexPath.row].id ?? 0
            vc.jobDetails = homeModule.onGoingJobListDetails[indexPath.row]
        } else if worktype == .new {
            vc.jobId = homeModule.newJobListDetails[indexPath.row].id ?? 0
            vc.jobDetails = homeModule.newJobListDetails[indexPath.row]
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension WorkViewController: LocationManagerDelegate {
    func locationUpdated(_ location: CLLocation) {
        
    }
}

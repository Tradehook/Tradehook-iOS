//
//  WorkViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit

class WorkViewController: UIViewController {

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
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI () {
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
        
        workListingTableView.showsVerticalScrollIndicator = false
        workListingTableView.showsHorizontalScrollIndicator = false
        
        getJobListing()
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
    func getJobListing(){
        showLoder()
        var param = ["latitude":30.9010,"logitude":75.8573,"page":1,"page_size":10]
        homeModule.jobListing(params: param) { data, status, mes in
            hideLoader()
//            if data?.status ?? false {
//
//            }else {
//                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
//            }
            self.workListingTableView.reloadData()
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
        setupTopTabbarUI(tabView: self.onGoingHoldView,tabLabel: onGoingLabel)
    }
    
    @IBAction func upcomingButtonAction(_ sender: Any) {
        setupTopTabbarUI(tabView: self.upcomingHoldView,tabLabel: upcomingLabel)
    }
    
    @IBAction func newButtonAction(_ sender: Any) {
        setupTopTabbarUI(tabView: self.newHoldView,tabLabel: newLabel)
    }
    
    @IBAction func complatedButtonAction(_ sender: Any) {
        setupTopTabbarUI(tabView: self.completedHoldView,tabLabel: complatedLabel)
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
        messageButtonTappedCloaser?()
    }
    
    @IBAction func mapButtonAction(_ sender: Any) {
        mapFilterSetup(isMap: isMapSelected)
    }
}

extension WorkViewController: UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return homeModule.jobLists.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = workListingTableView.dequeue(cellId: .workListingTableViewCell, indexPath: indexPath) as! WorkListingTableViewCell
        if let job = homeModule.jobLists.data?[indexPath.row] {
            cell.configure(with: job)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 105
    }
}

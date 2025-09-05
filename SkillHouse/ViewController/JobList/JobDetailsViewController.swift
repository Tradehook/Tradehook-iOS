//
//  JobDetailsViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 07/10/24.
//

import UIKit
import GoogleMaps
import MapKit
import CoreLocation

class JobDetailsViewController: UIViewController, UIScrollViewDelegate {

    @IBOutlet weak var reportLeadingConts: NSLayoutConstraint!
    @IBOutlet weak var descriptionHeightConts: NSLayoutConstraint!
    @IBOutlet weak var reportButton: UIButton!
    @IBOutlet weak var applyWorkButton: UIButton!
    @IBOutlet weak var applyWorkButtonHeightConts: NSLayoutConstraint!
    @IBOutlet weak var rateusHoldView: RateView!
    @IBOutlet weak var rateusView: UIView!
    @IBOutlet weak var withdrowJobHoldView: WithdrowView!
    @IBOutlet weak var withdrowJobView: UIView!
    @IBOutlet weak var reportHoldView: UIView!
    @IBOutlet weak var reportView: ReportView!
    @IBOutlet weak var messageButton: UIButton!
    @IBOutlet weak var companyLogoImage: UIImageView!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var companyNameLabel: UILabel!
    @IBOutlet weak var fiveStar: UIImageView!
    @IBOutlet weak var fourStar: UIImageView!
    @IBOutlet weak var threeStar: UIImageView!
    @IBOutlet weak var twoStar: UIImageView!
    @IBOutlet weak var oneStar: UIImageView!
    @IBOutlet weak var jobInfoScrollView: UIScrollView!

    @IBOutlet weak var paymentValueLabel: UILabel!
    @IBOutlet weak var paymentLabel: UILabel!
    @IBOutlet weak var paymentHoldView: UIView!
    
    @IBOutlet weak var noEmployessValueLabel: UILabel!
    @IBOutlet weak var noEmployessLabel: UILabel!
    @IBOutlet weak var noEmployessView: UIView!
    
    @IBOutlet weak var endDateHoldView: UIView!
    @IBOutlet weak var endDateDisplayLabel: UILabel!
    @IBOutlet weak var endDateLabel: UILabel!
    
    @IBOutlet weak var startDateHoldView: UIView!
    @IBOutlet weak var startDateDisplayLabel: UILabel!
    @IBOutlet weak var startDateLabel: UILabel!
    
    @IBOutlet weak var jobStatusTypeLabel: UILabel!
    @IBOutlet weak var jobStatusLabel: UILabel!
    @IBOutlet weak var jobStatusHoldView: UIView!
    
    @IBOutlet weak var skillHoldView: UIView!
    @IBOutlet weak var skillTypeLabel: UILabel!
    @IBOutlet weak var skillLabel: UILabel!
    
    @IBOutlet weak var addressValueLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var addressHoldView: UIView!
    
    @IBOutlet weak var jobExtensionView: UIView!
    @IBOutlet weak var jobExtensionInnerView: UIView!
    @IBOutlet weak var jobExtensionLabel: UILabel!
    @IBOutlet weak var acceptButton: UIButton!
    @IBOutlet weak var rejectButton: UIButton!
    
    @IBOutlet weak var mapHoldView: GMSMapView!
    @IBOutlet weak var mapHoldViewHeight : NSLayoutConstraint!

    @IBOutlet weak var jobDescripationHoldView: UIView!
    @IBOutlet weak var jobDescriptionLabel: UILabel!
    @IBOutlet weak var jobDescripationValueLabel: UILabel!
    @IBOutlet weak var overLayBackView: UIView!
    @IBOutlet weak var overLayImageView: UIImageView!
    @IBOutlet weak var skipNowButton: UIButton!
    @IBOutlet weak var donotShowAgainButton: UIButton!

    var jobDetails = JobListDetails()
    var jobViewModule = JobViewModule()
    var jobViewInfo = PostViewModule()
    var isFlowMaping = false
    var locationManagerHalper = LocationManager()
    var jobId = 0
    var sourceViewScreen : String = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        mapHoldViewHeight.constant = UIDevice.current.userInterfaceIdiom == .pad ? 400 : 200
//        if jobId == 0 {
            setupUI()
//        } else {
//            jobInfoScrollView.isHidden = true
//            applyWorkButton.isHidden = true
//            jobDetailsAPIs(jobId: jobId)
//        }
        
        jobInfoScrollView.delegate = self
        
        let swipeUp = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
//        swipeUp.direction = .up
        swipeUp.direction = .left
        swipeUp.delegate = self
        jobInfoScrollView.addGestureRecognizer(swipeUp)

        let swipeDown = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
//        swipeDown.direction = .down
        swipeDown.direction = .right
        swipeDown.delegate = self
        jobInfoScrollView.addGestureRecognizer(swipeDown)
        
        // Enable user interaction on UIImageView (disabled by default)
        overLayImageView.isUserInteractionEnabled = true
        
        // Add Tap Gesture
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        overLayImageView.addGestureRecognizer(tapGesture)
        
        // Check if overlay was already shown before
        let alreadyShown = UserDefaults.standard.bool(forKey: "Don'tShownOverlayScreen")
        if alreadyShown {
            overLayBackView.isHidden = true   // hide permanently
        } else {
            let alreadyShown = UserDefaults.standard.bool(forKey: "SkipOverlayScreen")
            if alreadyShown {
                overLayBackView.isHidden = true   // hide permanently
            } else {
                overLayBackView.isHidden = false  // show only once
            }
        }
        
        skipNowButton.layer.cornerRadius = 8.0
        skipNowButton.layer.masksToBounds = true
        skipNowButton.layer.borderColor = UIColor.white.cgColor
        skipNowButton.layer.borderWidth = 2.0
        
        donotShowAgainButton.layer.cornerRadius = 8.0
        donotShowAgainButton.layer.masksToBounds = true
        donotShowAgainButton.layer.borderColor = UIColor.white.cgColor
        donotShowAgainButton.layer.borderWidth = 2.0
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
//        self.tabBarController?.tabBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
//        self.tabBarController?.tabBar.isHidden = false
    }
    
    @objc func imageTapped() {
        overLayBackView.isHidden = true  // hides the image when tapped
        UserDefaults.standard.set(true, forKey: "SkipOverlayScreen")  // store flag
    }
    
    func setupUI() {
        self.applyFont()
        
        applyWorkButton.setTitle("APPLY_WORK".localized, for: .normal)
        applyWorkButton.layer.cornerRadius = applyWorkButton.frame.height / 2
        
        
        var description = ""
        description.append(jobDetails.agency?.agency_name ?? "")
//        description.append(" need ")
        description.append(" is looking for ")
        description.append("\(jobDetails.number_of_employees ?? 0) ")
        description.append(jobDetails.skill_category ?? "")
//        description.append(" skill workers ")
        description.append(" with ")
        description.append(jobDetails.experiance_range ?? "")
        description.append(" experience.")
        companyNameLabel.text = description
        
        locationLabel.text = jobDetails.agency?.address ?? ""
        
        skillHoldView.layer.cornerRadius = 20
        jobStatusHoldView.layer.cornerRadius = 20
        noEmployessView.layer.cornerRadius = 20
        paymentHoldView.layer.cornerRadius = 20
        startDateHoldView.layer.cornerRadius = 20
        endDateHoldView.layer.cornerRadius = 20
        addressHoldView.layer.cornerRadius = 20
        jobDescripationHoldView.layer.cornerRadius = 20
        mapHoldView.layer.cornerRadius = 20
        companyLogoImage.layer.cornerRadius = companyLogoImage.frame.height / 2
        companyLogoImage.borderColor = UIColor.borderColor
        companyLogoImage.borderWidth = 1
        
        jobExtensionInnerView.layer.cornerRadius = 16
        acceptButton.layer.cornerRadius = 16
        acceptButton.layer.masksToBounds = true
        acceptButton.layer.borderColor = UIColor.green.cgColor
        acceptButton.titleLabel?.textColor = UIColor.green
        acceptButton.layer.borderWidth = 0.5
        rejectButton.layer.cornerRadius = 16
        rejectButton.layer.masksToBounds = true
        rejectButton.layer.borderColor = UIColor.red.cgColor
        rejectButton.titleLabel?.textColor = UIColor.red
        rejectButton.layer.borderWidth = 0.5
        skillLabel.text = "SKILL".localized
        
        skillTypeLabel.text = jobDetails.skill_category ?? ""
        
        jobStatusLabel.text = "JOB_STATUS".localized
        
        jobStatusTypeLabel.text = jobDetails.status
        
        noEmployessLabel.text = "NO_OF_EMPLOYESS".localized
        
        noEmployessValueLabel.text = "\(jobDetails.number_of_employees ?? 0)"
        
        paymentLabel.text = "PAYMENT".localized
        
        paymentValueLabel.text = "$" + (jobDetails.minimum_price ?? "") + " - " + "$" + (jobDetails.maximum_price ?? "")
        
        startDateLabel.text = "START_DATE".localized
        
        startDateDisplayLabel.text = jobDetails.start_date?.getFormattedDate(date_string: jobDetails.start_date ?? "", resultDateFormat: "dd MMM yyyy") ?? ""
        
        endDateLabel.text = "END_DATE".localized
        
        endDateDisplayLabel.text = jobDetails.end_date?.getFormattedDate(date_string: jobDetails.end_date ?? "", resultDateFormat: "dd MMM yyyy") ?? ""
        
        addressLabel.text = "COMPANY_ADDRESS".localized
        
        addressValueLabel.text = jobDetails.location ?? ""
        
        jobDescriptionLabel.text = "JOB_DESCRIPTION".localized
        
        if jobDetails.note?.isEmpty == false {
            jobDescripationValueLabel.text = jobDetails.note ?? ""
            DispatchQueue.main.async {
                self.descriptionHeightConts.constant = self.calculateLabelHeight(text: self.jobDescripationValueLabel.text ?? "", font: self.jobDescripationValueLabel.font ?? UIFont(), width: self.jobDescripationValueLabel.frame.size.width)
                self.view.layoutIfNeeded()
            }
        } else {
            jobDescripationValueLabel.text = jobDetails.title ?? ""
            DispatchQueue.main.async {
                self.descriptionHeightConts.constant = self.calculateLabelHeight(text: self.jobDescripationValueLabel.text ?? "", font: self.jobDescripationValueLabel.font ?? UIFont(), width: self.jobDescripationValueLabel.frame.size.width)
                self.view.layoutIfNeeded()
            }
            
        }
        
        
        if jobDetails.image?.isEmpty == false {
            let placeholder = UIImage(named: "ic_profile")
            self.companyLogoImage.sd_setImage(with: URL(string: jobDetails.image ?? ""), placeholderImage: placeholder, options: [], completed: nil)
        } else {
            if let image = jobDetails.agency?.logo {
                let placeholder = UIImage(named: "ic_profile")
                self.companyLogoImage.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
            }
        }
        
        self.setRating(rating: jobDetails.agency?.over_all_rating ?? "")
        locationManagerHalper.delegate = self
        locationManagerHalper.requestLocationPermission()
        locationManagerHalper.startUpdatingLocation()
        self.mapHoldView.isHidden = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.setupMap()
            self.coverGoogleLogo()
            self.mapHoldView.isHidden = false
            self.addPinToMap(latitude: Double(self.jobDetails.latitude ?? "") ?? 0.0, longitude: Double(self.jobDetails.longitude ?? "") ?? 0.0,title: self.jobDetails.agency?.agency_name ?? "")
        }
        
        if jobDetails.skill_category == UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.skill_id?.name {
            applyWorkButton.isHidden = false
        } else {
            applyWorkButton.isHidden = true
            messageButton.isHidden = true
        }
        reportLeadingConts.constant = 68
        if jobDetails.status == "Open" {
            reportButton.isHidden = true
            if jobDetails.is_applied == 1 {
                messageButton.isHidden = false
                applyWorkButton.isHidden = true
                applyWorkButton.setTitle("UPDATE_BID_PRICE".localized, for: .normal)
            } else {
                applyWorkButton.setTitle("APPLY_WORK".localized, for: .normal)
                messageButton.isHidden = true
            }
        } else if jobDetails.status == "Ongoing" {
            if isCurrentDateTimeGreaterThan4PM(receivedDateString: jobDetails.end_date ?? "") {
                applyWorkButton.setTitle("COMEN_MARK_COMPLETED".localized, for: .normal)
                if jobDetails.is_marked_complete == 1 {
                    applyWorkButton.isHidden = true
                } else {
                    applyWorkButton.isHidden = false
                }
                if jobDetails.is_job_extended == 1 {
                    self.jobExtensionView.isHidden = false
//                    jobExtensionLabel.text = "COMEN_EXTEND".localized

                    let enddateString = jobDetails.entended_date?.getFormattedDate(date_string: jobDetails.entended_date ?? "", resultDateFormat: "dd MMM yyyy") ?? ""
                    let messageString = "\(jobDetails.agency?.agency_name ?? "") has extended the work at \(jobDetails.location ?? "") to \(enddateString)."
                    jobExtensionLabel.text = messageString
                } else {
                    self.jobExtensionView.isHidden = true
                }
            } else {
                applyWorkButton.setTitle("COMEN_WITHDROW".localized, for: .normal)
                if jobDetails.is_job_extended == 1 {
                    self.jobExtensionView.isHidden = false
//                    jobExtensionLabel.text = "COMEN_EXTEND".localized

                    let enddateString = jobDetails.entended_date?.getFormattedDate(date_string: jobDetails.entended_date ?? "", resultDateFormat: "dd MMM yyyy") ?? ""
                    let messageString = "\(jobDetails.agency?.agency_name ?? "") has extended the work at \(jobDetails.location ?? "") to \(enddateString)."
                    jobExtensionLabel.text = messageString
                } else {
                    self.jobExtensionView.isHidden = true
                }
            }
            messageButton.isHidden = false
            reportButton.isHidden = false
        } else if jobDetails.status == "Upcoming" {
            applyWorkButton.setTitle("COMEN_WITHDROW".localized, for: .normal)
            messageButton.isHidden = false
            reportButton.isHidden = true
            if jobDetails.is_job_extended == 1 {
                self.jobExtensionView.isHidden = false
//                    jobExtensionLabel.text = "COMEN_EXTEND".localized

                let enddateString = jobDetails.entended_date?.getFormattedDate(date_string: jobDetails.entended_date ?? "", resultDateFormat: "dd MMM yyyy") ?? ""
                let messageString = "\(jobDetails.agency?.agency_name ?? "") has extended the work at \(jobDetails.location ?? "") to \(enddateString)."
                jobExtensionLabel.text = messageString
            } else {
                self.jobExtensionView.isHidden = true
            }
        } else if jobDetails.status == "Completed" {
            if jobDetails.has_rated == true {
                self.messageButton.isHidden = false
                self.reportButton.isHidden = false
                self.applyWorkButton.isHidden = true
                self.applyWorkButtonHeightConts.constant = self.applyWorkButton.isHidden == true ? 0 : 48
                self.rateusView.isHidden = true
            } else {
                applyWorkButton.setTitle("COMEN_RATE_NOW".localized, for: .normal)
                messageButton.isHidden = false
                reportButton.isHidden = false
                reportLeadingConts.constant = 23
            }
        } else if jobDetails.status == "Cancelled" {
            applyWorkButton.isHidden = true
            messageButton.isHidden = true
            reportButton.isHidden = true
        }
        
        
        // Withdrow Setup
        self.withdrowJobHoldView.layer.cornerRadius = 10
        withdrowJobHoldView.dismiss =  {
            self.withdrowJobView.isHidden = true
        }
        
        withdrowJobHoldView.submitTapped =  { withdrowComment , postId in
            self.withdrowJobs(resone: withdrowComment)
        }
        
        
        // Rate Us Setup
        self.rateusHoldView.layer.cornerRadius = 10
        rateusHoldView.dismiss =  {
            self.rateusView.isHidden = true
        }
        
        rateusHoldView.submitTapped =  { rateusComment , rateing in
            self.rateUsJob(resone: rateusComment, rateing: rateing)
        }
        
        
        // Report View Setup
        self.reportView.layer.cornerRadius = 10
        reportView.dismiss =  {
            self.reportHoldView.isHidden = true
        }
        
        reportView.submitTapped =  { reportComment , postId in
            self.jobReport(reportComment: reportComment)
        }
        
        if UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.abn_acn == "" || UserDefaultsHelper.share.getModelDataFromUserDefults(key: .userDetail)?.data?.abn_acn == nil {
            applyWorkButton.isHidden = true
        }
        
        applyWorkButtonHeightConts.constant = applyWorkButton.isHidden == true ? 0 : 48
    }
    
//    @objc func handleSwipe(_ gesture: UISwipeGestureRecognizer) {
//        guard let parent = self.parent as? MapListingViewController else { return }
//        guard let currentIndex = parent.homeModule.jobListDetails.firstIndex(where: { $0.id == jobDetails.id }) else { return }
//
//        let scrollView = jobInfoScrollView!
//        let offsetY = scrollView.contentOffset.y
//        let contentHeight = scrollView.contentSize.height
//        let scrollViewHeight = scrollView.bounds.height
//
//        // Trigger swipe only if scrollView is fully scrolled
//        switch gesture.direction {
//        case .up:
//            if offsetY + scrollViewHeight >= contentHeight - 1 { // bottom reached
//                let nextIndex = currentIndex + 1
//                if nextIndex < parent.homeModule.jobListDetails.count {
//                    // Remove keyboard and scrollView offset reset
//                    scrollView.setContentOffset(.zero, animated: false)
//                    parent.showOtherJobDetailsAsChild(for: nextIndex)
//                }
//            }
//        case .down:
//            if offsetY <= 0 { // top reached
//                let prevIndex = currentIndex - 1
//                if prevIndex >= 0 {
//                    scrollView.setContentOffset(.zero, animated: false)
//                    parent.showOtherJobDetailsAsChild(for: prevIndex)
//                }
//            }
//        default: break
//        }
//    }
    
    @objc func handleSwipe(_ gesture: UISwipeGestureRecognizer) {
        guard let parent = self.parent as? MapListingViewController else { return }
        guard let currentIndex = parent.homeModule.jobListDetails.firstIndex(where: { $0.id == jobDetails.id }) else { return }

        switch gesture.direction {
        case .left:
            // Show next job
            let nextIndex = currentIndex + 1
            if nextIndex < parent.homeModule.jobListDetails.count {
                parent.showOtherJobDetailsAsChild(for: nextIndex, direction: .left)
            }
            
        case .right:
            // Show previous job
            let prevIndex = currentIndex - 1
            if prevIndex >= 0 {
                parent.showOtherJobDetailsAsChild(for: prevIndex, direction: .right)
            }
            
        default: break
        }
    }
    
    func coverGoogleLogo() {
        let button = UIButton(frame: CGRect(x: 5, y: mapHoldView.frame.height - 30, width: 100, height: 30))
        button.backgroundColor = .clear
        mapHoldView.addSubview(button)
    }
    
    func calculateLabelHeight(text: String, font: UIFont, width: CGFloat) -> CGFloat {
        let textView = UITextView()
        textView.font = font
        textView.text = text

        let size = textView.sizeThatFits(CGSize(width: width, height: CGFloat.greatestFiniteMagnitude))
        return size.height
    }
    
    func applyFont() {
        applyWorkButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_17)
        companyNameLabel.font = UIFont().Bold(for: FontSize.size_22)
        locationLabel.font = UIFont().regular(for: FontSize.size_15)
        skillLabel.font = UIFont().Bold(for: FontSize.size_16)
        skillTypeLabel.font = UIFont().regular(for: FontSize.size_16)
        jobStatusLabel.font = UIFont().Bold(for: FontSize.size_16)
        jobStatusTypeLabel.font = UIFont().regular(for: FontSize.size_16)
        noEmployessLabel.font = UIFont().Bold(for: FontSize.size_16)
        noEmployessValueLabel.font = UIFont().regular(for: FontSize.size_16)
        paymentLabel.font = UIFont().Bold(for: FontSize.size_16)
        paymentValueLabel.font = UIFont().regular(for: FontSize.size_16)
        startDateLabel.font = UIFont().Bold(for: FontSize.size_16)
        startDateDisplayLabel.font = UIFont().regular(for: FontSize.size_16)
        endDateLabel.font = UIFont().Bold(for: FontSize.size_16)
        endDateDisplayLabel.font = UIFont().regular(for: FontSize.size_16)
        addressLabel.font = UIFont().Bold(for: FontSize.size_16)
        addressValueLabel.font = UIFont().regular(for: FontSize.size_16)
        jobDescriptionLabel.font = UIFont().Bold(for: FontSize.size_16)
        jobDescripationValueLabel.font = UIFont().regular(for: FontSize.size_16)
        acceptButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_16)
        rejectButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_16)
        jobExtensionLabel.font = UIFont().regular(for: FontSize.size_16)
        skipNowButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_16)
        donotShowAgainButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_16)
    }
    
    // jobDetails APIs
    func jobDetailsAPIs(jobId:Int){
        jobViewModule.getJobDetails(jobId: jobId) { data, status, mes in
            self.jobInfoScrollView.isHidden = false
            self.applyWorkButton.isHidden = false
            if data?.status ?? false {
                if let details = data?.data {
                    self.jobDetails = details
                    self.setupUI()
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func setRating(rating: String) {
        let filledStar = UIImage(named: "ic_star") // Filled star image
        let unfilledStar = UIImage(named: "ic_unfill_start") // Unfilled star image
        let halfIcon = UIImage(named: "ic_half_icon") // Half-filled star image
        
        let ratingValue = (Double(rating) ?? 0).rounded(toNearest: 0.5)

        // Helper to assign stars
        func assignStars(stars: [UIImage?]) {
            oneStar.image = stars[0]
            twoStar.image = stars[1]
            threeStar.image = stars[2]
            fourStar.image = stars[3]
            fiveStar.image = stars[4]
        }

        // Assign stars based on rating value
        switch ratingValue {
        case 5.0:
            assignStars(stars: [filledStar, filledStar, filledStar, filledStar, filledStar])
        case 4.5:
            assignStars(stars: [filledStar, filledStar, filledStar, filledStar, halfIcon])
        case 4.0:
            assignStars(stars: [filledStar, filledStar, filledStar, filledStar, unfilledStar])
        case 3.5:
            assignStars(stars: [filledStar, filledStar, filledStar, halfIcon, unfilledStar])
        case 3.0:
            assignStars(stars: [filledStar, filledStar, filledStar, unfilledStar, unfilledStar])
        case 2.5:
            assignStars(stars: [filledStar, filledStar, halfIcon, unfilledStar, unfilledStar])
        case 2.0:
            assignStars(stars: [filledStar, filledStar, unfilledStar, unfilledStar, unfilledStar])
        case 1.5:
            assignStars(stars: [filledStar, halfIcon, unfilledStar, unfilledStar, unfilledStar])
        case 1.0:
            assignStars(stars: [filledStar, unfilledStar, unfilledStar, unfilledStar, unfilledStar])
        case 0.5:
            assignStars(stars: [halfIcon, unfilledStar, unfilledStar, unfilledStar, unfilledStar])
        default:
            assignStars(stars: [unfilledStar, unfilledStar, unfilledStar, unfilledStar, unfilledStar])
        }
    }
    
    func isCurrentDateTimeGreaterThan4PM(receivedDateString: String) -> Bool {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        dateFormatter.timeZone = TimeZone.current // Use the current time zone
        
        // Parse the received date string
        guard let receivedDate = dateFormatter.date(from: receivedDateString) else {
            print("Invalid date format")
            return false
        }
        
        // Create a Calendar instance
        var calendar = Calendar.current
        calendar.timeZone = TimeZone.current // Use the current time zone
        
        // Extract the year, month, and day from the received date
        let components = calendar.dateComponents([.year, .month, .day], from: receivedDate)
        
        // Create a new Date object for 6 PM on the same day
        var fourPMComponents = components
        fourPMComponents.hour = 18 // 6 PM
        fourPMComponents.minute = 0
        fourPMComponents.second = 0
        guard let fourPMDate = calendar.date(from: fourPMComponents) else {
            print("Failed to create 4 PM date")
            return false
        }
        
        // Get the current date and time
        let currentDate = Date()
        
        // Compare current date with 4 PM date
        return currentDate >= fourPMDate
    }
    
    //MARK: - Map Method
    func setupMap(){
        if let location = locationManagerHalper.currentLocation {
            let camera = GMSCameraPosition.camera(withLatitude:location.coordinate.latitude , longitude: location.coordinate.longitude, zoom: 10.5)
            mapHoldView.camera = camera
            mapHoldView.delegate = self
            mapHoldView.isMyLocationEnabled = false
            do{
                if let styleURL = Bundle.main.url(forResource: "style", withExtension: "json") {
                    mapHoldView.mapStyle = try GMSMapStyle(contentsOfFileURL: styleURL)
                } else {
                    print("Unable to find style.json")
                }
            } catch {
                print("not working")
            }
        }
    }
    
    func addPinToMap(latitude:Double, longitude:Double, title:String) {
        if latitude != 0.0 &&  longitude != 0.0  {
            let camera = GMSCameraPosition.camera(withLatitude:latitude , longitude: longitude, zoom: 10.5)
            mapHoldView.camera = camera
        }
        // Create a marker
        let marker = GMSMarker()
        marker.position = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        marker.title = title
        marker.icon = UIImage(named: "ic_map_blue_pin")
        marker.map = mapHoldView
    }
    
    // GMSMapViewDelegate - Custom Info Window
    func mapView(_ mapView: GMSMapView, markerInfoWindow marker: GMSMarker) -> UIView? {
        // You can return a custom UIView here or return nil for the default info window
        return nil // Default info window will be used
    }
    
    func showInputAlert(on viewController: UIViewController) {
        // Create the alert controller
        let alert = UIAlertController(title: "ENTER_AMOUNT".localized,
                                      message: "PLEASE_APPLY_JOB_BID_AMONUNT".localized,
                                      preferredStyle: .alert)

        // Add the text field
        alert.addTextField { textField in
            textField.placeholder = "APPLY_JOB_BID_AMONUNT".localized
            textField.keyboardType = .numberPad
        }

        // Add the "Submit" action
        let submitAction = UIAlertAction(title: "COMAN_SUBMIT".localized, style: .default) { _ in
            // Get the value from the text field
            let inputValue = alert.textFields?.first?.text ?? ""
            if (Double(self.jobDetails.minimum_price ?? "") ?? 0.0) <= (Double(inputValue) ?? 0.0) && (Double(self.jobDetails.maximum_price ?? "") ?? 0.0) >= (Double(inputValue) ?? 0.0) {
                self.applyJob(bid_amount: inputValue)
            } else {
                self.showAlert(title: "COMEN_ALERT".localized, message: "BID_VALIDATION".localized)
            }
        }

        // Add a "Cancel" action
        let cancelAction = UIAlertAction(title: "COMAN_CANCEL".localized, style: .cancel)

        // Add actions to the alert
        alert.addAction(submitAction)
        alert.addAction(cancelAction)

        // Present the alert
        viewController.present(alert, animated: true, completion: nil)
    }
    
    // Apply Job API
    func applyJob(bid_amount:String){
        showLoder()
        let param = ["job_id":"\(jobDetails.id ?? 0)","bid_amount":bid_amount] as [String : Any]
        jobViewModule.applyJob(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
//                    self.applyWorkButton.setTitle("UPDATE_BID_PRICE".localized, for: .normal)
                    self.applyWorkButton.isHidden = true
                    self.messageButton.isHidden = false
                    self.applyWorkButtonHeightConts.constant = self.applyWorkButton.isHidden == true ? 0 : 48
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // job Report
    func jobReport(reportComment:String){
        showLoder()
        let param = ["model_id":jobDetails.id ?? 0,"type":2,"comment":reportComment] as [String : Any]
        jobViewInfo.userPostReport(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.reportHoldView.isHidden = true
                self.reportView.reportTextView.text = ""
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "" )
            }else {
                self.reportHoldView.isHidden = true
                self.reportView.reportTextView.text = ""
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // WithDrow Job API
    func withdrowJobs(resone:String){
        showLoder()
        let param = ["job_id":"\(jobDetails.id ?? 0)","reason":resone] as [String : Any]
        jobViewInfo.withdrowJobs(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.withdrowJobView.isHidden = true
                    self.messageButton.isHidden = true
                    self.applyWorkButton.isHidden = true
                    self.applyWorkButtonHeightConts.constant = self.applyWorkButton.isHidden == true ? 0 : 48
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Rate Us Job API
    func rateUsJob(resone:String,rateing:Double){
        showLoder()
        let param = ["job_id":"\(jobDetails.id ?? 0)","over_all_rating":rateing,"comment":resone] as [String : Any]
        jobViewInfo.complatedJobRateus(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.messageButton.isHidden = false
                    self.applyWorkButton.isHidden = true
                    self.applyWorkButtonHeightConts.constant = self.applyWorkButton.isHidden == true ? 0 : 48
                    self.rateusView.isHidden = true
                }
            }else {
                self.rateusView.isHidden = true
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Mark Complated Job API
    func markComplatedJob(){
        showLoder()
        jobViewInfo.markComplatedJob(jobId: jobDetails.id ?? 0) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.jobExtensionView.isHidden = true
                    self.applyWorkButton.isHidden = true
                    self.applyWorkButtonHeightConts.constant = self.applyWorkButton.isHidden == true ? 0 : 48
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Job Extended Request API
    func extendJobRequest(status: Int){
        showLoder()
        jobViewInfo.markExtendedJob(jobId: jobDetails.id ?? 0, status: status) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: data?.message ?? "") {
                    self.jobExtensionView.isHidden = true
                    self.applyWorkButton.isHidden = true
                    self.jobInfoScrollView.isHidden = true
                    self.jobDetailsAPIs(jobId: self.jobDetails.id ?? 0)
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    @IBAction func skipNowButtonAction(_ sender: Any) {
        self.overLayBackView.isHidden = true
        UserDefaults.standard.set(true, forKey: "SkipOverlayScreen")  // store flag
    }
    
    @IBAction func donotShowAgainButtonAction(_ sender: Any) {
        self.overLayBackView.isHidden = true
        UserDefaults.standard.set(true, forKey: "Don'tShownOverlayScreen")  // store flag
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .MessageDetailsViewController) as? MessageDetailsViewController else {
            return
        }
        var userInfo = UsersListInfo()
        userInfo.first_name = jobDetails.agency?.agency_name
        userInfo.profile_picture =  jobDetails.agency?.logo
        userInfo.id = jobDetails.agency?.id
        vc.userDetail = userInfo
        vc.userId = jobDetails.agency?.id ?? 0
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func applyWorkButtonAction(_ sender: Any) {
        if jobDetails.status == "Open" {
            showInputAlert(on: self)
        } else if jobDetails.status == "Ongoing" {
            if isCurrentDateTimeGreaterThan4PM(receivedDateString: jobDetails.end_date ?? "") {
                markComplatedJob()
            } else {
                withdrowJobView.isHidden = false
            }
        } else if jobDetails.status == "Upcoming"{
            withdrowJobView.isHidden = false
        } else if jobDetails.status == "Completed" {
            rateusView.isHidden = false
        }
    }
    
    @IBAction func reportButtonAction(_ sender: Any) {
        self.reportHoldView.isHidden = false
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        if let parent = self.parent as? MapListingViewController {
            parent.removeChildVC()
        }
//        if isFlowMaping {
//            print("Don't go back")
//            dismissView()
//        } else {
//            if self.sourceViewScreen == "HomeFeed" {
//                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RefreshHomeFeedData"), object: nil)
//            }
//            print("back Done")
//            popViewController()
//        }
    }
    
    @IBAction func acceptJobExtensionButtonAction(_ sender: Any) {
        extendJobRequest(status: 1)
    }
    
    @IBAction func rejectJobExtensionButtonAction(_ sender: Any) {
        extendJobRequest(status: 2)
    }
}

extension JobDetailsViewController : GMSMapViewDelegate {
    
    func mapView(_ mapView: GMSMapView, didTapAt coordinate: CLLocationCoordinate2D) {
        
    }
    
//    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
//        return true
//    }
    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
        let coordinate = marker.position
        openInMaps(latitude: coordinate.latitude, longitude: coordinate.longitude, placeName: marker.title)
        return true
    }

    func openInMaps(latitude: CLLocationDegrees, longitude: CLLocationDegrees, placeName: String?) {
        let googleMapsScheme = "comgooglemaps://"
        let coordinateString = "\(latitude),\(longitude)"
        let name = placeName?.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "Destination"

        if UIApplication.shared.canOpenURL(URL(string: googleMapsScheme)!) {
            // Open in Google Maps
            if let url = URL(string: "comgooglemaps://?q=\(name)&center=\(coordinateString)&zoom=14") {
                UIApplication.shared.open(url)
            }
        } else {
            // Open in Apple Maps
            let urlString = "http://maps.apple.com/?q=\(name)&ll=\(coordinateString)"
            if let url = URL(string: urlString) {
                UIApplication.shared.open(url)
            }
        }
    }
}

extension JobDetailsViewController: LocationManagerDelegate {
    func locationUpdated(_ location: CLLocation) {
        
    }
}

extension JobDetailsViewController: UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        // Allow swipe gesture to recognize along with scroll view pan
        return true
    }
}

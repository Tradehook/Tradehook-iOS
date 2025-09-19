//
//  FilterViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 08/10/24.
//

import UIKit
import GooglePlaces

class FilterViewController: UIViewController {

    @IBOutlet weak var filterView: ContextualFilterView!
    var coordinates = Coordinates()
    var locationAddress = ""
    override func viewDidLoad() {
        super.viewDidLoad()

        DispatchQueue.main.async {
            self.setupUI()
        }
    }

    func setupUI () {
        self.filterView.mapAddressLabel.text = self.locationAddress
        self.filterView.dismiss = dismissView
        self.filterView.filterTapped = moveToFilterApplied
        self.filterView.clearFilterTapped = moveToClearFilterApplied
        self.filterView.delegate = self
        
        let selectedSkills = userLoginModule.fetchSettingDetails.data?.skills?.filter( { $0.isSelected == true }) ?? [FatchSettingSubInfo]()
        if self.locationAddress == "" && selectedSkills.count == 0 {
            self.filterView.clearFilterButton.isHidden = true
        } else {
            self.filterView.clearFilterButton.isHidden = false
        }
    }
    
    func moveToFilterApplied (isMap: Bool,skills: [FatchSettingSubInfo]) {
//        dismissAllPresentedControllers {
//            self.filterView.mapAddressLabel.text = self.locationAddress
//            filterTypeHandlerAndPresent(isMap, skills, self.coordinates, self.locationAddress)
//        }
        self.filterView.mapAddressLabel.text = self.locationAddress
        filterTypeHandlerAndPresent(isMap, skills, self.coordinates, self.locationAddress, false)
        dismissView()
    }
    func moveToClearFilterApplied (isMap: Bool,skills: [FatchSettingSubInfo]) {
        self.filterView.mapAddressLabel.text = ""
        self.locationAddress = ""
        dismissAllPresentedControllers {
            let clearCoordinates = Coordinates()
            filterTypeHandlerAndPresent(isMap, skills, clearCoordinates, "", true)
        }
//        self.coordinates = Coordinates()
//        self.filterView.clearFilterButton.isHidden = true
//        self.filterView.filterCollectionView.reloadData()
    }
}

extension FilterViewController: ContextualFilterViewDelegate {
    func tappedMap() {
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = self
        present(autocompleteController, animated: true, completion: nil)
    }
}

extension FilterViewController: GMSAutocompleteViewControllerDelegate {
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        coordinates.latitude = place.coordinate.latitude
        coordinates.longitude = place.coordinate.longitude
        // Retrieve the formatted address
        if let address = place.formattedAddress {
            locationAddress = address
            self.filterView.mapAddressLabel.text = self.locationAddress
        }
        dismiss(animated: true, completion: nil)
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: any Error) {
        dismiss(animated: true, completion: nil)
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        dismiss(animated: true, completion: nil)
        
    }
}

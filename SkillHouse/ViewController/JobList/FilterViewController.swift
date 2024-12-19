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
        self.filterView.delegate = self
    }
    
    func moveToFilterApplied (isMap: Bool,skills: [FatchSettingSubInfo]) {
        dismissAllPresentedControllers {
            self.filterView.mapAddressLabel.text = self.locationAddress
            filterTypeHandlerAndPresent(isMap, skills, self.coordinates, self.locationAddress)
        }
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

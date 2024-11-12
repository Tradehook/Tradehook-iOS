//
//  LocationManager.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 12/11/24.
//

import Foundation
import CoreLocation
import UIKit

protocol LocationManagerDelegate: AnyObject {
    func locationUpdated(_ location: CLLocation)
}

class LocationManager: NSObject, CLLocationManagerDelegate {
    static let shared = LocationManager() // Singleton instance
    
    let locationManager = CLLocationManager()
    var currentLocation: CLLocation?
    var delegate: LocationManagerDelegate?
    
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        checkLocationPermission()
    }
    
    func checkLocationPermission() {
        // Check if location services are enabled
        if CLLocationManager.locationServicesEnabled() {
            if #available(iOS 14.0, *) {
                switch locationManager.authorizationStatus {
                case .notDetermined:
                    // Request permission
                    locationManager.requestWhenInUseAuthorization() // or requestAlwaysAuthorization()
                    if let location = currentLocation {
                        delegate?.locationUpdated(location)
                    }
                case .restricted, .denied:
                    // Handle restricted/denied case by showing an alert
                    showAlert("Location access is restricted or denied. Please enable it in settings.")
                case .authorizedWhenInUse, .authorizedAlways:
                    // Permission is granted, you can start updating location
                    locationManager.startUpdatingLocation()
                    if let location = currentLocation {
                        delegate?.locationUpdated(location)
                    }
                @unknown default:
                    // Handle any unexpected cases
                    showAlert("An unknown error occurred with location permissions.")
                }
            } else {
                // Fallback on earlier versions
            }
        } else {
            // Location services are disabled
            showAlert("Location services are disabled. Please enable them in settings.")
        }
    }
    
    // Custom function to show an alert
    func showAlert(_ message: String) {
        guard let topController = UIApplication.shared.keyWindow?.rootViewController else { return }
        let alert = UIAlertController(title: "Location Permission", message: message, preferredStyle: .alert)
        // Add Cancel button
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        // Add Settings button
        alert.addAction(UIAlertAction(title: "Settings", style: .default, handler: { _ in
            // Open app settings
            if let appSettingsURL = URL(string: UIApplication.openSettingsURLString) {
                if UIApplication.shared.canOpenURL(appSettingsURL) {
                    UIApplication.shared.open(appSettingsURL, options: [:], completionHandler: nil)
                }
            }
        }))
        topController.present(alert, animated: true, completion: nil)
    }
    
    // Delegate method for iOS 14+
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        checkLocationPermission() // Check the permission state whenever it changes
    }
    
    // Delegate method for iOS 13 and below
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        checkLocationPermission()
    }
    
    func requestLocationPermission() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func startUpdatingLocation() {
        locationManager.startUpdatingLocation()
    }
    
    func stopUpdatingLocation() {
        locationManager.stopUpdatingLocation()
    }
    
    // CLLocationManagerDelegate method
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.first
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get location: \(error)")
    }
}

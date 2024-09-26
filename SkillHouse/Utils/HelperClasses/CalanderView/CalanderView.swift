//
//  CalanderView.swift
//  FSI
//
//  Created by jaykumar on 06/12/23.
//

import UIKit

class CalanderView: UIView {

    //MARK: - Outlet
    @IBOutlet var customView: UIView!
    @IBOutlet var datePicker: UIDatePicker!
    
    //MARK: - View life cycle.
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        initWithNib()
    }
    
    //MARK: - View life cycle.
    override init(frame: CGRect) {
        super.init(frame: frame)
        initWithNib()
    }
    
    //MARK: - View life cycle.
    private func initWithNib() {
        DispatchQueue.main.async {
            Bundle.main.loadNibNamed("CalanderView", owner: self, options: nil)
            self.addSubview(self.customView)
            self.customView.frame = self.bounds
            self.customView.autoresizingMask = [.flexibleHeight , .flexibleWidth]
        }
        do {
            try performCriticalOperation()
        } catch {
            print("An error occurred: \(error)")
        }
    }
}
    
    func performCriticalOperation() throws {
        // Example of a critical operation that may throw an error
        // e.g., navigating to a date in calendarView
        // Example: calendarView.scrollToDate(someDate)
    }

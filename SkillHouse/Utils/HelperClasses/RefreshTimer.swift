//
//  RefreshTimer.swift
//  FSI
//
//  Created by Jaykumar on 26/06/24.
//

import Foundation

protocol RefreshTimerDelegate: AnyObject {
    func refreshTimer()
}

class RefreshTimer {
    //MARK: - Properties
    static let shared = RefreshTimer()
    var timer: Timer?
    var delegate: RefreshTimerDelegate?
    
    func runTimer(timerTime:Double = 5.0 ) {
         timer?.invalidate()
         timer = Timer.scheduledTimer(timeInterval: timerTime, target: self,   selector: (#selector(updateTimer)), userInfo: nil, repeats: true)
    }
    
    // Stop Timer
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    // Update Timer
    @objc func updateTimer() {
        delegate?.refreshTimer()
    }
}

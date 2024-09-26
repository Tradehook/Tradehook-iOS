//
//  Timer.swift
//  FSI
//
//  Created by Jaykumar on 30/06/23.
//

import Foundation

protocol timerUpdateDelegate: AnyObject {
    func updateTimer(seconds: Int)
}

class GlobalTimer {
    
    //MARK: - Properties
    static let shared = GlobalTimer()
    var timer: Timer?
    var seconds = 0
    var delegate: timerUpdateDelegate?
    
    func runTimer() {
         timer?.invalidate()
         timer = Timer.scheduledTimer(timeInterval: 1, target: self,   selector: (#selector(updateTimer)), userInfo: nil, repeats: true)
    }
    
    // Stop Timer
    func stopTimer() {
        timer?.invalidate()
    }
    
    // renewTimer
    func renewTimer() {
        self.seconds = 0
    }
    
    // Update Timer
    @objc func updateTimer() {
        seconds += 1
        delegate?.updateTimer(seconds: seconds)
    }
}

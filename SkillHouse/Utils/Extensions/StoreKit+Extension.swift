

import Foundation
import StoreKit

extension SKProduct {
    func getLocalizedPrice()->String{
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = self.priceLocale
        formatter.maximumFractionDigits = 2
        let priceInDouble = price.doubleValue
        if priceInDouble == trunc(priceInDouble) {
            formatter.maximumFractionDigits = 0
        }
        if let formated = formatter.string(from: self.price)?.components(separatedBy: .whitespaces).joined() {
            return formated
        } else {
            return "\(self.price)"
        }
    }
}

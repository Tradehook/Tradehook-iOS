

import Foundation

/// Extension for Double to implement the utility methods
extension Double {
    /// Formats the double value with formatted currency code
    /// - Returns: Formatted Currency amount
//    func formattedPrice(isShowFullPrice: Bool = false) -> String {
//        NumberFormatter.formatPrice(amount: self, isShowFullPrice: isShowFullPrice)
//    }
//    
//    /// formats the Int value with comma seperated number
//    func formattedNumber(isShowFullPrice: Bool = false) -> String {
//        NumberFormatter.formatDecimal(number: self,isShowFullPrice: isShowFullPrice)
//    }
//    
//    /// Formats the double value with local currency code
//    /// - Returns: Currency amount with local currancy symbol
//    func getLocalPrice(local: Locale) -> String {
//        NumberFormatter.getLocalCurrancy(price: NSNumber(value: self), local: local)
//    }
    
    func rounded(toNearest value: Double) -> Double {
           return (self / value).rounded() * value
       }
}

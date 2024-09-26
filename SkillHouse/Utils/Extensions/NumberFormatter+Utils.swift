
//import Foundation
//
///// NumberFormatter extension provides utils functions related to NumberFormatter
//extension NumberFormatter {
//    
//    ///Formatted Number formatter for currency
//    /// - Parameters:
//    /// - currency: Currency code
//    /// - Returns: Configured Currency NumberFormatter
//    static func currencyFormatter(for currency: String?) -> NumberFormatter {
//        let formatter = NumberFormatter()
//        formatter.numberStyle = .currency
//        formatter.currencyCode = currency ?? UserCurrency.japaneseYen.rawValue
//        formatter.maximumFractionDigits = 2
//        formatter.locale = locale()
//        return formatter
//    }
//    
//    /// Format Amount with Currency
//    /// - Parameters:
//    /// - currency: Currency code
//    /// - amount: Amount to format
//    /// - Returns: Formatted amount with currency symbol
//    static func formatPrice(amount: Double, isShowFullPrice: Bool = false) -> String {
//        let amount = Int(amount)
//        let preferedCurrency = UserDefaultManager.share.userCurrency.rawValue
//        let formattor = currencyFormatter(for: preferedCurrency)
//        /* Remove decimal from all piece price module
//        if amount == trunc(amount) {
//            formattor.maximumFractionDigits = 0
//        }
//        */
//        if preferedCurrency == UserCurrency.japaneseYen.rawValue {
////            var jpyAmount = 0.0
////            var isFlagAdded = false
//            var formattedCurrency = String()
////            if !isShowFullPrice && amount >= 10000 {
////                jpyAmount = (amount/10000)//.roundToPlaces(places: 1)
////                formattedCurrency = String(format: "%.2f", jpyAmount)
////                isFlagAdded = true
////            } else {
////                jpyAmount = amount
//                formattedCurrency = formattor.string(from: NSNumber(value: amount)) ?? ""
////                isFlagAdded = false
////            }
//            formattedCurrency = formattedCurrency.replacingOccurrences(of: "¥", with: "")
//            formattedCurrency = formattedCurrency.replacingOccurrences(of: "JP", with: "")
//            formattedCurrency = formattedCurrency.replacingOccurrences(of: "円", with: "")
////            if isFlagAdded {
////                formattedCurrency += "万円"
////            } else {
//                formattedCurrency += "円"
////            }
//            return formattedCurrency.components(separatedBy: .whitespaces).joined()
//        } else {
//            var formattedCurrency = formattor.string(from: NSNumber(value: amount)) ?? ""
//            formattedCurrency = formattedCurrency.replacingOccurrences(of: "US", with: "")
//            return formattedCurrency.components(separatedBy: .whitespaces).joined()
//        }
//    }
//    
//    /// Decimal number formattor
//    ///  - Returns: Configured Decimal NumberFormatter
//    static func decimalNumberFormattor(isShowFullPrice: Bool = false) -> NumberFormatter {
//        let formatter = NumberFormatter()
//        formatter.numberStyle = .decimal
//        if isShowFullPrice {
//            formatter.maximumFractionDigits = 13
//        }
//        formatter.locale = locale()
//        return formatter
//    }
//    
//    /// Formats the decimal number
//    /// - Parameters:
//    /// - number: value to format
//    /// - Returns: Formatted number in string
//    static func formatDecimal(number: Int) -> String {
//        let formattor = decimalNumberFormattor()
//        return formattor.string(from: NSNumber(value: number)) ?? "\(number)"
//    }
//    
//    static func formatDecimal(number: Double, isShowFullPrice: Bool = false) -> String {
//        let formattor = decimalNumberFormattor(isShowFullPrice: isShowFullPrice)
//        return formattor.string(from: NSNumber(value: number)) ?? "\(number)"
//    }
//    
//    /// Removes the formatted currency
//    /// - Parameters:
//    /// - value: formatted currency to unformat
//    static func removeCurrencyFormat(value: String?) -> Double {
//        if var value = value {
//            var multiplier = 1
//            if value.contains("万") {
//                multiplier = 10000
//            }
//            value = value.removeCurrencySymbol().replacingOccurrences(of: ",", with: "")
//            var number = Double(value) ?? 0
//            number = number * Double(multiplier)
//            return number
//        }
//        return 0
//    }
//    
//    /// Locale value for the number formattor
//    /// - Returns: Locale value
//    private static func locale() -> Locale {
//        Locale(identifier: "ja_JP")
//    }
//    
//    /// get formated currancy for current region
//    static func getLocalCurrancy(price: NSNumber, local: Locale)->String {
//        let formatter = NumberFormatter()
//        formatter.numberStyle = .currency
//        formatter.locale = local
//        formatter.maximumFractionDigits = 2
//        let priceInDouble = price.doubleValue
//        if priceInDouble == trunc(priceInDouble) {
//            formatter.maximumFractionDigits = 0
//        }
//        if let formated = formatter.string(from: price)?.components(separatedBy: .whitespaces).joined() {
//            return formated
//        } else {
//            return "\(price)"
//        }
//    }
//}

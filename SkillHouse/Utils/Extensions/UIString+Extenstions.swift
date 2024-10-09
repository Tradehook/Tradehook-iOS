
import Foundation
import UIKit

/// Extension of String
/// It is useful feature that helps in adding more functionality to an existing Class
extension String {
    
    ///Remove currency symbol from textfield string
//    func removeCurrencySymbol() -> String {
//        if self.contains("$") {
//            return self.replacingOccurrences(of: "$", with: "")
//        } else if self.contains(WalletTransactionCurrencyType.EPE.rawValue) {
//            return self.replacingOccurrences(of: " " + WalletTransactionCurrencyType.EPE.rawValue, with: "")
//        } else if self.contains(WalletTransactionCurrencyType.CHE.rawValue){
//            return self.replacingOccurrences(of: " " + WalletTransactionCurrencyType.CHE.rawValue, with: "")
//        } else {
//            return self.replacingOccurrences(of: "円", with: "").replacingOccurrences(of: "万", with: "")
//        }
//    }
    
    /// Removes the currency format
//    func removeCurrencyFormat() -> Double {
//        NumberFormatter.removeCurrencyFormat(value: self)
//    }
//
    func getFormattedDate(date_string:String, resultDateFormat: String)-> String{
        
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        
        let dateFromInputString = dateFormatter.date(from: date_string)
        dateFormatter.dateFormat = resultDateFormat
        
        if(dateFromInputString != nil){
//            if dateFromInputString?.timeAgo() != "" {
//                return dateFromInputString?.timeAgo() ?? ""
//            }
            return dateFormatter.string(from: dateFromInputString!)
        }
        else{
            debugPrint("could not convert date")
            return "N/A"
        }
    }
    
    func chartFormmeting() -> String{
        // Create a DateFormatter for parsing the input string
        let inputDateFormatter = DateFormatter()
        inputDateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        
        // Parse the input string to a Date object
        if let date = inputDateFormatter.date(from: self) {
            // Create a DateFormatter for formatting the output string
            let outputDateFormatter = DateFormatter()
            outputDateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
            
            // Format the Date object to the desired output string
            let outputDateString = outputDateFormatter.string(from: date)
            return outputDateString
            // Print the output string
            print("Final Date",outputDateString)
        } else {
            return ""
            print("Failed to parse date")
        }
    }
    
    func removingLastTwoWordsAndConvertingToInt() -> Int? {
           let remainingString = self.replacingOccurrences(of: ":0", with: "") // Join the remaining words
           
           return Int(remainingString) // Attempt to convert to Int
       }
    
    
    /// Check mobile Validation
    /// - Returns: phoneTest in Bool
    func isValidPhone() -> Bool {
        let phoneRegex = "^[0-9+]{0,1}+[0-9]{5,16}$"
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: self)
    }
    
    /// Check Password Validation
    /// - Returns: passwordCheck in Bool
    public func validatePassword() -> Bool{
        let passwordRegx = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[$@_$!%*?&#])[A-Za-z\\d$@_$!%*?&#]{8,12000}"
        let passwordCheck = NSPredicate(format: "SELF MATCHES %@",passwordRegx)
        return passwordCheck.evaluate(with: self)
    }
    
    /// Check Email Validation
    /// - Returns: emailPred in Bool
    func isValidEmail() -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: self)
    }
    
    /// Check Card Validation
    /// - Returns: cardNumberPred in Bool
    func isValidCardNumber() -> Bool {
        let cardNumberRegEx = "^(?:4[0-9]{12}(?:[0-9]{3})?|[25][1-7][0-9]{14}|6(?:011|5[0-9][0-9])[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11}|(?:2131|1800|35\\d{3})\\d{11})$"
        let cardNumberPred = NSPredicate(format:"SELF MATCHES %@", cardNumberRegEx)
        return cardNumberPred.evaluate(with: self)
    }

    /// Check card expiry date validation
    /// - Returns: cardExpiryDatePred in Bool
    func isValidCardExpiryDate() -> Bool {
        let cardExpiryDateRegEx = "[0-9]{2}/[0-9]{2}/[0-9]{4}"
        let cardExpiryDatePred = NSPredicate(format:"SELF MATCHES %@", cardExpiryDateRegEx)
        return cardExpiryDatePred.evaluate(with: self)
    }
    
    /// Check CVV number Validation
    /// - Returns: cardCVVNumberPred in Bool
    func isValidCVVNumber() -> Bool {
        let cardCVVNumberRegEx = "^[0-9]{3, 4}$"
        let cardCVVNumberPred = NSPredicate(format:"SELF MATCHES %@", cardCVVNumberRegEx)
        return cardCVVNumberPred.evaluate(with: self)
    }

    /// First letter upper case
    /// - Returns: first in String
    func firstLetterUppercased() -> String {
        guard let first = first, first.isLowercase else { return self }
        return String(first).uppercased() + dropFirst()
    }
    
    /// Get Time interval
    /// - Parameters:
    ///   - timeAgo: timeAgo in String
    ///   - dateFormat: dateFormat in String
    ///   - isSetTimezone: isSetTimezone in Bool
    ///   - Returns: interval in String
    func timeInterval(timeAgo:String, dateFormat: String = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", isSetTimezone: Bool = true) -> String
    {
        let df = DateFormatter()
        if  isSetTimezone{
            df.timeZone = TimeZone(abbreviation: "UTC")
        }
        df.dateFormat = dateFormat //"yyyy-MM-dd HH:mm:ss" || "yyyy-MM-dd'T'HH:mm:ss"
        let dateWithTime = df.date(from: timeAgo)
        if isSetTimezone{
            df.timeZone = TimeZone.current
        }
        let interval = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: dateWithTime!, to: Date())
        if let year = interval.year, year > 0 {
            return year == 1 ? "\(year)" + " " + "year ago" : "\(year)" + " " + "years ago"
        } else if let month = interval.month, month > 0 {
            return month == 1 ? "\(month)" + " " + "month ago" : "\(month)" + " " + "months ago"
        } else if let day = interval.day, day > 0 {
            return day == 1 ? "\(day)" + " " + "day ago" : "\(day)" + " " + "days ago"
        }else if let hour = interval.hour, hour > 0 {
            return hour == 1 ? "\(hour)" + " " + "hour ago" : "\(hour)" + " " + "hours ago"
        }else if let minute = interval.minute, minute > 0 {
            return minute == 1 ? "\(minute)" + " " + "minute ago" : "\(minute)" + " " + "minutes ago"
        }else if let second = interval.second, second > 0 {
            return second == 1 ? "\(second)" + " " + "second ago" : "\(second)" + " " + "seconds ago"
        } else {
            return "a moment ago"
        }
    }
    
    /// Get text height
    /// - Parameters:
    ///   - textWidth: textWidth in CGFloat
    ///   - textFont: textFont in UIFont
    /// - Returns: ceil in CGFloat
    func textHeight(_ textWidth: CGFloat, textFont: UIFont) -> CGFloat {
        let textRect: CGRect = self.boundingRect(with: CGSize(width: textWidth, height: CGFloat.greatestFiniteMagnitude), options: NSStringDrawingOptions.usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: textFont], context: nil)
        let textSize: CGSize = textRect.size
        return ceil(textSize.height)
    }
    
    
    /// Get text Width
    /// - Parameters:
    ///   - textHeight: textHeight in CGFloat
    ///   - textFont: textFont in UIFont
    /// - Returns: ceil in CGFloat
    func textWidth(_ textHeight: CGFloat, textFont: UIFont) -> CGFloat {
        let textRect: CGRect = self.boundingRect(with: CGSize(width: CGFloat.greatestFiniteMagnitude, height: textHeight), options: NSStringDrawingOptions.usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: textFont], context: nil)
        let textSize: CGSize = textRect.size
        return ceil(textSize.width)
    }
    
    var htmlToAttributedString: NSAttributedString? {
         guard let data = data(using: .utf8) else { return nil }
         do {
             return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding:String.Encoding.utf8.rawValue], documentAttributes: nil)
         } catch {
             return nil
         }
     }
     var htmlToString: String {
         return htmlToAttributedString?.string ?? ""
     }
    
    /// for converting date formate to another date formate
    /// - Parameters:
    ///   - inputFormat: inputFormat in String
    ///   - outputFormat: outputFormat in String
    /// - Returns: String with converted date
    func getConvertedDate(inputFormat: String, outputFormat: String) -> String{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = inputFormat
        let date = dateFormatter.date(from: self)
        dateFormatter.dateFormat = outputFormat
        return dateFormatter.string(from: date ?? Date())
    }
    
    /// for converting date formate to TimeStamp
    /// - Parameters:
    ///   - serverDate: serverdate in String
    /// - Returns: Double with converted date
    func convertToTimestamp() -> Double {
        let dfmatter = DateFormatter()
        dfmatter.dateFormat = "dd-MM-yyyy HH:mm"
        if let date = dfmatter.date(from: self) {
            let dateStamp:TimeInterval = date.timeIntervalSince1970
            return Double(dateStamp)
        }
        return 0.0
    }
    
    /// Prefix mask the string
    /// - Parameters: -
    /// - unmaskCount: Un masked character count
    func prefixMasked(unmaskCount n: Int = 4) -> String {
        if count > n {
            let mask = String(repeating: "X", count: Swift.max(0, count-n))
            return mask + suffix(n)
        }
        return self
    }
    
    /// Adds a separator at every N characters
    /// - Parameters:
    ///   - separator: the String value to be inserted, to separate the groups. Default is " " - one space.
    ///   - stride: the number of characters in the group, before a separator is inserted. Default is 4.
    /// - Returns: Returns a String which includes a `separator` String at every `stride` number of characters.
    func separated(by separator: String = " ", stride: Int = 4) -> String {
        return enumerated().map { $0.isMultiple(of: stride) && ($0 != 0) ? "\(separator)\($1)" : String($1) }.joined()
    }
    
    /// Create the Date Instance from the server date string format
    var serverDate: Date? {
        return DateFormatter.dateformattor(for: .serverTime).date(from: self)
    }
    
    /// Create the Date Instance from the server date string format
    var eventDate: Date? {
        return DateFormatter.dateformattor(for: .dateFormat).date(from: self)
    }
    
//    func kernAttributeSet(text: String, kern: CGFloat?) -> String{
//        return self
//    }
    /// format the currency symbol to displayable format
    /// - Parameters:
    /// - font: Font for the currency text
    /// - textColor: Text color for the currency text
    /// - currencyFont: Font for the currency symbol
    /// - Returns: Formatted currency text
//    func formatCurrency(font: UIFont?, textColor: UIColor? = .primaryColor!, currencyFont: UIFont? = nil) -> NSMutableAttributedString {
//        let defaultAttributes: [NSMutableAttributedString.Key: Any] = [.foregroundColor: textColor!,
//                                                                       .font: font ?? .SFProText.bold(for: .size_14)]
//       
//        let attributedString = NSMutableAttributedString(string: self, attributes: defaultAttributes)
//        var range =  (self as NSString).range(of: "万円")
//        if range.location == NSNotFound {
//            range =  (self as NSString).range(of: "円")
//        }
//        if range.location != NSNotFound {
//            var fontSize = FontSize.size_10.rawValue
//            if let size = font?.pointSize {
//                fontSize = (size / 100) * 75
//            }
//            let symbolFont = (currencyFont ?? font?.withSize(fontSize)) ?? .SFProText.bold(for: .size_10)
//            let currencyAttributes: [NSMutableAttributedString.Key: Any] = [.foregroundColor: textColor!,
//                                                                            .font: symbolFont]
//            attributedString.addAttributes(currencyAttributes, range: range)
//        }
//        return attributedString
//    }
    
    /// format the crypto currency symbol to displayable format
    /// - Parameters:
    /// - font: Font for the currency text
    /// - textColor: Text color for the currency text
    /// - currencyFont: Font for the currency symbol
    /// - cryptoType: WalletTransactionCurrencyType for the currency type
    /// - Returns: Formatted currency text
//    func formatCryptoCurrency(font: UIFont?, textColor: UIColor? = .primaryColor!, currencyFont: UIFont? = nil, cryptoType: WalletTransactionCurrencyType? = .CHE) -> NSMutableAttributedString {
//        let defaultAttributes: [NSMutableAttributedString.Key: Any] = [.foregroundColor: textColor!,
//                                                                       .font: font ?? .SFProText.bold(for: .size_14)]
//       
//        let attributedString = NSMutableAttributedString(string: self, attributes: defaultAttributes)
//        let range =  (self as NSString).range(of: (cryptoType?.rawValue ?? ""))
////        if range.location == NSNotFound {
////            range =  (self as NSString).range(of: "円")
////        }
//        if range.location != NSNotFound {
//            var fontSize = FontSize.size_10.rawValue
//            if let size = font?.pointSize {
//                fontSize = (size / 100) * 75
//            }
//            let symbolFont = (currencyFont ?? font?.withSize(fontSize)) ?? .SFProText.bold(for: .size_10)
//            let currencyAttributes: [NSMutableAttributedString.Key: Any] = [.foregroundColor: textColor!,
//                                                                            .font: symbolFont]
//            attributedString.addAttributes(currencyAttributes, range: range)
//        }
//        return attributedString
//    }
    
    /// Create QR code from String
    /// - Returns: UIImage
    func generateQRCode() -> UIImage? {
        let data = self.data(using: String.Encoding.ascii)
        if let filter = CIFilter(name: "CIQRCodeGenerator") {
            filter.setValue(data, forKey: "inputMessage")
            let transform = CGAffineTransform(scaleX: 3, y: 3)
            if let output = filter.outputImage?.transformed(by: transform) {
                return UIImage(ciImage: output)
            }
        }
        return nil
    }
    
    
}

extension String {
    
    func hexadecimal() -> Data? {
        var data = Data(capacity: self.count / 2)
        let regex = try! NSRegularExpression(pattern: "[0-9a-f]{1,2}", options: .caseInsensitive)
        regex.enumerateMatches(in: self, range: NSMakeRange(0, utf16.count)) { match, _, _ in
            let byteString = (self as NSString).substring(with: match!.range)
            var num = UInt8(byteString, radix: 16)!
            data.append(&num, count: 1)
        }
        
        guard data.count > 0 else { return nil }
        
        return data
    }
    
}

extension String {
    
    static let forbiddenCharactersInFilename: [String] = ["/", "\\", ":", "*", "?", "\"", "<", ">", "|"]
    
    static func removeForbiddenCharactersIn(filename: String) -> String {
        var filename = filename
        let forbiddenCharacters = String.forbiddenCharactersInFilename
        for char in forbiddenCharacters {
            filename = filename.replacingOccurrences(of: char, with: "")
        }
        return filename
    }
    
}

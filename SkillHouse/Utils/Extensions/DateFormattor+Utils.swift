

import Foundation

/// DateFormatter extension to implement the Date formatter Utils methods
extension DateFormatter {
    
    /// Format defines the date formats used in the app
    struct Format: RawRepresentable {
        var rawValue: String
        /// Time format Used in service. UTC time format(yyyy-MM-dd'T'HH:mm:ss.SSSZ)
        static let serverTime = Format(rawValue: "yyyy-MM-dd'T'HH:mm:ss.SSSZ")
        ///12 hours format with AM/PM. Format: hh:mm a.
        ///Ex: 11:55 AM
        static let time = Format(rawValue: "hh:mm a")
        /// Date with 12 hours time format(dd-MM-yyyy, hh:mm a)
        /// Ex: 30-12-2021, 11:55 AM
        static let dateTimeFormat = Format(rawValue: "dd-MM-yyyy, hh:mm a")
        /// Date  format(dd-MM-yyyy)
        /// Ex: 30-12-2021
        static let dateFormat = Format(rawValue: "dd-MM-yyyy")
        /// Date  format(dd-MM-yyyy)
        /// Ex: 12-30-2021
        static let dobDateFormat = Format(rawValue: "MM-dd-yyyy")
        /// Date  format(dd/MM/yyyy)
        /// Ex: 30-12-2021
        static let reportFormat = Format(rawValue: "dd/MM/yyyy")
        /// Date  format(yyyy-MM-dd)
        /// Ex: 2021-12-30
        static let dateFormat2 = Format(rawValue: "yyyy-MM-dd, hh:mm a")
        /// Date format(dd-MM-yyyy HH:mm:ss)
        /// Ex: 2021-12-24 12:00:00
        static let fullDateTime = Format(rawValue: "dd-MM-yyyy HH:mm:ss")
        /// Date format(dd-MM-yyyy HH:mm)
        /// Ex: 2021-12-24 12:00
        static let withoutSecDateTime = Format(rawValue: "ddMMyy HH:mm")
        /// Date format(E, dd-MMM-yyy | HH:mm)
        /// Ex: 12-Jul-2021 | 12:04
        static let paymentDate = Format(rawValue: "E, dd-MMM-yyy | HH:mm")
        /// Date  eng-format(dd/MM/yyyy) and ja-format(yyyy年MM月dd日)
        /// Ex: 30-12-2021 and 2022年01月28日
//        static var dateFormatlang: Format {
//            if userSelectedLanguage == Language.ENGLISH.rawValue {
//                return Format(rawValue: "dd/MM/yyyy")
//            } else {
//                return Format(rawValue: "yy年MM月dd日")
//            }
//        }
        /// Date format(dd-MM-yyy HH:mm:ss)
        /// Ex: 20-01-22 12:00
        static let ArtAllTransactionDateTime = Format(rawValue: "dd-MM-yy HH:mm:ss")
        /// Date format(E, dd-MMM-yyy | HH:mm)
        /// Ex: 12-Jul-2021 | 12:04
        static let chartDate = Format(rawValue: "HH:mm a, MMM dd")
        /// Event Date
        static let eventYear = Format(rawValue: "yyyy")
        static let eventDate = Format(rawValue: "dd MMM, yyyy")
        static let eventDisplayDate = Format(rawValue: "dd MMMM, yyyy")
        static let eventBookingDate = Format(rawValue: "dd MMM, yyyy HH:mm a")
    }
    
    /// Formats the date to required format
    /// - Parameters:
    /// - for : Date instance to format
    /// - format: Date format style
    /// - Returns: formatted date string
    static func dateString(for date: Date, format: Format) -> String {
        let dateformater = DateFormatter()
        dateformater.dateFormat = format.rawValue
        let formattedDate = dateformater.string(from: date)
        return formattedDate
    }
    
    /// Date formatter for the specified date format
    /// - Parameters:
    /// - for format: Date format style
    /// - Returns:configured DateFormatter instance
    static func dateformattor(for format: Format) -> DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = format.rawValue
        return formatter
    }
    
    
}

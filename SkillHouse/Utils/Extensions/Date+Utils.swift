
import Foundation

/// Date extension to add date utils methods
extension Date {
    
    /// Current calendar reference
    var calendar: Calendar {
        Calendar.current
    }
    
    /// Formats date with specified formatter
    /// - Parameters:
    /// - formattor: Date formatter to format the date
    /// - Returns: Formatted date string
    func formatedString(formattor: DateFormatter) -> String {
        formattor.string(from: self)
    }
    
    
   func getCurrentShortDate() -> String {
        var todaysDate = NSDate()
        var dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMM d, yyyy"
       var DateInFormat = dateFormatter.string(from: todaysDate as Date)

       return DateInFormat.uppercased()
    }
    
    /// Add a specified day value
    /// - Parameters:
    /// - day: Number of days to add to the date
    /// - Returns: Updated date value
    func addDay(_ day: Int) -> Date {
        calendar.date(byAdding: .day, value: day, to: self)!
    }
    
    /// Get calendar component count from current date
    /// - Parameters:
    /// - comp: comp is Component like .day, .month..
    /// - fromDate: fromDate is future date
    /// - Returns: count of component in Int
    func getLeftDays(ofComponent comp: Calendar.Component, fromDate date: Date) -> Int {
        let currentCalendar = Calendar.current
        guard let start = currentCalendar.ordinality(of: comp, in: .era, for: date) else { return 0 }
        guard let end = currentCalendar.ordinality(of: comp, in: .era, for: self) else { return 0 }
        return end - start
    }
    
    /// Set reservation date formate with suffix
    func dateFormatWithSuffix() -> String {
        return "dd'\(self.daySuffix())' MMMM"
    }
    
    /// Set day with suffix
    func daySuffix() -> String {
        let calendar = Calendar.current
        let components = (calendar as NSCalendar).components(.day, from: self)
        let dayOfMonth = components.day
        switch dayOfMonth {
        case 1, 21, 31:
            return "st"
        case 2, 22:
            return "nd"
        case 3, 23:
            return "rd"
        default:
            return "th"
        }
    }
    
    var millisecondsSince1970:Int64 {
        return Int64((self.timeIntervalSince1970 * 1000.0).rounded())
    }
    
    init(milliseconds:Int64) {
        self = Date(timeIntervalSince1970: TimeInterval(milliseconds) / 1000)
    }
    
    func convertTimeStampToDate(milliseconds:Int64) -> String{
        let startDate = Date(timeIntervalSince1970: TimeInterval(milliseconds / 1000))
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = .current
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        let start = dateFormatter.string(from: startDate)
        
        return start
    }
    
    func timeAgo() -> String {
            let formatter = DateComponentsFormatter()
            formatter.unitsStyle = .full
            formatter.allowedUnits = [.year, .month, .weekOfMonth, .day, .hour, .minute, .second]
            formatter.maximumUnitCount = 1 // Show just one unit (e.g., "2 hours ago" instead of "2 hours 5 minutes ago")
            
            let now = Date()
            let calendar = Calendar.current
            let components = calendar.dateComponents([.year, .month, .weekOfMonth, .day, .hour, .minute, .second], from: self, to: now)
            
            if let hours = components.hour, hours > 0 {
                return "\(hours) hour\(hours > 1 ? "s" : "") ago"
            }
            if let minutes = components.minute, minutes > 0 {
                return "\(minutes) minute\(minutes > 1 ? "s" : "") ago"
            }
            if let seconds = components.second, seconds > 0 {
                return "\(seconds) second\(seconds > 1 ? "s" : "") ago"
            }
            return ""
        }
    
}

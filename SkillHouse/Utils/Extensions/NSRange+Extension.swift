
import Foundation

/// Extension for NSRange
/// find the range of String
extension NSRange {
    /// Find range of String
    /// - Parameters:
    ///   - string: string in String
    func toRange(string: String) -> Range<String.Index> {
        let startIndex = string.index(string.startIndex, offsetBy: location)
        let endIndex = string.index(startIndex, offsetBy: length)
        return startIndex..<endIndex
    }
}

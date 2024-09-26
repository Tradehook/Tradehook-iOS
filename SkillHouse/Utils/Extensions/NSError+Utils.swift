

import Foundation

/// NSError extension to provide utility functions
extension NSError {
    
    /// Checks error is internet connection related error
//    var isConnectionError: Bool {
//        let status = code == NSURLErrorNetworkConnectionLost || code == NSURLErrorTimedOut || code == NSURLErrorNotConnectedToInternet || code == NSURLErrorDataNotAllowed
//        if status {
//            return status
//        }
//        if let underlayingError = (userInfo[NSUnderlyingErrorKey] as? NSError)?.asAFError?.underlyingError {
//            return underlayingError.isConnectionError
//        } else if let underlayingError = userInfo[NSUnderlyingErrorKey] as? NSError {
//            return underlayingError.isConnectionError
//        }
//        return false
//    }
//
//    /// Generic Error message
//    static var genericError: NSError {
//        NSError.init(domain: "com.cherie", code: 0, userInfo: [NSLocalizedDescriptionKey: Localizable.General.genericError])
//    }
}

/// Error extension to provides utils functions for the Error
extension Error {
    /// Checks error is internet connection related error
    var isConnectionError: Bool {
        (self as NSError).isConnectionError
    }
}

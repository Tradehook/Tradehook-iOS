//
//  LocalizedString.swift
//  cherie
//
//  Created by Macmini on 15/11/21.
//

import Foundation

/// Localizable class defines the all localized string used in the app
struct Localizable {
    
    // SignUp VC
    struct SignUpVC {
        static var welcomeToFSI      : String { "WELCOME_TO_FSI".localized }
    }
}

/// String extension to add util method related localisation
extension String {
    /// Location string value for the  key defined in the localized string file
        var localized: String {
        let tableName = userSelectedLanguage
        let text = NSLocalizedString(self, tableName: tableName, comment: "")
        return text
    }
}

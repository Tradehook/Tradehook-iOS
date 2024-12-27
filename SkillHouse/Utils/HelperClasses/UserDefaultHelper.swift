
//
import Foundation
import UIKit
//
class UserDefaultsHelper {
    
    static let share = UserDefaultsHelper()
    let defaults = UserDefaults.standard
    
    func storeModelToUserDefault<T>(userData : T , key : UserDefaultModelKeys) where T: Codable{
        defaults.set(try? JSONEncoder().encode(userData) , forKey: key.rawValue)
    }
    
    func setFCMToken(value : String , key: UserDefaultModelKeys) {
        UserDefaults.standard.setValue(value, forKey: key.rawValue)
    }
    
    func getFCMTokon(key : UserDefaultModelKeys) -> String{
        return UserDefaults.standard.string(forKey: key.rawValue) ?? ""
    }
    
    func removeFCMToken(key : UserDefaultModelKeys){
        defaults.removeObject(forKey: key.rawValue)
    }
//
    func getModelDataFromUserDefults(key : UserDefaultModelKeys) -> LoginModel? {
        guard let data = defaults.data(forKey: key.rawValue) else {
            return nil
        }
        guard let value = try? JSONDecoder().decode(LoginModel.self, from: data) else {

//            fatalError("unable to decode this data")
            return LoginModel()
        }
        return value
    }

    func removeUserDefualtsModels(key : UserDefaultModelKeys){
        defaults.removeObject(forKey: key.rawValue)
    }
}


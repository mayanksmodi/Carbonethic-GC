//
//  Connectivity.swift
//  Carbon Ethic
//
//  Created by Mayank Modi on 12/09/22.
//

import Foundation
import Alamofire

class Connectivity {
    
    var isInternetAvailable: Bool {
        return NetworkReachabilityManager()?.isReachable ?? true
    }
    
    var networkError: Error {
        let error = NSError(domain: Constants.getEmptyValue()!, code: 0, userInfo: [NSLocalizedDescriptionKey : "No network available".localized()])
        return error
    }

}



import UIKit

protocol CEUserLocationDelegate: AnyObject {
    func getLatitudeLongitude(latitude:Double?,longitude:Double?,altitude:Double?)throws
    
}


import Foundation
import CoreLocation


class CELocationManager:NSObject{
    
    private var locationManager:CLLocationManager!
    var delegate : CEUserLocationDelegate?
    private var latitude : Double? = 0.0
    private var longitude : Double? = 0.0
    private var altitude : Double? = 0.0
    private var locationCounter : Int?
   
    
    func getLongitude()throws->Double?{
        
        do{
            if longitude != nil {
                return self.longitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func getLatitude()throws->Double?{
        
        do{
            if latitude != nil {
                return self.latitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func getAltitude()throws->Double?{
        
        do{
            if altitude != nil {
                return self.altitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    func setAltitude(altitude:Double?)throws{
        do{
            if altitude != nil {
                self.altitude = altitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    func setLongitude(longitude:Double?)throws{
        do{
            if longitude != nil {
                self.longitude = longitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setLatitude(latitude:Double?)throws{
        do{
            if latitude != nil {
                self.latitude = latitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    func getUserCurrentLocationCordinates(){
            locationManager = CLLocationManager()
            DispatchQueue.global().async{
                if CLLocationManager.locationServicesEnabled() {
                    self.locationManager.delegate = self
                    self.locationManager.desiredAccuracy = kCLLocationAccuracyBest
                    self.locationManager.requestAlwaysAuthorization()
                    self.locationManager.startUpdatingLocation()
                }
            }
        }
    
    func setLatlong() {
        do{
            try setLatitude(latitude: latitude)
            try setLongitude(longitude: longitude)
            try setAltitude(altitude: altitude)
            try self.delegate?.getLatitudeLongitude(latitude: try getLatitude(), longitude: try getLongitude(), altitude: try getAltitude())
        }catch let error{
            print("\(error.localizedDescription)")
        }
    }
}

extension CELocationManager: CLLocationManagerDelegate {
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        let userLocation:CLLocation = locations[0] as CLLocation
        locationCounter = (locationCounter ?? 0)  + 1;
        
        let lett = userLocation.coordinate.latitude
        let long = userLocation.coordinate.longitude
        
        altitude = userLocation.altitude
        latitude = lett
        longitude = long
        if locationCounter==10 {
            setLatlong()
            print(" latitude\(userLocation.coordinate.latitude)")
            print("\(userLocation.coordinate.longitude)")
            print("Altitude\(altitude ?? 00)")
        }
        print(" latitude\(userLocation.coordinate.latitude)")
        print("\(userLocation.coordinate.longitude)")
        print("Altitude\(altitude ?? 00)")
        setLatlong()
        manager.stopUpdatingLocation()
    }
    
    func locationManager(manager: CLLocationManager!, didUpdateToLocation newLocation: CLLocation!, fromLocation oldLocation: CLLocation!) {
        let alt = newLocation.altitude
        print("\(alt)")
       manager.stopUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error)
    {
        locationManager.stopUpdatingLocation()
        locationManager.delegate = nil
        print("\(error.localizedDescription)")
    }
}

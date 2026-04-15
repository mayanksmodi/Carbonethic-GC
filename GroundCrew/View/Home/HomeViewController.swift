
import UIKit
import OSLog

class HomeViewController: UIViewController {
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
            return .lightContent
        }
    private var locationManager:CELocationManager?
    private var latitude : String?
    private var longitude : String?
    private var altitude : String?
    private var lookupController:LookupController?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getHomeViewController()!)
    
    private var plotControllerModelResponse :PlotControllModelResponse?
    private var plotController:PlotController?
    var plotResponseData = [PlotResponseData]()
    var arrFilterplotResponseData = [PlotResponseData]()
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        locationManager = CELocationManager()
        lookupController = LookupController()
        plotController = PlotController()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        do{
            plotController?.delegate = self
            locationManager?.getUserCurrentLocationCordinates()
        }catch{
          return
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
        locationManager?.delegate = self
    }
    
    @IBAction func btnAddtreeAction(_ sender: Any) {
        navigateToInboxView()
    }
    @IBAction func btn_syncFormAction(_ sender: Any) {
        do{
            guard Connectivity().isInternetAvailable else {
                showAlert(with: Connectivity().networkError.localizedDescription)
                return
            }
            try lookupController?.getLookUpDataFromAPI()
            self.showLoader()
            try plotController?.getRemotePlots()
            self.showLoader()
        }catch{
          return
        }
    }
    private func navigateToInboxView() {
            let inboxViewController: InboxViewController = UIStoryboard(name: Storyboard.InboxView.rawValue, bundle: nil).controller()
            self.navigationController?.pushViewController(inboxViewController, animated: true)
        
    }
    
    @IBAction func btnViewPlotAction(_ sender: Any) {
        navigateToSavedFormView()
    }
    
    private func navigateToSavedFormView() {
        let savedFormViewController: SavedFormViewController = UIStoryboard(name: Storyboard.SavedFormView.rawValue, bundle: nil).controller()
        self.navigationController?.pushViewController(savedFormViewController, animated: true)
    }
    
    func getLongitude()throws->String?{
       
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
    func getLatitude()throws->String?{
        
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
    func setLongitude(longitude:String?)throws{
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
    func setLatitude(latitude:String?)throws{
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
    func getAltitude()throws->String?{
            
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
        
        func setAltitude(altitude:String?)throws{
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
}

extension HomeViewController : CEUserLocationDelegate
{
    
    func getLatitudeLongitude(latitude: Double?, longitude: Double?, altitude: Double?) throws {
            do{
                let letitudeString:String = String(latitude!)
                let longitudeString:String = String(longitude!)
                let altitudeString:String = String(altitude!)
                try setLatitude(latitude: letitudeString)
                try setLongitude(longitude: longitudeString)
                try setAltitude(altitude: altitudeString)
            }catch ResultType.error(let errorString){
                showAlert(title:Constants.getErrorAlertTitle()!, message: errorString, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                throw ResultType.error(errorString)
               
            }
        }
}
extension HomeViewController : PlotControllerDelegate
{
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?) throws {
        debugPrint("rest")
        showAlert(title:Constants.getSuccessAlertTitle()!, message: ServiceMessage.getFormsSyncedMessage(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        self.hideLoader()
//        showAlert(title:Constants.getSuccessAlertTitle()!, message: plotListResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
    }
    
    func didReceivePlotListResponse(plotListResponse: ApiResource<Any>?)throws {
        if plotListResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            do{
                if let model = plotListResponse?.data{
//                    try setPlotControllerModelResponse(plotControllerModelResponse: (model as! PlotControllModelResponse))
//                    let plotControllModelResponse = try getPlotControllerModelResponse()
//                    self.plotResponseData = plotControllModelResponse.data!
//                    arrFilterplotResponseData = self.plotResponseData
//                    tableView_PlotList.reloadData()
                }else{
                    showAlert(title:Constants.getErrorAlertTitle()!, message: plotListResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                }
            }catch{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
            
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: plotListResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }

}

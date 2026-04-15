import UIKit
import OSLog

class SavedFormViewController: UIViewController {
    
    @IBOutlet weak var searchBar_PlotList: UISearchBar!
    @IBOutlet weak var tableView_PlotList: UITableView!
    @IBOutlet weak var btn_UploadAll: UIButton!
    @IBOutlet weak var lbl_NoRecordFound: UILabel!
    
    private var plotControllerModelResponse :PlotControllModelResponse?
    private var plotViewModelRequest :PlotViewModelRequest?
    private var plotController:PlotController?
    var plotResponseData:[PlotResponseData]?
    var arrFilterplotResponseData = [PlotResponseData]()
    var localPlotId = Int()
    var externalPlotId = Int()
    let logger = Logger(subsystem:Constants.getAppName()!, category: ClassName.getPlotController()!)
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        plotController = PlotController()
    }
    
    //MARK: - ViewController LifeCycle Method.
    override func viewDidLoad() {//API.
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateResourceSync(notification:)), name: Notification.Name(API.updateplotsSyncInfo), object: nil)
        plotController?.delegate = self
        do{
            try plotController?.getPlots()
        }catch{
          return
        }
        searchBar_PlotList.delegate = self
        tableView_PlotList.delegate = self
        tableView_PlotList.dataSource = self
        tableView_PlotList.reloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
    }
   
    @objc func updateResourceSync(notification: Notification) {
        do{
            try plotController?.getPlots()
        }catch{
          return
        }
    }
    
    func setPlotRequestModel(plotResponseData:PlotResponseData?)throws{
        do{
            plotViewModelRequest = PlotViewModelRequest()

            try plotViewModelRequest?.setId(id: plotResponseData?.id)
            try plotViewModelRequest?.setprojectId(projectId: plotResponseData?.projectId)
            try plotViewModelRequest?.setlandscapeUnit(landscapeUnit: plotResponseData?.landscapeUnit)
            try plotViewModelRequest?.setpolygonId(polygonId: plotResponseData?.polygonId)
            try plotViewModelRequest?.setexternalPlotId(externalPlotId: plotResponseData?.externalPlotId)
            try plotViewModelRequest?.setobjectId(objectId: plotResponseData?.objectId)
            try plotViewModelRequest?.setexternalCsuId(externalCsuId: plotResponseData?.externalCsuId)
            try plotViewModelRequest?.setcustomerId(customerId: plotResponseData?.customerId)
            try plotViewModelRequest?.setprojectYear(projectYear: plotResponseData?.projectYear)
            try plotViewModelRequest?.setplotNo(plotNo: plotResponseData?.plotNo)
            try plotViewModelRequest?.setplotName(plotName: plotResponseData?.plotName)
            try plotViewModelRequest?.setshape(shape: plotResponseData?.shape)
            try plotViewModelRequest?.setstatus(status: plotResponseData?.status)
            try plotViewModelRequest?.setstatusId(statusId: plotResponseData?.statusId)
            try plotViewModelRequest?.setlatitudeDd(latitudeDd: plotResponseData?.latitudeDd)
            try plotViewModelRequest?.setlongitudeDd(longitudeDd: plotResponseData?.longitudeDd)
            try plotViewModelRequest?.setinsurance(insurance: plotResponseData?.insurance)
            try plotViewModelRequest?.setecoType(ecoType: plotResponseData?.ecoType)
            try plotViewModelRequest?.setallowanceRemoval(allowanceRemoval: plotResponseData?.allowanceRemoval)
            try plotViewModelRequest?.setfiz(fiz: plotResponseData?.fiz)
            try plotViewModelRequest?.setgridSize(gridSize: plotResponseData?.gridSize)
            try plotViewModelRequest?.setl1PlotRadius(l1PlotRadius: plotResponseData?.l1PlotRadius)
            try plotViewModelRequest?.setl3PlotRadius(l3PlotRadius: plotResponseData?.l3PlotRadius)
            try plotViewModelRequest?.setl4PlotRadius(l4PlotRadius: plotResponseData?.l4PlotRadius)
            try plotViewModelRequest?.setplotHeight(plotHeight: plotResponseData?.plotHeight)
            try plotViewModelRequest?.setsiteIndexTreeAge(siteIndexTreeAge: plotResponseData?.siteIndexTreeAge)
            try plotViewModelRequest?.setsiteIndexTreeNo(siteIndexTreeNo: plotResponseData?.siteIndexTreeNo)
            try plotViewModelRequest?.setelevation(elevation: plotResponseData?.elevation)
            try plotViewModelRequest?.setutmEasting(utmEasting: plotResponseData?.utmEasting)
            try plotViewModelRequest?.setutmNorthing(utmNorthing: plotResponseData?.utmNorthing)
            try plotViewModelRequest?.setutmZone(utmZone: plotResponseData?.utmZone)
            try plotViewModelRequest?.setalbersEasting(albersEasting: plotResponseData?.albersEasting)
            try plotViewModelRequest?.setalbersNorthing(albersNorthing: plotResponseData?.albersNorthing)
            try plotViewModelRequest?.setphoto1(photo1: plotResponseData?.photo1)
            try plotViewModelRequest?.setphoto2(photo2: plotResponseData?.photo2)
            try plotViewModelRequest?.setotherSurveyor(otherSurveyor: plotResponseData?.otherSurveyor)
            try plotViewModelRequest?.setsurveyDate(surveyDate: plotResponseData?.surveyDate)
            try plotViewModelRequest?.setnewLatitude(newLatitude: plotResponseData?.newLatitude)
            try plotViewModelRequest?.setnewLongitude(newLongitude: plotResponseData?.newLongitude)
            try plotViewModelRequest?.settreeCount(treeCount: plotResponseData?.treeCount)
            try plotViewModelRequest?.setlidarTargetPlot(lidarTargetPlot: plotResponseData?.lidarTargetPlot)
            try plotViewModelRequest?.setgcpName(gcpName: plotResponseData?.gcpName)
            try plotViewModelRequest?.settargetHeight(targetHeight: plotResponseData?.targetHeight)
            try plotViewModelRequest?.setheight(height: plotResponseData?.height)
            try plotViewModelRequest?.settargetLatitude(targetLatitude: plotResponseData?.targetLatitude)
            try plotViewModelRequest?.settargetLongitude(targetLongitude: plotResponseData?.targetLongitude)
            try plotViewModelRequest?.settargetElevation(targetElevation: plotResponseData?.targetElevation)
            try plotViewModelRequest?.setversion(version: plotResponseData?.version)
            try plotViewModelRequest?.setsamplingDate(samplingDate: plotResponseData?.samplingDate)
            try plotViewModelRequest?.setisActive(isActive: plotResponseData?.isActive)
            try plotViewModelRequest?.setcreatedAt(createdAt: plotResponseData?.createdAt)
            try plotViewModelRequest?.setupdatedAt(updatedAt: plotResponseData?.updatedAt)
            try plotViewModelRequest?.setdeletedAt(deletedAt: plotResponseData?.deletedAt)
            try plotViewModelRequest?.setplotSource(plotSource: plotResponseData?.plotSource)
            try plotViewModelRequest?.setcontractor(contractor: plotResponseData?.contractor)
            try plotViewModelRequest?.setsurveyor(surveyor: plotResponseData?.surveyor)
            try plotViewModelRequest?.setrelocated(relocated: plotResponseData?.relocated)
            try plotViewModelRequest?.setisSavedPlot(isSavedPlot: plotResponseData?.isSavedPlot)
        
        }catch ResultType.error(let errorString){
            logger.error("\(errorString!)")
            throw ResultType.error(errorString)
        }
    }
    
    @objc func sendRequestForAPI(sender: UIButton) {
        do {
            guard Connectivity().isInternetAvailable else {
                showAlert(with: Connectivity().networkError.localizedDescription)
                return
            }
            let responseData = arrFilterplotResponseData[sender.tag]
            try? self.setPlotRequestModel(plotResponseData: responseData)
            localPlotId = (plotViewModelRequest?.id)!
            externalPlotId = (plotViewModelRequest?.externalPlotId)!
            self.showLoader()
            try plotController?.postRemotePlots(plotViewModelRequest:plotViewModelRequest!)
        }catch {
        }
    }
        
    //MARK: - Upload All Button Action Method.
    @IBAction func btnUploadAllAction(_ sender: Any) {
        
        do {
            guard Connectivity().isInternetAvailable else {
                showAlert(with: Connectivity().networkError.localizedDescription)
                return
            }
            if arrFilterplotResponseData.count>0{
                var plotViewModelRequestArray = [PlotViewModelRequest]()
                if arrFilterplotResponseData.count > 2 {
                        
                        for i in 0..<2{
                            let responseData = arrFilterplotResponseData[i]
                            try? self.setPlotRequestModel(plotResponseData: responseData)
                            plotViewModelRequestArray.append(plotViewModelRequest!)
                        }
                        self.showLoader()
                        try plotController?.postAllSavedPlots(plotViewModelRequest:plotViewModelRequestArray)
 
                    
                }else{
                    for i in 0..<arrFilterplotResponseData.count{
                        let responseData = arrFilterplotResponseData[i]
                        try? self.setPlotRequestModel(plotResponseData: responseData)
                        plotViewModelRequestArray.append(plotViewModelRequest!)
                    }
                    self.showLoader()
                    try plotController?.postAllSavedPlots(plotViewModelRequest:plotViewModelRequestArray)
                }
            }else{
                
            }
        }catch {
        }
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
   
    func setPlotControllModelResponse(plotResponseData: [PlotResponseData]?)throws{
        
        do{
            if plotResponseData != nil {
                self.plotResponseData = plotResponseData!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getPlotControllModelResponse()throws -> [PlotResponseData]?{
        do{
            if self.plotResponseData != nil {
                return self.plotResponseData
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
        
    }
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}

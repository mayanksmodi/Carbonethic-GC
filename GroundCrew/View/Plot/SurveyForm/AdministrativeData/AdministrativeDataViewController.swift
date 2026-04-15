
import UIKit

class AdministrativeDataViewController: UIViewController {
    @IBOutlet weak var txtField_ProjectID: UITextField! {
        didSet {
            txtField_ProjectID.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_LandscapeUnit: UITextField! {
        didSet {
            txtField_LandscapeUnit.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_ProjectYear: UITextField! {
        didSet {
            txtField_ProjectYear.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_PolygonID: UITextField! {
        didSet {
            txtField_PolygonID.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_GridType: UITextField! {
        didSet {
            txtField_GridType.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_GridSize: UITextField! {
        didSet {
            txtField_GridSize.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_BECZone: UITextField! {
        didSet {
            txtField_BECZone.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_ForestInventoryZone: UITextField! {
        didSet {
            txtField_ForestInventoryZone.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_LatitudeDecimalDegrees: UITextField! {
        didSet {
            txtField_LatitudeDecimalDegrees.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_LongitudeDecimalDegrees: UITextField! {
        didSet {
            txtField_LongitudeDecimalDegrees.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_UTMZone: UITextField! {
        didSet {
            txtField_UTMZone.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_UTMEasting: UITextField! {
        didSet {
            txtField_UTMEasting.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_UTMNorthing: UITextField! {
        didSet {
            txtField_UTMNorthing.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_AlbersEasting: UITextField! {
        didSet {
            txtField_AlbersEasting.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_AlbersNorthing: UITextField! {
        didSet {
            txtField_AlbersNorthing.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_Elevation: UITextField! {
        didSet {
            txtField_Elevation.setCEPlaceholderFontAndColor()
        }
    }
    private var lookupController: LookupController?
    private var apiResource:ApiResource<Any>?
    var lookupResponseData:[LookupResponseData]?
    var plotResponseData: PlotResponseData?
    var objRequestModelplotResponseData = PlotResponseData()
    var iscomefrom : String?
    var isInboxSave = false
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        lookupController = LookupController()
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        lookupController?.delegate = self
        setuptextfield()
        try? lookupController?.getLookUpData()
        txtField_ProjectYear.addInputViewDatePicker(target: self, selector: #selector(doneButtonPressed))
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateInboxSave(notification:)), name: Notification.Name(API.updateInboxSave), object: nil)
    }
    @objc func updateInboxSave(notification: Notification) {
        self.isInboxSave = true
    }
    func setuptextfield(){
        self.txtField_ProjectID.isUserInteractionEnabled = false
        self.txtField_LandscapeUnit.isUserInteractionEnabled = false
        self.txtField_ProjectYear.isUserInteractionEnabled = false
        self.txtField_PolygonID.isUserInteractionEnabled = false
        self.txtField_GridType.isUserInteractionEnabled = false
        self.txtField_GridSize.isUserInteractionEnabled = false
        self.txtField_BECZone.isUserInteractionEnabled = false
        self.txtField_ForestInventoryZone.isUserInteractionEnabled = false
        
        self.txtField_LatitudeDecimalDegrees.isUserInteractionEnabled = false
        self.txtField_LongitudeDecimalDegrees.isUserInteractionEnabled = false
        self.txtField_UTMZone.isUserInteractionEnabled = false
        self.txtField_UTMEasting.isUserInteractionEnabled = false
        self.txtField_UTMNorthing.isUserInteractionEnabled = false
        self.txtField_AlbersEasting.isUserInteractionEnabled = false
        self.txtField_AlbersNorthing.isUserInteractionEnabled = false
        self.txtField_Elevation.isUserInteractionEnabled = false
        
        self.txtField_ProjectID.text = plotResponseData?.projectId
        self.txtField_LandscapeUnit.text = plotResponseData?.landscapeUnit
        
        if (plotResponseData?.projectYear)?.isBlank == false {
            let datevalue = convertDateFormatFromOneFormatToOther(date: (plotResponseData?.projectYear)!,currentFormat: AppSetting.getServerDateFormate(),reqFormat : AppSetting.getRequestDateFormate())
            self.txtField_ProjectYear.text = "\(datevalue)"
        }
        
        self.txtField_PolygonID.text = "\(plotResponseData?.polygonId ?? 0)"
        self.txtField_GridType.text = plotResponseData?.gridType
        self.txtField_GridSize.text = "\(plotResponseData?.gridSize ?? 0)"
        self.txtField_BECZone.text = plotResponseData?.ecoType
        self.txtField_ForestInventoryZone.text = plotResponseData?.fiz
        self.txtField_LatitudeDecimalDegrees.text = "\(plotResponseData?.latitudeDd ?? 0.0)"
        self.txtField_LongitudeDecimalDegrees.text = "\(plotResponseData?.longitudeDd ?? 0.0)"
        self.txtField_UTMZone.text = "\(plotResponseData?.utmZone ?? 0)"
        self.txtField_UTMEasting.text = "\(plotResponseData?.utmEasting ?? 0.0)"
        self.txtField_UTMNorthing.text = "\(plotResponseData?.utmNorthing ?? 0.0)"
        self.txtField_AlbersEasting.text = "\(plotResponseData?.albersEasting ?? 0.0)"
        self.txtField_AlbersNorthing.text = "\(plotResponseData?.albersNorthing ?? 0.0)"
        self.txtField_Elevation.text = "\(plotResponseData?.elevation ?? 0.0)"
        
        objRequestModelplotResponseData.id = plotResponseData?.id
        objRequestModelplotResponseData.projectId = plotResponseData?.projectId
        objRequestModelplotResponseData.landscapeUnit = plotResponseData?.landscapeUnit
        objRequestModelplotResponseData.projectYear = plotResponseData?.projectYear
        objRequestModelplotResponseData.polygonId = plotResponseData?.polygonId
        objRequestModelplotResponseData.gridType = plotResponseData?.gridType
        objRequestModelplotResponseData.gridSize = plotResponseData?.gridSize
        objRequestModelplotResponseData.ecoType = plotResponseData?.ecoType //self.txtField_BECZone
        objRequestModelplotResponseData.fiz = plotResponseData?.fiz
        objRequestModelplotResponseData.latitudeDd = plotResponseData?.latitudeDd
        objRequestModelplotResponseData.longitudeDd = plotResponseData?.longitudeDd
        objRequestModelplotResponseData.utmZone = plotResponseData?.utmZone
        objRequestModelplotResponseData.utmEasting = plotResponseData?.utmEasting
        objRequestModelplotResponseData.utmNorthing = plotResponseData?.utmNorthing
        objRequestModelplotResponseData.albersEasting = plotResponseData?.albersEasting
        objRequestModelplotResponseData.albersNorthing = plotResponseData?.albersNorthing
        objRequestModelplotResponseData.elevation = plotResponseData?.elevation
    }
    func setLookupResponseData(lookupResponseData: [LookupResponseData]?)throws{
        do{
            if lookupResponseData != nil {
                self.lookupResponseData = lookupResponseData
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getLookupResponseData()throws -> [LookupResponseData]?{
        do{
            if self.lookupResponseData != nil {
                return self.lookupResponseData!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
    }
    //MARK: - Save & Next Button Action Method.
    @IBAction func saveAndNextBtnAction(){
        let plotDetialViewController: PlotDetialViewController = UIStoryboard(name: Storyboard.SurveyForm.rawValue, bundle: nil).controller()
        plotDetialViewController.lookupResponseData = lookupResponseData
        plotDetialViewController.objRequestModelplotResponseData = self.objRequestModelplotResponseData
        plotDetialViewController.plotResponseData = self.plotResponseData
        plotDetialViewController.iscomefrom = iscomefrom
        plotDetialViewController.isInboxSave = isInboxSave
        self.navigationController?.pushViewController(plotDetialViewController, animated: true)
        
        
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc func doneButtonPressed() {
        if let  datePicker = self.txtField_ProjectYear.inputView as? UIDatePicker {
            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .medium
            self.txtField_ProjectYear.text = dateFormatter.string(from: datePicker.date)
        }
        self.txtField_ProjectYear.resignFirstResponder()
    }
}

func convertDateFormatFromOneFormatToOther(date: String,currentFormat: String,reqFormat : String) -> String
{
    if date.isBlank==false {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = currentFormat
        let date = dateFormatter.date(from: date)
        dateFormatter.dateFormat = reqFormat
        return  dateFormatter.string(from: date!)
    }else{
        return  ""
    }
    
    
}

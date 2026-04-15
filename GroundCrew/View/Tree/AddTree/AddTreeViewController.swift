
import UIKit
import MediaPlayer
import SystemConfiguration
import CloudKit
import OSLog

class AddTreeViewController: UIViewController {
    
    @IBOutlet weak var lbl_title: UILabel!
    @IBOutlet weak var txtField_treeID: UITextField!{
        didSet {
            txtField_treeID.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var treeIDErrorLabel: UILabel!
    @IBOutlet weak var txtField_layer: UITextField!{
        didSet {
            txtField_layer.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var layerErrorLabel: UILabel!
    @IBOutlet weak var txtField_species: UITextField!{
        didSet {
            txtField_species.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var speciesErrorLabel: UILabel!
    @IBOutlet weak var txtField_siteIndex: UITextField!{
        didSet {
            txtField_siteIndex.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var siteIndexErrorLabel: UILabel!
    @IBOutlet weak var txtField_treeX: UITextField!{
        didSet {
            txtField_treeX.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var treeXErrorLabel: UILabel!
    @IBOutlet weak var txtField_treeY: UITextField!{
        didSet {
            txtField_treeY.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var treeYErrorLabel: UILabel!
    @IBOutlet weak var txtField_treeZ: UITextField!{
        didSet {
            txtField_treeZ.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var treeZErrorLabel: UILabel!
    @IBOutlet weak var txtField_treeHeight: UITextField!{
        didSet {
            txtField_treeHeight.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var treeHeightErrorLabel: UILabel!
    @IBOutlet weak var txtField_DBH: UITextField!{
        didSet {
            txtField_DBH.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var DBHErrorLabel: UILabel!
    @IBOutlet weak var txtField_age: UITextField!{
        didSet {
            txtField_age.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var ageErrorLabel: UILabel!
    @IBOutlet weak var txtField_notes: UITextField!{
        didSet {
            txtField_notes.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var notesErrorLabel: UILabel!
    @IBOutlet weak var scrollView: UIScrollView!
    
    @IBOutlet weak var view_treeLayer: UIView!
    @IBOutlet weak var view_treeSpecies: UIView!
    @IBOutlet weak var view_treeSiteIndex: UIView!
    
    let pickerView = ToolbarPickerView()
    var primaryKey = Constants.getIntialPrimaryKey()!
    var arrImages: [UIImage] = []
    var isImageActionsheet = true
    var arrVideos: [URL] = []
    var isVideoSelected = false
    var isComeFromEdit = false
    var plotControllerModelResponse :PlotControllModelResponse?
    var plotId = Int64()
    var plotResponseData = [PlotResponseData]()
    var lookupResponseData:[LookupResponseData]?
    var arrSpecies:[LookupResponseData] = []
    var arrTreeLayer:[LookupResponseData] = []
    var arrSiteIndexTree:[LookupResponseData] = []
    var pickerType:Int?
    var layerId = Int()
    var speciesId = Int()
    var siteIndextreeId = Int()
//    private var latitude : String?
//    private var longitude : String?
    var iscomefrom : String?
    private var locationManager:CELocationManager?
    var lattitude = Double()
    var longitude = Double()
    var altitude = Double()
    
    private var treeController: TreeController?
    var treeControllerModelResponse:TreeControllerModelResponse?
    private var treeViewModelRequest:TreeViewModelRequest?
    private var plotController:PlotController?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getTreeViewController()!)

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        treeController = TreeController()
        plotController = PlotController()
        treeViewModelRequest = TreeViewModelRequest()
        locationManager = CELocationManager()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        locationManager?.delegate = self
        addGesturesOnOutlets()
        arrSpecies = lookupResponseData!.filter { $0.categoryId == AppSetting.getSpecies() }
        arrTreeLayer = lookupResponseData!.filter { $0.categoryId == AppSetting.getTreeLayer() }
        arrSiteIndexTree = lookupResponseData!.filter { $0.categoryId == AppSetting.getSiteIndexTree() }
        self.lbl_title.text = ClassName.getAddNewTree()
        self.txtField_layer.tintColor = .clear
        self.txtField_species.tintColor = .clear
        self.txtField_siteIndex.tintColor = .clear
        treeController?.delegate = self
        if isComeFromEdit == true{
            self.lbl_title.text = ClassName.getEditTree()
            do{
                EditPickerviewSetup()
                primaryKey = (treeControllerModelResponse?.id)!
                
                self.txtField_treeID.text = "\(try getTreeControllerModelResponse()?.id ?? AppSetting.getIntZero())"
                
                if try getTreeControllerModelResponse()?.treeX == AppSetting.getdoubleZero(){
                    self.txtField_treeX.text = ""
                }else{
                    self.txtField_treeX.text = "\(try getTreeControllerModelResponse()?.treeX ?? AppSetting.getdoubleZero())"

                }
                if try getTreeControllerModelResponse()?.treeY == AppSetting.getdoubleZero(){
                    self.txtField_treeY.text = ""
                }else{
                    self.txtField_treeY.text = "\(try getTreeControllerModelResponse()?.treeY ?? AppSetting.getdoubleZero())"

                }
                if try getTreeControllerModelResponse()?.treeZ == AppSetting.getdoubleZero(){
                    self.txtField_treeZ.text = ""
                }else{
                    self.txtField_treeZ.text = "\(try getTreeControllerModelResponse()?.treeZ ?? AppSetting.getdoubleZero())"

                }
                if try getTreeControllerModelResponse()?.treeHeight == AppSetting.getdoubleZero(){
                    self.txtField_treeHeight.text = ""
                }else{
                    self.txtField_treeHeight.text = "\(try getTreeControllerModelResponse()?.treeHeight ?? AppSetting.getdoubleZero())"
                }
                if try getTreeControllerModelResponse()?.diameterDbh == AppSetting.getdoubleZero(){
                    self.txtField_DBH.text = ""
                }else{
                    self.txtField_DBH.text = "\(try getTreeControllerModelResponse()?.diameterDbh ?? AppSetting.getdoubleZero())"
                }
                if try getTreeControllerModelResponse()?.age == AppSetting.getIntZero(){
                    self.txtField_age.text = ""
                }else{
                    self.txtField_age.text = "\(try getTreeControllerModelResponse()?.age ?? AppSetting.getIntZero())"
                }
                self.txtField_notes.text = "\(try getTreeControllerModelResponse()?.notes ?? AppSetting.getBlankStringValue())"
                
            }catch{
              return
            }
        }else{
           // self.txtField_treeID.text = "\(primaryKey)"
            self.txtField_treeID.text = ""
            PickerviewSetup()
            do{
                try plotController?.getPlots()
               // try setLatLongOnField()
            }catch{
              return
            }
        }
        
    }
    
    //MARK: - Pickerview setup Method.
        func PickerviewSetup(){
            
            self.txtField_layer.inputView = self.pickerView
            self.txtField_layer.inputAccessoryView = self.pickerView.toolbar
            self.txtField_species.inputView = self.pickerView
            self.txtField_species.inputAccessoryView = self.pickerView.toolbar
            self.txtField_siteIndex.inputView = self.pickerView
            self.txtField_siteIndex.inputAccessoryView = self.pickerView.toolbar
            
            self.txtField_layer.text = self.arrTreeLayer[0].value
            self.txtField_species.text = self.arrSpecies[0].value
            self.txtField_siteIndex.text = self.arrSiteIndexTree[0].value
            
            layerId = self.arrTreeLayer[0].id!
            speciesId = self.arrSpecies[0].id!
            siteIndextreeId = self.arrSiteIndexTree[0].id!
            
            self.pickerView.dataSource = self
            self.pickerView.delegate = self
            self.pickerView.toolbarDelegate = self
            
            self.pickerView.reloadAllComponents()
        }
    
    func intialPickerValue(){
        self.txtField_layer.text = self.arrTreeLayer[0].value
        self.txtField_species.text = self.arrSpecies[0].value
        self.txtField_siteIndex.text = self.arrSiteIndexTree[0].value
    }
    
    //MARK: - Pickerview setup Method.
        func EditPickerviewSetup(){
            
            self.txtField_layer.inputView = self.pickerView
            self.txtField_layer.inputAccessoryView = self.pickerView.toolbar
            self.txtField_species.inputView = self.pickerView
            self.txtField_species.inputAccessoryView = self.pickerView.toolbar
            self.txtField_siteIndex.inputView = self.pickerView
            self.txtField_siteIndex.inputAccessoryView = self.pickerView.toolbar
            
            self.txtField_layer.text = self.arrTreeLayer[0].value
            self.txtField_species.text = self.arrSpecies[0].value
            self.txtField_siteIndex.text = self.arrSiteIndexTree[0].value
            do{
                for i in 0..<self.arrTreeLayer.count{
                    if arrTreeLayer[i].id! == (try! getTreeControllerModelResponse()?.layer)!{
                        self.txtField_layer.text = self.arrTreeLayer[i].value
                        layerId = self.arrTreeLayer[i].id!
                    }
                }
                for i in 0..<self.arrSpecies.count{
                    if arrSpecies[i].id! == (try! getTreeControllerModelResponse()?.species)!{
                        self.txtField_species.text = self.arrSpecies[i].value
                        speciesId = self.arrSpecies[i].id!
                    }
                }
                for i in 0..<self.arrSiteIndexTree.count{
                    if arrSiteIndexTree[i].id! == (try! getTreeControllerModelResponse()?.siteIndex)!{
                        self.txtField_siteIndex.text = self.arrSiteIndexTree[i].value
                        siteIndextreeId = self.arrSiteIndexTree[i].id!
                    }
                }
            }catch{
                return
            }
            self.pickerView.dataSource = self
            self.pickerView.delegate = self
            self.pickerView.toolbarDelegate = self
            
            self.pickerView.reloadAllComponents()
        }
    //MARK: - Save Button Action Method.
    @IBAction func saveBtnAction(){
        self.view.endEditing(true)
        do{
            try setTreeRequestModel()
            if isComeFromEdit == true{
                primaryKey =  try getTreeControllerModelResponse()!.id ?? 0
               try doUpdate()
            }else{
               try doSave()
            }
        }catch {
            logger.error("\(error.localizedDescription)")
        }
    }
    
    @IBAction func btn_LayerAction(_ sender: Any) {
        self.txtField_layer.becomeFirstResponder()
    }
    
    @IBAction func btn_SpeciesAction(_ sender: Any) {
        self.txtField_species.becomeFirstResponder()
    }
    @IBAction func btn_SiteIndexTreeAction(_ sender: Any) {
        self.txtField_siteIndex.becomeFirstResponder()
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnTreeCoordinateAction(_ sender: Any) {
        locationManager?.getUserCurrentLocationCordinates()
    }
    
    //MARK: - touchesBegan Method.
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    func getTreeViewModelRequest()throws-> TreeViewModelRequest?{
        do{
            if treeViewModelRequest != nil {
                return self.treeViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
        }
       
    }
    func setTreeViewModelRequest(treeViewModelRequest:TreeViewModelRequest?)throws{
        
        do{
            if treeViewModelRequest != nil {
                self.treeViewModelRequest = treeViewModelRequest
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setTreeRequestModel()throws{
        do{
            treeViewModelRequest = TreeViewModelRequest()
            try treeViewModelRequest?.setId(id: Int64(txtField_treeID.text!))
            try treeViewModelRequest?.setLayer(layer: Int64(layerId))
            try treeViewModelRequest?.setSpecies(species: Int64(speciesId))
            try treeViewModelRequest?.setSiteIndex(siteIndex: Int64(siteIndextreeId))
            try treeViewModelRequest?.setTreeX(treeX: Double(txtField_treeX.text!))
            try treeViewModelRequest?.setTreeY(treeY: Double(txtField_treeY.text!))
            try treeViewModelRequest?.setTreeZ(treeZ: Double(txtField_treeZ.text!))
            try treeViewModelRequest?.setTreeHeight(treeHeight: Double(txtField_treeHeight.text!))
            try treeViewModelRequest?.setDiameterDbh(diameterDbh: Double(txtField_DBH.text!))
            try treeViewModelRequest?.setAge(age: Int64(txtField_age.text!))
            try treeViewModelRequest?.setNotes(notes: txtField_notes.text)
            try treeViewModelRequest!.setExternalTreeId(externalTreeId:Int64(txtField_treeID.text!))//primaryKey)//it should be unique

//TODO: set default values which are not available right now may be need to change in future
            try treeViewModelRequest!.setPlotId(plotId: self.plotId)
            try treeViewModelRequest!.setObjectId(objectId: AppSetting.getIntZero())
            try treeViewModelRequest!.setExternalCsuId(externalCsuId: AppSetting.getBlankStringValue())
            try treeViewModelRequest!.setCustomerId(customerId: AppSetting.getIntZero())
            try treeViewModelRequest!.setAnnualCarbonSeq(annualCarbonSeq:AppSetting.getdoubleZero())
            try treeViewModelRequest!.setBarkBiomass(barkBiomass:AppSetting.getdoubleZero())
            try treeViewModelRequest!.setBranchBiomass(branchBiomass: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setDeadTimberVolume(deadTimberVolume: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setEcoType(ecoType: AppSetting.getBlankStringValue())
            try treeViewModelRequest!.setFoliageBiomass(foliageBiomass:AppSetting.getdoubleZero())
            try treeViewModelRequest!.setLifeTimeCarbonSeq(lifeTimeCarbonSeq:AppSetting.getdoubleZero())
            try treeViewModelRequest!.setLiveTimberVolume(liveTimberVolume:AppSetting.getdoubleZero())
            try treeViewModelRequest!.setTotalBiomass(totalBiomass:AppSetting.getdoubleZero())
            try treeViewModelRequest!.setWholeStemBiomass(wholeStemBiomass: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setAgeCorrected(ageCorrected:AppSetting.getIntZero())
            try treeViewModelRequest!.setAgeCounted(ageCounted:AppSetting.getIntZero())
            try treeViewModelRequest!.setCarbonSequestration(carbonSequestration: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setCarbonSequestrationRate(carbonSequestrationRate: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setCwdBottomDiameter(cwdBottomDiameter: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setCwdTopDiameter(cwdTopDiameter: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setTreeLocationLatitude(treeLocationLatitude: AppSetting.getdoubleZero())
            try treeViewModelRequest!.setTreeLocationLongitude(treeLocationLongitude: AppSetting.getdoubleZero())
    
        }catch ResultType.error(let errorString){
            logger.error("\(errorString!)")
            throw ResultType.error(errorString)
        }
    }
    
    //MARK: - Save data and get data function of database.
    func doSave()throws{
        do{
            try treeViewModelRequest!.setId(id: primaryKey)
            try setTreeViewModelRequest(treeViewModelRequest: treeViewModelRequest)
            try treeController?.setTreeViewModelRequest(treeViewModelRequest: getTreeViewModelRequest())
            try treeController?.doSave()
        }catch ResultType.error(let errorString){
            logger.error("\(errorString!)")
            throw ResultType.error(errorString)
        }
    }
    
    func doUpdate()throws{
        do{
            try treeViewModelRequest!.setId(id: primaryKey)
            try treeViewModelRequest!.setUpdatedAt(updatedAt: Date().convertDateToString())
            try setTreeViewModelRequest(treeViewModelRequest: treeViewModelRequest)
            try treeController?.setTreeViewModelRequest(treeViewModelRequest: getTreeViewModelRequest())
            try treeController?.doUpdate()

        }catch ResultType.error(let errorString){
            logger.error("\(errorString!)")
            throw ResultType.error(errorString)
        }
    }
    
   
                                
    func getTreeControllerModelResponse()throws-> TreeControllerModelResponse? {
        do{
            if self.treeControllerModelResponse != nil {
                return self.treeControllerModelResponse!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
    }
    
    func setTreeControllerModelResponse(treeControllerModelResponse:TreeControllerModelResponse?)throws{
        
        do{
            if treeControllerModelResponse != nil {
                self.treeControllerModelResponse = treeControllerModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func addGesturesOnOutlets(){
        let plotSourceGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
        self.view_treeLayer.addGestureRecognizer(plotSourceGesture)
        
        let plotRelocatedGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
        self.view_treeSpecies.addGestureRecognizer(plotRelocatedGesture)
        
        let assignedToGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
        self.view_treeSiteIndex.addGestureRecognizer(assignedToGesture)
        
        
    }
    
    @objc func handleTapGestureOn(sender : UITapGestureRecognizer) {
        let senderView = sender.view
        for subView in senderView!.subviews {
            if subView is UITextField {
                subView.becomeFirstResponder()
                return
            }
        }
    }
}


import UIKit
import MediaPlayer
import SystemConfiguration
import CloudKit
import OSLog

class TreeViewController: UIViewController {
    
    @IBOutlet weak var txtField_plotID: UITextField! {
        didSet {
            txtField_plotID.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var plotIdErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_externaltreeID: UITextField! {
        didSet {
            txtField_externaltreeID.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var externaltreeIDErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_Objectid: UITextField! {
        didSet {
            txtField_Objectid.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var ObjectidErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_externalCsuID: UITextField! {
        didSet {
            txtField_externalCsuID.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var externalCsuIDErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_customerID: UITextField! {
        didSet {
            txtField_customerID.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var customerIDErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_annualCarbonSeq: UITextField! {
        didSet {
            txtField_annualCarbonSeq.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var annualCarbonSeqErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_barkBiomass: UITextField! {
        didSet {
            txtField_barkBiomass.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var barkBiomassErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_branchBiomass: UITextField! {
        didSet {
            txtField_branchBiomass.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var branchBiomassErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_deadTimberVolume: UITextField! {
        didSet {
            txtField_deadTimberVolume.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var deadTimberVolumeErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_ecoType: UITextField! {
        didSet {
            txtField_ecoType.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var ecoTypeErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_foliageBiomass: UITextField! {
        didSet {
            txtField_foliageBiomass.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var foliageBiomassErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_lifeTimecarbonSeq: UITextField! {
        didSet {
            txtField_lifeTimecarbonSeq.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var lifeTimecarbonSeqErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_liveTimberVolume: UITextField! {
        didSet {
            txtField_liveTimberVolume.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var liveTimberVolumeErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_totalBiomass: UITextField! {
        didSet {
            txtField_totalBiomass.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var totalBiomassErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_treeHeight: UITextField! {
        didSet {
            txtField_treeHeight.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var treeHeightErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_wholeStemBiomass: UITextField! {
        didSet {
            txtField_wholeStemBiomass.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var wholeStemBiomassErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_ageCorrected: UITextField! {
        didSet {
            txtField_ageCorrected.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var ageCorrectedErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_ageCounted: UITextField! {
        didSet {
            txtField_ageCounted.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var ageCountedErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_carbonSequestration: UITextField! {
        didSet {
            txtField_carbonSequestration.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var carbonSequestrationErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_carbonSequestrationRate: UITextField! {
        didSet {
            txtField_carbonSequestrationRate.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var carbonSequestrationRateErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_CWDBottomDiameter: UITextField! {
        didSet {
            txtField_CWDBottomDiameter.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var CWDBottomDiameterErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_CWDTopDiameter: UITextField! {
        didSet {
            txtField_CWDTopDiameter.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var CWDTopDiameterErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_DiameterDBH: UITextField! {
        didSet {
            txtField_DiameterDBH.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var DiameterDBHIDErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_Lattitude: UITextField! {
        didSet {
            txtField_Lattitude.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var LattitudeErrorLabel: UILabel!
    
    @IBOutlet weak var txtField_Longitude: UITextField! {
        didSet {
            txtField_Longitude.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var lbl_title: UILabel!
    @IBOutlet weak var LongitudeErrorLabel: UILabel!
    @IBOutlet weak var btn_saveInLocal: CEButton!
    @IBOutlet weak var view_login: UIView!
    @IBOutlet weak var collectionview_image: UICollectionView!
    @IBOutlet weak var collectionview_Video: UICollectionView!
    @IBOutlet weak var collectionview_image_Height: NSLayoutConstraint!
    
    let pickerView = ToolbarPickerView()
    var arrImages: [UIImage] = []
    var isImageActionsheet = true
    var arrVideos: [URL] = []
    var isVideoSelected = false
    var primaryKey = Constants.getIntialPrimaryKey()!
   // var treeData = TreeControllerModelResponse()
    var isComeFromEdit = false
    var plotControllerModelResponse :PlotControllModelResponse?
    var plotResponseData = [PlotResponseData]()
    private var latitude : String?
    private var longitude : String?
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
    }
    //MARK: - ViewController LifeCycle Method.
    override func viewDidLoad() {
        super.viewDidLoad()
        self.lbl_title.text = ClassName.getAddNewTree()
        plotController?.delegate = self
        treeController?.delegate = self
        self.btn_saveInLocal.titleLabel?.font = .systemFont(ofSize: 18.0, weight: .medium)
        if isComeFromEdit == true{
            self.lbl_title.text = ClassName.getEditTree()
            self.btn_saveInLocal.setTitle(Constants.getSaveButtonTitleOnEdit(), for: .normal)
            do{
                txtField_plotID.text! = "\(try getTreeControllerModelResponse()?.plotId ?? AppSetting.getIntZero())"
                txtField_externaltreeID.text! = "\(try getTreeControllerModelResponse()?.externalTreeId ?? AppSetting.getIntZero())"
                txtField_Objectid.text! = "\(try getTreeControllerModelResponse()?.objectId ?? AppSetting.getIntZero())"
                txtField_externalCsuID.text! = try getTreeControllerModelResponse()?.externalCsuId ?? AppSetting.getBlankStringValue()
                txtField_customerID.text! = "\(try getTreeControllerModelResponse()?.customerId ?? AppSetting.getIntZero())"
                txtField_annualCarbonSeq.text! = "\(try getTreeControllerModelResponse()?.annualCarbonSeq ?? AppSetting.getdoubleZero())"
                txtField_barkBiomass.text! = "\(try getTreeControllerModelResponse()?.barkBiomass ?? AppSetting.getdoubleZero())"
                txtField_branchBiomass.text! = "\(try getTreeControllerModelResponse()?.branchBiomass ?? AppSetting.getdoubleZero())"
                txtField_deadTimberVolume.text! = "\(try getTreeControllerModelResponse()?.deadTimberVolume ?? AppSetting.getdoubleZero())"
                txtField_ecoType.text! = try getTreeControllerModelResponse()?.ecoType ?? Constants.getEmptyValue()!
                txtField_foliageBiomass.text! = "\(try getTreeControllerModelResponse()?.foliageBiomass ?? AppSetting.getdoubleZero())"
                txtField_lifeTimecarbonSeq.text! = "\(try getTreeControllerModelResponse()?.lifeTimeCarbonSeq ?? AppSetting.getdoubleZero())"
                txtField_liveTimberVolume.text! = "\(try getTreeControllerModelResponse()?.liveTimberVolume ?? AppSetting.getdoubleZero())"
                txtField_totalBiomass.text! = "\(try getTreeControllerModelResponse()?.totalBiomass ?? AppSetting.getdoubleZero())"
                txtField_treeHeight.text! = "\(try getTreeControllerModelResponse()?.treeHeight ?? AppSetting.getdoubleZero())"
                txtField_wholeStemBiomass.text! = "\(try getTreeControllerModelResponse()?.wholeStemBiomass ?? AppSetting.getdoubleZero())"
                txtField_ageCorrected.text! = "\(try getTreeControllerModelResponse()?.ageCorrected ?? AppSetting.getIntZero())"
                txtField_ageCounted.text! = "\(try getTreeControllerModelResponse()?.ageCounted ?? AppSetting.getIntZero())"
                txtField_carbonSequestration.text! = "\(try getTreeControllerModelResponse()?.carbonSequestration ?? AppSetting.getdoubleZero())"
                txtField_carbonSequestrationRate.text! = "\(try getTreeControllerModelResponse()?.carbonSequestrationRate ?? AppSetting.getdoubleZero())"
                txtField_CWDBottomDiameter.text! = "\(try getTreeControllerModelResponse()?.cwdBottomDiameter ?? AppSetting.getdoubleZero())"
                txtField_CWDTopDiameter.text! = "\(try getTreeControllerModelResponse()?.cwdTopDiameter ?? AppSetting.getdoubleZero())"
                txtField_DiameterDBH.text! = "\(try getTreeControllerModelResponse()?.diameterDbh ?? AppSetting.getdoubleZero())"
//                txtField_Lattitude.text! = "\(try getTreeControllerModelResponse()?.latitude ?? AppSetting.getdoubleZero())"
//                txtField_Longitude.text! = "\(try getTreeControllerModelResponse()?.longitude ?? AppSetting.getdoubleZero())"
                let arrimg = loadImagesFromDocumentDirectory(folderName: try getTreeControllerModelResponse()!.id!)
                
                self.arrImages = arrimg
                updateHeightofImagesCollectionView()
            }catch{
              return
            }
        }else{
            self.btn_saveInLocal.setTitle(Constants.getSaveButtonTitleOnAdd(), for: .normal)
            do{
                try plotController?.getPlots()
                try setLatLongOnField()
            }catch{
              return
            }
        }
    
        [txtField_plotID,txtField_externaltreeID,txtField_Objectid,txtField_externalCsuID,txtField_customerID,txtField_annualCarbonSeq,txtField_barkBiomass,txtField_branchBiomass,txtField_deadTimberVolume,txtField_ecoType,txtField_foliageBiomass,txtField_lifeTimecarbonSeq,txtField_liveTimberVolume]
            .forEach({ $0.addTarget(self, action: #selector(editingChanged), for: .allEvents) })
        
        [txtField_totalBiomass,txtField_treeHeight,txtField_wholeStemBiomass,txtField_ageCorrected,txtField_ageCounted,txtField_carbonSequestration,txtField_carbonSequestrationRate,txtField_CWDBottomDiameter,txtField_CWDTopDiameter,txtField_DiameterDBH,txtField_Lattitude,txtField_Longitude]
            .forEach({ $0.addTarget(self, action: #selector(editingChanged), for: .allEvents) })
        
        collectionview_image.isScrollEnabled = false
        collectionview_image.delegate = self
        collectionview_image.dataSource = self
        collectionview_image.reloadData()
        
        collectionview_Video.delegate = self
        collectionview_Video.dataSource = self
        collectionview_Video.reloadData()
        PickerviewSetup()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
    }
    
    //MARK: - touchesBegan Method.
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    //MARK: - TextField Method.
    @objc func editingChanged(_ textField: UITextField) {
        textFieldValidations()
    }
    
    func textFieldValidations() {
        
        btn_saveInLocal.isSelected = !txtField_plotID.isEmpty() && !txtField_externaltreeID.isEmpty() && !txtField_externalCsuID.isEmpty() && !txtField_ecoType.isEmpty() && !txtField_totalBiomass.isEmpty() && !txtField_treeHeight.isEmpty() && !txtField_ageCounted.isEmpty() && !txtField_carbonSequestrationRate.isEmpty() && !txtField_Lattitude.isEmpty() && !txtField_Longitude.isEmpty() && !arrImages.isEmpty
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
    
    func setLatLongOnField()throws{
        do{
            if latitude != nil && longitude != nil  {
                txtField_Lattitude.text = try getLatitude()!
                txtField_Longitude.text = try getLongitude()!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidLocationRequestMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidLocationRequestMessage()!)
        }
    }
    //MARK: - Pickerview setup Method.
    func PickerviewSetup(){
        self.txtField_plotID.delegate = self
        self.txtField_plotID.inputView = self.pickerView
        self.txtField_plotID.inputAccessoryView = self.pickerView.toolbar
        
        self.pickerView.dataSource = self
        self.pickerView.delegate = self
        self.pickerView.toolbarDelegate = self
        
        self.pickerView.reloadAllComponents()
        
        if isComeFromEdit == true{
            do{
            var row = Int()
                let plotID = try getTreeControllerModelResponse()!.plotId
//            for i in 0..<self.plotResponseData.count{
//                if self.plotResponseData[i].plotId == plotID{
//                    row = i
//                }
//            }
            self.pickerView.selectRow(row, inComponent: 0, animated: false)
            }catch{
                print(error)
            }
        }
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
    
    func updateHeightofImagesCollectionView(){
        if arrImages.count <= 2 {
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints1()
        }else if arrImages.count > 2 && arrImages.count < 6{
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints2()
        }else if arrImages.count >= 6 && arrImages.count <= 8{
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints3()
        }else if arrImages.count >= 9 && arrImages.count <= 11{
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints4()
        }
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
           
            try treeViewModelRequest!.setPlotId(plotId: Int64(txtField_plotID.text!))
            try treeViewModelRequest!.setExternalTreeId(externalTreeId:Int64(txtField_externaltreeID.text!))
            try treeViewModelRequest!.setObjectId(objectId: Int64(txtField_Objectid.text!))
            try treeViewModelRequest!.setExternalCsuId(externalCsuId: txtField_externalCsuID.text!)
            try treeViewModelRequest!.setCustomerId(customerId: Int64(txtField_customerID.text!))
            try treeViewModelRequest!.setAnnualCarbonSeq(annualCarbonSeq:Double( txtField_annualCarbonSeq.text!))
            try treeViewModelRequest!.setBarkBiomass(barkBiomass:Double( txtField_barkBiomass.text!))
            try treeViewModelRequest!.setBranchBiomass(branchBiomass: Double(txtField_branchBiomass.text!))
            try treeViewModelRequest!.setDeadTimberVolume(deadTimberVolume: Double(txtField_deadTimberVolume.text!))
            try treeViewModelRequest!.setEcoType(ecoType: txtField_ecoType.text!)
            try treeViewModelRequest!.setFoliageBiomass(foliageBiomass:Double( txtField_foliageBiomass.text!))
            try treeViewModelRequest!.setLifeTimeCarbonSeq(lifeTimeCarbonSeq:Double( txtField_lifeTimecarbonSeq.text!))
            try treeViewModelRequest!.setLiveTimberVolume(liveTimberVolume:Double( txtField_liveTimberVolume.text!))
            try treeViewModelRequest!.setTotalBiomass(totalBiomass:Double( txtField_totalBiomass.text!))
            try treeViewModelRequest!.setTreeHeight(treeHeight: Double(txtField_treeHeight.text!))
            try treeViewModelRequest!.setWholeStemBiomass(wholeStemBiomass: Double(txtField_wholeStemBiomass.text!))
            try treeViewModelRequest!.setAgeCorrected(ageCorrected:Int64( txtField_ageCorrected.text!))
            try treeViewModelRequest!.setAgeCounted(ageCounted:Int64( txtField_ageCounted.text!))
            try treeViewModelRequest!.setCarbonSequestration(carbonSequestration: Double(txtField_carbonSequestration.text!))
            try treeViewModelRequest!.setCarbonSequestrationRate(carbonSequestrationRate: Double(txtField_carbonSequestrationRate.text!))
            try treeViewModelRequest!.setCwdBottomDiameter(cwdBottomDiameter: Double(txtField_CWDBottomDiameter.text!))
            try treeViewModelRequest!.setCwdTopDiameter(cwdTopDiameter: Double(txtField_CWDTopDiameter.text!))
            try treeViewModelRequest!.setDiameterDbh(diameterDbh: Double(txtField_DiameterDBH.text!))
//            try treeViewModelRequest!.setLattitude(lattitude:Double(txtField_Lattitude.text!))
//            try treeViewModelRequest!.setLongitude(longitude: Double(txtField_Longitude.text!))
            try treeViewModelRequest!.setImages(treeImages: self.convertImageToData(myImagesArray: arrImages))
            
            if arrVideos.count > 0{
                let videoPath = arrVideos[0]
                let videodata = try NSData(contentsOf: videoPath, options: .mappedIfSafe)
                var arrVideo = [Data]()
                arrVideo.append(videodata as Data)
                try treeViewModelRequest!.setVideo(treeVideo:arrVideo)
            }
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
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    //MARK: - Image to Data and Data to image conversion.
    func convertImageToData(myImagesArray: [UIImage]) -> [Data] {
          var myImagesDataArray = [Data]()
          myImagesArray.forEach({ (image) in
              myImagesDataArray.append(image.jpegData(compressionQuality: 1)!)
          })
          return myImagesDataArray
    }
    
    //MARK: - Show alert to selected the media source type.
    func showAlertforcamera() {
        if isImageActionsheet == true{
            self.getImage(fromSourceType: .photoLibrary, cameraType: CameraType.getPublicImage()!) //camera for live
        }else{
            self.getImage(fromSourceType: .photoLibrary, cameraType: CameraType.getPublicMovie()!) //camera for live
        }
    }
    
    func getImage(fromSourceType sourceType: UIImagePickerController.SourceType,cameraType:String) {
        
        if UIImagePickerController.isSourceTypeAvailable(sourceType) {
            
            let imagePickerController = UIImagePickerController()
            imagePickerController.delegate = self
            imagePickerController.sourceType = sourceType
            imagePickerController.allowsEditing = true
            imagePickerController.mediaTypes = [cameraType]
            imagePickerController.videoMaximumDuration = TimeInterval(15.0)
            self.present(imagePickerController, animated: true, completion: nil)
        }
    }
    
    func loadImagesFromDocumentDirectory(folderName:Int64) -> [UIImage]{

       let nsDocumentDirectory = FileManager.SearchPathDirectory.documentDirectory
       let nsUserDomainMask    = FileManager.SearchPathDomainMask.userDomainMask
       let paths               = NSSearchPathForDirectoriesInDomains(nsDocumentDirectory, nsUserDomainMask, true)
       var arrImagesName = [String]()
       var arrImages = [UIImage]()
       if let dirPath          = paths.first
       {
           let folderURL = URL(fileURLWithPath: dirPath).appendingPathComponent(String(folderName))

           do {
               arrImagesName = try FileManager.default.contentsOfDirectory(atPath: folderURL.path)
               let arrImagesNameSorted = arrImagesName.sorted()
               for i in 0..<arrImagesNameSorted.count{
                   let nameOfImage = arrImagesNameSorted[i]
                   if nameOfImage != "video"{      //changes required
                   let imageURL1 = URL(fileURLWithPath: dirPath).appendingPathComponent("\(folderName)/\(nameOfImage)")
                   arrImages.append(UIImage(contentsOfFile: imageURL1.path)!)
                   }else{
                       let documentDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
                       let imageName = "video_\(folderName).MOV"
                       let videoUrl = documentDirectory.appendingPathComponent("\(folderName)/video/\(imageName)")
                       print("videourl",videoUrl)
                       arrVideos.append(videoUrl)
                       isVideoSelected = true
                       collectionview_Video.reloadData()
                   }
               }
               debugPrint(arrImages)
               return arrImages
           } catch let error as NSError {
               print(error.localizedDescription)
               return arrImages
           }
       }
       return arrImages
   }
}

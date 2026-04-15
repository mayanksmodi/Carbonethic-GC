//
//  MeasuredValuesViewController.swift
//  GroundCrew
//
//  Created by Mayank Modi on 31/10/22.
//
import Foundation
import UIKit
import OSLog


class MeasuredValuesViewController: UIViewController{
    
    
    @IBOutlet weak var txtField_Layer1PlotRedious: UITextField! {
        didSet {
            txtField_Layer1PlotRedious.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_Layer2PlotRedious: UITextField! {
        didSet {
            txtField_Layer2PlotRedious.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_Layer3PlotRedious: UITextField! {
        didSet {
            txtField_Layer3PlotRedious.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_Layer4PlotRedious: UITextField! {
        didSet {
            txtField_Layer4PlotRedious.setCEPlaceholderFontAndColor()
        }
    }
    
    @IBOutlet weak var txtField_LidarTagetPlot: UITextField! {
        didSet {
            txtField_LidarTagetPlot.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_GCPName: UITextField! {
        didSet {
            txtField_GCPName.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_TreeHeight: UITextField! {
        didSet {
            txtField_TreeHeight.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_TargetElevation: UITextField! {
        didSet {
            txtField_TargetElevation.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_TargetLatitude: UITextField! {
        didSet {
            txtField_TargetLatitude.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_TargetLongitude: UITextField! {
        didSet {
            txtField_TargetLongitude.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var btn_AddTreeData: UIButton!
    
    @IBOutlet weak var btn_Previous: UIButton!
    @IBOutlet weak var btn_SaveAndNext: UIButton!
    @IBOutlet weak var lbl_TreeIndicator: UILabel!
    
    @IBOutlet weak var view_AddTreeData: UIView!
    @IBOutlet weak var collectionview_AddTreeData: UICollectionView!
    @IBOutlet weak var collectionview_image: UICollectionView!
    @IBOutlet weak var collectionview_Video: UICollectionView!
    @IBOutlet weak var collectionview_Height: NSLayoutConstraint!
    @IBOutlet weak var collectionview_lbl_TreeIndicator_Height: NSLayoutConstraint!
    @IBOutlet weak var collectionview_lbl_TreeIndicator_top: NSLayoutConstraint!
    
    @IBOutlet weak var view_GCPName: UIView!
    @IBOutlet weak var constraints_view_GCPName_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_GCPName_H: NSLayoutConstraint!
    @IBOutlet weak var view_TreeHieght: UIView!
    @IBOutlet weak var constraints_view_TreeHieght_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_TreeHieght_H: NSLayoutConstraint!
    @IBOutlet weak var view_TreeElevation: UIView!
    @IBOutlet weak var constraints_view_TreeElevation_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_TreeElevation_H: NSLayoutConstraint!
    @IBOutlet weak var view_TargetLatitude: UIView!
    @IBOutlet weak var constraints_view_TargetLatitude_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_TargetLatitude_H: NSLayoutConstraint!
    @IBOutlet weak var view_TagetLongitude: UIView!
    @IBOutlet weak var constraints_view_TagetLongitude_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_TagetLongitude_H: NSLayoutConstraint!
    
    @IBOutlet weak var view_layer1PlotRadius: UIView!
    @IBOutlet weak var view_layer2PlotRadius: UIView!
    @IBOutlet weak var view_layer3PlotRadius: UIView!
    @IBOutlet weak var view_layer4PlotRadius: UIView!
    @IBOutlet weak var view_lidarTargetPlot: UIView!
    
    var arrImages: [UIImage] = []
//    var addTreeArray: [String] = []
    var addTreeModelArray: [TreeControllerModelResponse] = []
    var arrVideos: [URL] = []
    var isImageActionsheet = true
    var isVideoSelected = false
    var lookupResponseData:[LookupResponseData]?
    var arrPlotRadious:[LookupResponseData] = []
    var arrLidarTargetPlot:[LookupResponseData] = []
    var pickerType:Int?
    let pickerView = ToolbarPickerView()
    var plotResponseData: PlotResponseData?
    var objRequestModelplotResponseData: PlotResponseData?
    
    var editTreeModelIndex = -1
    var deleteTreeModelIndex = -1
    var iscomefrom : String?
    var deletedCellNumber = 1
    var deleteTreeViewModelRequest:TreeViewModelRequest?
    var treeControllerModelResponse:TreeControllerModelResponse?
    private var treeController: TreeController?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getTreeViewController()!)
    
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        treeController = TreeController()
    }
    
    
    //MARK: - ViewController LifeCycle Method.
    override func viewDidLoad() {//updateplots
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateResource(notification:)), name: Notification.Name(API.updateplots), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateTreeResource(notification:)), name: Notification.Name(API.updateTree), object: nil)
        arrPlotRadious = lookupResponseData!.filter { $0.categoryId == AppSetting.getPlotRadius() }
        arrLidarTargetPlot = lookupResponseData!.filter { $0.categoryId == AppSetting.getLidartargetPlot() }
        treeIndicatorShowHide()
        PickerviewSetup()
        intialPickerValue()
        addGesturesOnOutlets()
        treeController?.delegate = self
        NotificationCenter.default.addObserver(self,selector:#selector(addTreeDataSuccess(_:)),name: NSNotification.Name (API.getAddTreeData),object: nil)
        NotificationCenter.default.addObserver(self,selector:#selector(editTreeDataSuccess(_:)),name: NSNotification.Name (API.getEditTreeData),object: nil)
        
        self.txtField_Layer1PlotRedious.tintColor = .clear
        self.txtField_Layer2PlotRedious.tintColor = .clear
        self.txtField_Layer3PlotRedious.tintColor = .clear
        self.txtField_Layer4PlotRedious.tintColor = .clear
        self.txtField_LidarTagetPlot.tintColor = .clear
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
    }
    
    func PickerviewSetup(){
        self.pickerView.dataSource = self
        self.pickerView.delegate = self
        self.pickerView.toolbarDelegate = self
        
        self.pickerView.reloadAllComponents()
    }
    
    //MARK: - Show alert to selected the media source type.
    func showAlertforcamera() {
        if isImageActionsheet == true{
            self.getImage(fromSourceType: .photoLibrary, cameraType: CameraType.getPublicImage()!) //camera for live
        }else{
            self.getImage(fromSourceType: .photoLibrary, cameraType: CameraType.getPublicMovie()!) //camera for live
        }
    }
    
    //MARK: - Image to Data and Data to image conversion.
    func convertImageToData(myImagesArray: [UIImage]) -> [Data] {
          var myImagesDataArray = [Data]()
          myImagesArray.forEach({ (image) in
              myImagesDataArray.append(image.jpegData(compressionQuality: 1)!)
          })
          return myImagesDataArray
    }
    
    func intialPickerValue(){
        Addtree(isinitail: true)
        if iscomefrom == "savedforms"{
            let l1PlotRadiusid = plotResponseData?.l1PlotRadius
            if let ObjectarrPlotRadious1 = arrPlotRadious.filter({ $0.id == l1PlotRadiusid }).first{
                self.txtField_Layer1PlotRedious.text = ObjectarrPlotRadious1.value
                self.objRequestModelplotResponseData?.l1PlotRadius = ObjectarrPlotRadious1.id
            }
            let l2PlotRadiusid = plotResponseData?.l2PlotRadius
            if let ObjectarrPlotRadious2 = arrPlotRadious.filter({ $0.id == l2PlotRadiusid }).first{
                self.txtField_Layer2PlotRedious.text = ObjectarrPlotRadious2.value
                self.objRequestModelplotResponseData?.l2PlotRadius = ObjectarrPlotRadious2.id
            }
            let l3PlotRadiusid = plotResponseData?.l3PlotRadius
            if let ObjectarrPlotRadious3 = arrPlotRadious.filter({ $0.id == l3PlotRadiusid }).first{
                self.txtField_Layer3PlotRedious.text = ObjectarrPlotRadious3.value
                self.objRequestModelplotResponseData?.l3PlotRadius = ObjectarrPlotRadious3.id
            }
            let l4PlotRadiusid = plotResponseData?.l4PlotRadius
            if let ObjectarrPlotRadious4 = arrPlotRadious.filter({ $0.id == l4PlotRadiusid }).first{
                self.txtField_Layer4PlotRedious.text = ObjectarrPlotRadious4.value
                self.objRequestModelplotResponseData?.l4PlotRadius = ObjectarrPlotRadious4.id
            }
            let lidarTargetPlotid = plotResponseData?.lidarTargetPlot
            if let ObjectarrLidarTargetPlot = arrLidarTargetPlot.filter({ $0.id == lidarTargetPlotid }).first{
                self.txtField_LidarTagetPlot.text = ObjectarrLidarTargetPlot.value
                self.objRequestModelplotResponseData?.lidarTargetPlot = ObjectarrLidarTargetPlot.id
            }
            if self.txtField_LidarTagetPlot.text == "No" {
                self.view_GCPName.isHidden = true
                self.constraints_view_GCPName_T.constant = 0
                self.constraints_view_GCPName_H.constant = 0
                
                self.view_TreeHieght.isHidden = true
                self.constraints_view_TreeHieght_T.constant = 0
                self.constraints_view_TreeHieght_H.constant = 0
                
                self.view_TreeElevation.isHidden = true
                self.constraints_view_TreeElevation_T.constant = 0
                self.constraints_view_TreeElevation_H.constant = 0
                
                self.view_TargetLatitude.isHidden = true
                self.constraints_view_TargetLatitude_T.constant = 0
                self.constraints_view_TargetLatitude_H.constant = 0
                
                self.view_TagetLongitude.isHidden = true
                self.constraints_view_TagetLongitude_T.constant = 0
                self.constraints_view_TagetLongitude_H.constant = 0
                
            }else{
                if plotResponseData?.gcpName == AppSetting.getIntegerZero(){
                    self.txtField_GCPName.text = ""
                }else{
                    self.txtField_GCPName.text = "\(plotResponseData?.gcpName ?? AppSetting.getIntegerZero())"
                }
                
                if plotResponseData?.targetHeight == AppSetting.getDoubleDefaultValue(){
                    self.txtField_TreeHeight.text = ""
                }else{
                    self.txtField_TreeHeight.text = "\(plotResponseData?.targetHeight ?? AppSetting.getDoubleDefaultValue())"
                }
                
                if plotResponseData?.targetElevation == AppSetting.getDoubleDefaultValue(){
                    self.txtField_TargetElevation.text = ""
                }else{
                    self.txtField_TargetElevation.text = "\(plotResponseData?.targetElevation ?? AppSetting.getDoubleDefaultValue())"
                }
                if plotResponseData?.targetLatitude == AppSetting.getDoubleDefaultValue(){
                    self.txtField_TargetLatitude.text = ""
                }else{
                    self.txtField_TargetLatitude.text = "\(plotResponseData?.targetLatitude ?? AppSetting.getDoubleDefaultValue())"
                }
                if plotResponseData?.targetLatitude == AppSetting.getDoubleDefaultValue(){
                    self.txtField_TargetLongitude.text = ""
                }else{
                    self.txtField_TargetLongitude.text = "\(plotResponseData?.targetLongitude ?? AppSetting.getDoubleDefaultValue())"
                }
            }
        }else{
            self.txtField_Layer1PlotRedious.text = self.arrPlotRadious[0].value
            self.txtField_Layer2PlotRedious.text = self.arrPlotRadious[0].value
            self.txtField_Layer3PlotRedious.text = self.arrPlotRadious[0].value
            self.txtField_Layer4PlotRedious.text = self.arrPlotRadious[0].value
            self.txtField_LidarTagetPlot.text = self.arrLidarTargetPlot[0].value
            self.objRequestModelplotResponseData?.l1PlotRadius = self.arrPlotRadious[0].id
            self.objRequestModelplotResponseData?.l2PlotRadius = self.arrPlotRadious[0].id
            self.objRequestModelplotResponseData?.l3PlotRadius = self.arrPlotRadious[0].id
            self.objRequestModelplotResponseData?.l4PlotRadius = self.arrPlotRadious[0].id
            self.objRequestModelplotResponseData?.lidarTargetPlot = self.arrLidarTargetPlot[0].id
        }
        
    }
    
    @objc func addTreeDataSuccess(_ notification: Notification){
        if notification.object != nil, let model = notification.object as? TreeViewModelRequest {
            do {
                try setTreeControllerModelResponse(treeViewModelRequest: model)
                let modelResponse = try getTreeControllerModelResponse()!
                debugPrint(modelResponse)
                treeIndicatorShowHide()
                Addtree(isinitail: false)
            }
            catch ResultType.error(let errorString){
                logger.error("\(errorString!)")
              //  throw ResultType.error(errorString)
            } catch {
                
            }
        }
    }
    func Addtree(isinitail:Bool){
        do{
        let treeModel = try SQLiteSqlQuery.shareInstance.getAllTreeForPost(plotId: Int64((plotResponseData?.id)!))
        debugPrint("treeModel",treeModel.count)
        addTreeModelArray.removeAll()
        for i in 0..<treeModel.count{
            let objaddTreeModelArray = TreeControllerModelResponse()
            objaddTreeModelArray.treeX = treeModel[i].treeX
            objaddTreeModelArray.treeY = treeModel[i].treeY
            objaddTreeModelArray.treeZ = treeModel[i].treeZ
            objaddTreeModelArray.treeHeight = treeModel[i].treeHeight
            objaddTreeModelArray.diameterDbh = treeModel[i].diameterDbh
            objaddTreeModelArray.age = treeModel[i].age
            objaddTreeModelArray.notes = treeModel[i].notes
            
            objaddTreeModelArray.layer = treeModel[i].layer
            objaddTreeModelArray.species = treeModel[i].species
            objaddTreeModelArray.siteIndex = treeModel[i].siteIndex
            objaddTreeModelArray.id = treeModel[i].id
            //new code
            objaddTreeModelArray.ageCorrected = treeModel[i].ageCorrected
            objaddTreeModelArray.ageCounted = treeModel[i].ageCounted
            objaddTreeModelArray.allowanceRemoval = treeModel[i].allowanceRemoval
            objaddTreeModelArray.annualCarbonSeq = treeModel[i].annualCarbonSeq
            objaddTreeModelArray.barkBiomass = treeModel[i].barkBiomass
            objaddTreeModelArray.branchBiomass = treeModel[i].branchBiomass
            objaddTreeModelArray.carbonSequestration = treeModel[i].carbonSequestration
            objaddTreeModelArray.carbonSequestrationRate = treeModel[i].carbonSequestrationRate
            objaddTreeModelArray.confirmClass = treeModel[i].confirmClass
            objaddTreeModelArray.createdAt = treeModel[i].createdAt
            objaddTreeModelArray.customerId = treeModel[i].customerId
            objaddTreeModelArray.cwdBottomDiameter = treeModel[i].cwdBottomDiameter
            objaddTreeModelArray.cwdTopDiameter = treeModel[i].cwdTopDiameter
            objaddTreeModelArray.deadTimberVolume = treeModel[i].deadTimberVolume
            objaddTreeModelArray.deletedAt = treeModel[i].deletedAt
            objaddTreeModelArray.diameter = treeModel[i].diameter
            objaddTreeModelArray.ecoType = treeModel[i].ecoType
            objaddTreeModelArray.externalCsuId = treeModel[i].externalCsuId
            objaddTreeModelArray.externalTreeId = treeModel[i].externalTreeId
            objaddTreeModelArray.foliageBiomass = treeModel[i].foliageBiomass
            objaddTreeModelArray.hardwoodClass = treeModel[i].hardwoodClass
            objaddTreeModelArray.insurance = treeModel[i].insurance
            
            addTreeModelArray.append(objaddTreeModelArray)

        }
        debugPrint(addTreeModelArray)
            if isinitail == true{
                if addTreeModelArray.count > 0{
                    self.lbl_TreeIndicator.text = "1 of \(addTreeModelArray.count)"
                }
            }else{
                if addTreeModelArray.count > 0{
                    self.lbl_TreeIndicator.text = "\(addTreeModelArray.count) of \(addTreeModelArray.count)"
                }
            }
        self.collectionview_AddTreeData.reloadData()
            treeIndicatorShowHide()
        if treeModel.count > 0 {
            debugPrint(treeModel[0].layer)
        }
    }catch{
    }
    }
    @objc func updateTreeResource(notification: Notification) {
            debugPrint("Tree update notification calllled")
            if notification.object != nil, let model = notification.object as? TreeViewModelRequest {
                do {
                    try setTreeControllerModelResponse(treeViewModelRequest: model)
                    let modelResponse = try getTreeControllerModelResponse()!
                    if let row = self.addTreeModelArray.firstIndex(where: {$0.id == modelResponse.id}) {
                        self.addTreeModelArray[row] = modelResponse
                    }
                self.collectionview_AddTreeData.reloadData()
                treeIndicatorShowHide()
                    do{
                        let treeModel = try SQLiteSqlQuery.shareInstance.getAllTreeForPost(plotId: Int64((plotResponseData?.id)!))
                        debugPrint("treeModel",treeModel.count)
                        if treeModel.count > 0 {
                            debugPrint(treeModel[0].layer)
                        }
                    }
                }
                catch ResultType.error(let errorString){
                    logger.error("\(errorString!)")
                } catch {
                    
                }
            }
        }
    
    @objc func updateResource(notification: Notification) {
        debugPrint("Plot update notification calllled")
        showAlert(title:Constants.getSuccessAlertTitle()!, message: ServiceMessage.getPlotSavedMessage(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert){ [weak self] (index) in
            switch index {
            case 0:
                self?.navigationController?.popToViewController(ofClass: HomeViewController.self)
            default:
                break
            }
        }
    }
    
    @objc func editTreeDataSuccess(_ notification: Notification){
        if notification.object != nil, let model = notification.object as? TreeViewModelRequest {
            do {
                try setTreeControllerModelResponse(treeViewModelRequest: model)
                let modelResponse = try getTreeControllerModelResponse()!
                addTreeModelArray.remove(at: editTreeModelIndex)
                addTreeModelArray.insert(modelResponse, at: editTreeModelIndex)
                self.collectionview_AddTreeData.reloadData()
            }catch {
                print(error)
            }
        }
    }
    
    func getDeleteTreeViewModelRequest()throws-> TreeViewModelRequest?{
        
        do{
            if self.deleteTreeViewModelRequest != nil {
                return self.deleteTreeViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
        }
    }
    
    func setDeleteTreeViewModelRequest(treeControllerModelResponse:TreeControllerModelResponse?)throws{
        do{
            deleteTreeViewModelRequest = TreeViewModelRequest()
            try deleteTreeViewModelRequest?.setId(id: treeControllerModelResponse?.id)
            try deleteTreeViewModelRequest?.setLayer(layer: treeControllerModelResponse?.layer)
            try deleteTreeViewModelRequest?.setSpecies(species: treeControllerModelResponse?.species)
            try deleteTreeViewModelRequest?.setSiteIndex(siteIndex: treeControllerModelResponse?.siteIndex)
            try deleteTreeViewModelRequest?.setTreeX(treeX: treeControllerModelResponse?.treeX)
            try deleteTreeViewModelRequest?.setTreeY(treeY: treeControllerModelResponse?.treeY)
            try deleteTreeViewModelRequest?.setTreeZ(treeZ: treeControllerModelResponse?.treeZ)
            try deleteTreeViewModelRequest?.setTreeHeight(treeHeight: treeControllerModelResponse?.treeHeight)
            try deleteTreeViewModelRequest?.setDiameterDbh(diameterDbh: treeControllerModelResponse?.diameterDbh)
            try deleteTreeViewModelRequest?.setAge(age: treeControllerModelResponse?.age)
            try deleteTreeViewModelRequest?.setNotes(notes: treeControllerModelResponse?.notes)
            //TODO: set default values which are not available right now may be need to change in future
            try deleteTreeViewModelRequest!.setPlotId(plotId: treeControllerModelResponse?.plotId)
            try deleteTreeViewModelRequest!.setExternalTreeId(externalTreeId:treeControllerModelResponse?.externalTreeId)//it should be unique
            try deleteTreeViewModelRequest!.setObjectId(objectId: treeControllerModelResponse?.objectId)
            try deleteTreeViewModelRequest!.setExternalCsuId(externalCsuId: treeControllerModelResponse?.externalCsuId)
            try deleteTreeViewModelRequest!.setCustomerId(customerId: treeControllerModelResponse?.customerId)
            try deleteTreeViewModelRequest!.setAnnualCarbonSeq(annualCarbonSeq:treeControllerModelResponse?.annualCarbonSeq)
            try deleteTreeViewModelRequest!.setBarkBiomass(barkBiomass:treeControllerModelResponse?.barkBiomass)
            try deleteTreeViewModelRequest!.setBranchBiomass(branchBiomass: treeControllerModelResponse?.branchBiomass)
            try deleteTreeViewModelRequest!.setDeadTimberVolume(deadTimberVolume: treeControllerModelResponse?.deadTimberVolume)
            try deleteTreeViewModelRequest!.setEcoType(ecoType: treeControllerModelResponse?.ecoType)
            try deleteTreeViewModelRequest!.setFoliageBiomass(foliageBiomass:treeControllerModelResponse?.foliageBiomass)
            try deleteTreeViewModelRequest!.setLifeTimeCarbonSeq(lifeTimeCarbonSeq:treeControllerModelResponse?.lifeTimeCarbonSeq)
            try deleteTreeViewModelRequest!.setLiveTimberVolume(liveTimberVolume:treeControllerModelResponse?.liveTimberVolume)
            try deleteTreeViewModelRequest!.setTotalBiomass(totalBiomass:treeControllerModelResponse?.totalBiomass)
            try deleteTreeViewModelRequest!.setWholeStemBiomass(wholeStemBiomass: treeControllerModelResponse?.wholeStemBiomass)
            try deleteTreeViewModelRequest!.setAgeCorrected(ageCorrected:treeControllerModelResponse?.ageCorrected)
            try deleteTreeViewModelRequest!.setAgeCounted(ageCounted:treeControllerModelResponse?.ageCounted)
            try deleteTreeViewModelRequest!.setCarbonSequestration(carbonSequestration: treeControllerModelResponse?.carbonSequestration)
            try deleteTreeViewModelRequest!.setCarbonSequestrationRate(carbonSequestrationRate: treeControllerModelResponse?.carbonSequestrationRate)
            try deleteTreeViewModelRequest!.setCwdBottomDiameter(cwdBottomDiameter: treeControllerModelResponse?.cwdBottomDiameter)
            try deleteTreeViewModelRequest!.setCwdTopDiameter(cwdTopDiameter: treeControllerModelResponse?.cwdTopDiameter)
            try deleteTreeViewModelRequest!.setTreeLocationLatitude(treeLocationLatitude: treeControllerModelResponse?.treeLocationLatitude ?? AppSetting.getdoubleZero())
            try deleteTreeViewModelRequest!.setTreeLocationLongitude(treeLocationLongitude: treeControllerModelResponse?.treeLocationLongitude ?? AppSetting.getdoubleZero())

          //  try treeViewModelRequest!.setLongitude(longitude: Double(txtField_Longitude.text!))
//            try treeViewModelRequest!.setImages(treeImages: self.convertImageToData(myImagesArray: arrImages))
//
//            if arrVideos.count > 0{
//                let videoPath = arrVideos[0]
//                let videodata = try NSData(contentsOf: videoPath, options: .mappedIfSafe)
//                var arrVideo = [Data]()
//                arrVideo.append(videodata as Data)
//                try treeViewModelRequest!.setVideo(treeVideo:arrVideo)
//            }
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
    
    func setTreeControllerModelResponse(treeViewModelRequest:TreeViewModelRequest?)throws{
        do{
            treeControllerModelResponse = TreeControllerModelResponse()
            try treeControllerModelResponse?.setId(id: treeViewModelRequest?.id)
            try treeControllerModelResponse?.setLayer(layer: treeViewModelRequest?.layer)
            try treeControllerModelResponse?.setSpecies(species: treeViewModelRequest?.species)
            try treeControllerModelResponse?.setSiteIndex(siteIndex: treeViewModelRequest?.siteIndex)
            try treeControllerModelResponse?.setTreeX(treeX: treeViewModelRequest?.treeX)
            try treeControllerModelResponse?.setTreeY(treeY: treeViewModelRequest?.treeY)
            try treeControllerModelResponse?.setTreeZ(treeZ: treeViewModelRequest?.treeZ)
            try treeControllerModelResponse?.setTreeHeight(treeHeight: treeViewModelRequest?.treeHeight)
            try treeControllerModelResponse?.setDiameterDbh(diameterDbh: treeViewModelRequest?.diameterDbh)
            try treeControllerModelResponse?.setAge(age: treeViewModelRequest?.age)
            try treeControllerModelResponse?.setNotes(notes: treeViewModelRequest?.notes)
            try treeControllerModelResponse!.setPlotId(plotId: treeViewModelRequest?.plotId)
            try treeControllerModelResponse!.setExternalTreeId(externalTreeId:treeViewModelRequest?.externalTreeId)//it should be unique
            try treeControllerModelResponse!.setObjectId(objectId: treeViewModelRequest?.objectId)
            try treeControllerModelResponse!.setExternalCsuId(externalCsuId: treeViewModelRequest?.externalCsuId)
            try treeControllerModelResponse!.setCustomerId(customerId: treeViewModelRequest?.customerId)
            try treeControllerModelResponse!.setAnnualCarbonSeq(annualCarbonSeq:treeViewModelRequest?.annualCarbonSeq)
            try treeControllerModelResponse!.setBarkBiomass(barkBiomass:treeViewModelRequest?.barkBiomass)
            try treeControllerModelResponse!.setBranchBiomass(branchBiomass: treeViewModelRequest?.branchBiomass)
            try treeControllerModelResponse!.setDeadTimberVolume(deadTimberVolume: treeViewModelRequest?.deadTimberVolume)
            try treeControllerModelResponse!.setEcoType(ecoType: treeViewModelRequest?.ecoType)
            try treeControllerModelResponse!.setFoliageBiomass(foliageBiomass:treeViewModelRequest?.foliageBiomass)
            try treeControllerModelResponse!.setLifeTimeCarbonSeq(lifeTimeCarbonSeq:treeViewModelRequest?.lifeTimeCarbonSeq)
            try treeControllerModelResponse!.setLiveTimberVolume(liveTimberVolume:treeViewModelRequest?.liveTimberVolume)
            try treeControllerModelResponse!.setTotalBiomass(totalBiomass:treeViewModelRequest?.totalBiomass)
            try treeControllerModelResponse!.setWholeStemBiomass(wholeStemBiomass: treeViewModelRequest?.wholeStemBiomass)
            try treeControllerModelResponse!.setAgeCorrected(ageCorrected:treeViewModelRequest?.ageCorrected)
            try treeControllerModelResponse!.setAgeCounted(ageCounted:treeViewModelRequest?.ageCounted)
            try treeControllerModelResponse!.setCarbonSequestration(carbonSequestration: treeViewModelRequest?.carbonSequestration)
            try treeControllerModelResponse!.setCarbonSequestrationRate(carbonSequestrationRate: treeViewModelRequest?.carbonSequestrationRate)
            try treeControllerModelResponse!.setCwdBottomDiameter(cwdBottomDiameter: treeViewModelRequest?.cwdBottomDiameter)
            try treeControllerModelResponse!.setCwdTopDiameter(cwdTopDiameter: treeViewModelRequest?.cwdTopDiameter)
            try treeControllerModelResponse!.setTreeLocationLatitude(treeLocationLatitude: treeViewModelRequest?.treeLocationLatitude)
            try treeControllerModelResponse!.setTreeLocationLongitude(treeLocationLongitude: treeViewModelRequest?.treeLocationLongitude)

          //  try treeViewModelRequest!.setLongitude(longitude: Double(txtField_Longitude.text!))
//            try treeViewModelRequest!.setImages(treeImages: self.convertImageToData(myImagesArray: arrImages))
//
//            if arrVideos.count > 0{
//                let videoPath = arrVideos[0]
//                let videodata = try NSData(contentsOf: videoPath, options: .mappedIfSafe)
//                var arrVideo = [Data]()
//                arrVideo.append(videodata as Data)
//                try treeViewModelRequest!.setVideo(treeVideo:arrVideo)
//            }
        }catch ResultType.error(let errorString){
            logger.error("\(errorString!)")
            throw ResultType.error(errorString)
        }
    }
   
    func doDelete()throws{
        do{
           // try treeViewModelRequest!.setId(id: primaryKey)
            try setDeleteTreeViewModelRequest(treeControllerModelResponse: treeControllerModelResponse)
            try treeController?.setTreeViewModelRequest(treeViewModelRequest: getDeleteTreeViewModelRequest())
            try treeController?.doDelete()

        }catch ResultType.error(let errorString){
            logger.error("\(errorString!)")
            throw ResultType.error(errorString)
        }
    }
    
    @IBAction func btn_PlotRadious1Action(_ sender: Any) {
        self.txtField_Layer1PlotRedious.becomeFirstResponder()
    }
    @IBAction func btn_PlotRadious2Action(_ sender: Any) {
        self.txtField_Layer2PlotRedious.becomeFirstResponder()
    }
    @IBAction func btn_PlotRadious3Action(_ sender: Any) {
        self.txtField_Layer3PlotRedious.becomeFirstResponder()
    }
    @IBAction func btn_PlotRadious4Action(_ sender: Any) {
        self.txtField_Layer4PlotRedious.becomeFirstResponder()
    }
    @IBAction func btn_LidarTargetPlotAction(_ sender: Any) {
        self.txtField_LidarTagetPlot.becomeFirstResponder()
    }
    
    @IBAction func btn_AddTreeAction(_ sender: Any) {
        self.goToAddTreeController(isComeFromEdit: false, treeControllerModelResponse: nil)
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnAction_Previous(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func btnAction_SaveAndNext(_ sender: Any) {
        do{
            if self.txtField_LidarTagetPlot.text == "No" {
                objRequestModelplotResponseData?.gcpName = 0
                objRequestModelplotResponseData?.targetHeight =  0.0
                objRequestModelplotResponseData?.targetElevation = 0.0
                objRequestModelplotResponseData?.targetLatitude = 0.0
                objRequestModelplotResponseData?.targetLongitude = 0.0
                
            }else{
                objRequestModelplotResponseData?.gcpName = Int(txtField_GCPName.text!)
                objRequestModelplotResponseData?.targetHeight =  Double(txtField_TreeHeight.text!)
                objRequestModelplotResponseData?.targetElevation = Double(txtField_TargetElevation.text!)
                objRequestModelplotResponseData?.targetLatitude = Double(txtField_TargetLatitude.text!)
                objRequestModelplotResponseData?.targetLongitude = Double(txtField_TargetLongitude.text!)
            }
            
            objRequestModelplotResponseData?.isSynced = false
            try SQLiteSqlQuery.shareInstance.updatePlots(object: objRequestModelplotResponseData!)
        }catch{
            return
        }
    }
    
    @IBAction func btn_PlotRadiousAction(_ sender: Any) {
        
    }
    
    
    func goToAddTreeController(isComeFromEdit : Bool, treeControllerModelResponse : TreeControllerModelResponse?) {
        let addTreeViewController: AddTreeViewController = UIStoryboard(name: Storyboard.AddTreeView.rawValue, bundle: nil).controller()
        addTreeViewController.plotId = Int64(self.objRequestModelplotResponseData?.id ?? 0)
        addTreeViewController.lookupResponseData = self.lookupResponseData
        addTreeViewController.isComeFromEdit = isComeFromEdit
        addTreeViewController.treeControllerModelResponse = treeControllerModelResponse
        addTreeViewController.iscomefrom = iscomefrom
        self.navigationController?.pushViewController(addTreeViewController, animated: true)

    }
    func addGesturesOnOutlets(){
//        let layer1PlotRadiusGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_layer1PlotRadius.addGestureRecognizer(layer1PlotRadiusGesture)
//
//        let layer2PlotRadiusGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_layer2PlotRadius.addGestureRecognizer(layer2PlotRadiusGesture)
//
//        let layer3PlotRadiusGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_layer3PlotRadius.addGestureRecognizer(layer3PlotRadiusGesture)
//
//        let layer4PlotRadiusGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_layer4PlotRadius.addGestureRecognizer(layer4PlotRadiusGesture)
//
//        let lidarTargetPlotGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_lidarTargetPlot.addGestureRecognizer(lidarTargetPlotGesture)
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

extension UINavigationController {
  func popToViewController(ofClass: AnyClass, animated: Bool = true) {
    if let vc = viewControllers.last(where: { $0.isKind(of: ofClass) }) {
      popToViewController(vc, animated: animated)
    }
  }
}




import Foundation
import UIKit
import OSLog

class PlotDetialViewController : UIViewController {
    
    @IBOutlet weak var btn_PanaramicPhoto: UIButton!
    @IBOutlet weak var btn_CrownPhoto: UIButton!
   
    @IBOutlet weak var img_PanaramicPhoto: UIImageView!
    @IBOutlet weak var img_CrownPhoto: UIImageView!
    
    @IBOutlet weak var view_PanaramicPhoto: UIView!
    @IBOutlet weak var view_CrownPhoto: UIView!
    @IBOutlet weak var txtField_PlotID: UITextField!
    
    @IBOutlet weak var btn_PlotSource: UIButton!
    @IBOutlet weak var txtField_PlotSource: UITextField!

    @IBOutlet weak var btn_PlotRealocated: UIButton!
    @IBOutlet weak var txtField_PlotRealocated: UITextField!

    @IBOutlet weak var view_NewPlotLocation: UIView!
    
    @IBOutlet weak var btn_AssignedTo: UIButton!
    @IBOutlet weak var txtField_AssignedTo: UITextField!

    @IBOutlet weak var btn_SurveyedBy: UIButton!
    @IBOutlet weak var txtField_SurveyedBy: UITextField!

    @IBOutlet weak var btn_OtherSurveyor: UIButton!
    @IBOutlet weak var txtField_OtherSurveyor: UITextField!
    @IBOutlet weak var txtField_OtherCompany: UITextField!

    @IBOutlet weak var btn_SurveyDate: UIButton!
    @IBOutlet weak var txtField_SurveyDate: UITextField!

    @IBOutlet weak var btn_Previous: UIButton!
    @IBOutlet weak var btn_SaveAndNext: UIButton!
    @IBOutlet weak var btn_Location: UIButton!
    @IBOutlet weak var lbl_LatAndLong: UILabel!
    
    @IBOutlet weak var view_PlotLocationOuter: UIView!
    @IBOutlet weak var view_PlotLocationInside: UIView!
    @IBOutlet weak var constraints_view_PlotLocationOuter_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_PlotLocationOuter_H: NSLayoutConstraint!
   
    @IBOutlet weak var constraints_view_PlotSource_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_PlotSource_H: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_PlotRelocated_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_PlotRelocated_H: NSLayoutConstraint!
    @IBOutlet weak var view_PlotSource: UIView!
    @IBOutlet weak var view_PlotRelocated: UIView!
    
    @IBOutlet weak var view_OtherSurvayor: UIView!
    @IBOutlet weak var constraints_view_OtherSurvayorr_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_OtherSurvayorr_H: NSLayoutConstraint!
    
    @IBOutlet weak var view_OtherCompany: UIView!
    @IBOutlet weak var constraints_view_OtherCompany_T: NSLayoutConstraint!
    @IBOutlet weak var constraints_view_OtherCompany_H: NSLayoutConstraint!
    
    @IBOutlet weak var view_AssignedTo: UIView!
    @IBOutlet weak var view_SurveyedBy: UIView!
    @IBOutlet weak var view_surveyDate: UIView!
   
    var arrPlotSource:[LookupResponseData] = []
    var arrPlotRelocated:[LookupResponseData] = []
    var arrAssignTo:[LookupResponseData] = []
    var arrSurveyedBy:[LookupResponseData] = []
    var lattitude = Double()
    var longitude = Double()
    var plotControllerModelResponse :PlotControllModelResponse?
    let pickerView = ToolbarPickerView()
    var lookupResponseData:[LookupResponseData]?
    private var plotController:PlotController?
    private var locationManager:CELocationManager?
    var plotResponseData: PlotResponseData?
    var objRequestModelplotResponseData: PlotResponseData?
    var pickerType:Int?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getPlotDetialViewController()!)
    var iscomefrom : String?
    var altitude = Double()
    var isInboxSave = false
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        plotController = PlotController()
        locationManager = CELocationManager()
    }
    
    //MARK: - ViewController LifeCycle Method.
    override func viewDidLoad() {
        super.viewDidLoad()
        self.txtField_PlotSource.tintColor = .clear
        self.txtField_PlotRealocated.tintColor = .clear
        self.txtField_AssignedTo.tintColor = .clear
        self.txtField_SurveyedBy.tintColor = .clear
        self.txtField_SurveyDate.tintColor = .clear
        setuptextfield()
        arrPlotSource = lookupResponseData!.filter { $0.categoryId == AppSetting.getPlotSource() }
        arrPlotRelocated = lookupResponseData!.filter { $0.categoryId == AppSetting.getPlotRelocated() }
        arrAssignTo = lookupResponseData!.filter { $0.categoryId == AppSetting.getContractor() }
        arrSurveyedBy = lookupResponseData!.filter { $0.categoryId == AppSetting.getSurveyor() }
        txtField_SurveyDate.addInputViewDatePicker(target: self, selector: #selector(doneButtonPressed))
        intialPickerValue()
        addGesturesOnOutlets()
        do{
            try plotController?.getPlots()
            PickerviewSetup()
            LocationviewSetupWithButton()
        }catch{
          return
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
        do{
            locationManager?.getUserCurrentLocationCordinates()
            locationManager?.delegate = self
        }catch{
            return
        }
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
    func showAlertforcamera(source:String) {
        self.getImage(fromSourceType: .photoLibrary, cameraType: CameraType.getPublicImage()!, imgType:source) //camera for live
    }
    
    func intialPickerValue(){
        
        
        if isInboxSave == true{
            let plotSourceid = objRequestModelplotResponseData?.plotSource
            if let ObjectarrPlotSource = arrPlotSource.filter({ $0.id == plotSourceid }).first{
                self.txtField_PlotSource.text = ObjectarrPlotSource.value
                self.objRequestModelplotResponseData?.plotSource = ObjectarrPlotSource.id
            }
            let plotrelocatedid = objRequestModelplotResponseData?.relocated
            if let ObjectarrPlotRelocated = arrPlotRelocated.filter({ $0.id == plotrelocatedid }).first{
                self.txtField_PlotRealocated.text = ObjectarrPlotRelocated.value
                self.objRequestModelplotResponseData?.relocated = ObjectarrPlotRelocated.id
            }
            let contractorid = objRequestModelplotResponseData?.contractor
            if let ObjectarrAssignTo = arrAssignTo.filter({ $0.id == contractorid }).first{
                self.txtField_AssignedTo.text = ObjectarrAssignTo.value
                self.objRequestModelplotResponseData?.contractor = ObjectarrAssignTo.id
            }
            let surveyorid = objRequestModelplotResponseData?.surveyor
            if let ObjectarrSurveyedBy = arrSurveyedBy.filter({ $0.id == surveyorid }).first{
                self.txtField_SurveyedBy.text = ObjectarrSurveyedBy.value
                self.objRequestModelplotResponseData?.surveyor = ObjectarrSurveyedBy.id
            }
            if self.txtField_PlotSource.text == "Surveyor" {
                self.view_PlotRelocated.isHidden = true
                self.constraints_view_PlotRelocated_H.constant = 0
                self.constraints_view_PlotRelocated_T.constant = 0
                
                self.view_PlotLocationOuter.isHidden = false
                self.constraints_view_PlotLocationOuter_H.constant = 111
                self.constraints_view_PlotLocationOuter_T.constant = 15
            }else{
                if self.txtField_PlotRealocated.text == "No" {
                    self.view_PlotLocationOuter.isHidden = false
                    self.constraints_view_PlotLocationOuter_H.constant = 0
                    self.constraints_view_PlotLocationOuter_T.constant = 0
                }else{
                    self.view_PlotLocationOuter.isHidden = false
                    self.constraints_view_PlotLocationOuter_H.constant = 111
                    self.constraints_view_PlotLocationOuter_T.constant = 15
                }
            }
            
            if self.txtField_AssignedTo.text == "Other Company" {
                self.view_OtherCompany.isHidden = false
                self.constraints_view_OtherCompany_T.constant = 15
                self.constraints_view_OtherCompany_H.constant = 50
                self.txtField_OtherCompany.text = objRequestModelplotResponseData?.otherContractor
                self.objRequestModelplotResponseData?.otherContractor = objRequestModelplotResponseData?.otherContractor
            }else{
                self.view_OtherCompany.isHidden = true
                self.constraints_view_OtherCompany_T.constant = 0
                self.constraints_view_OtherCompany_H.constant = 0
            }
            if self.txtField_SurveyedBy.text == "Other" {
                self.view_OtherSurvayor.isHidden = false
                self.constraints_view_OtherSurvayorr_T.constant = 15
                self.constraints_view_OtherSurvayorr_H.constant = 50
                txtField_OtherSurveyor.text = objRequestModelplotResponseData?.otherSurveyor
                self.objRequestModelplotResponseData?.otherSurveyor = objRequestModelplotResponseData?.otherSurveyor
                
            }else{
                self.view_OtherSurvayor.isHidden = true
                self.constraints_view_OtherSurvayorr_T.constant = 0
                self.constraints_view_OtherSurvayorr_H.constant = 0
            }
            if (objRequestModelplotResponseData?.surveyDate)?.isBlank == false {
                let datevalue = convertDateFormatFromOneFormatToOther(date:(objRequestModelplotResponseData?.surveyDate)!,currentFormat:AppSetting.getServerDateFormate() ,reqFormat : AppSetting.getRequestDateFormate())
                txtField_SurveyDate.text = datevalue
            }
            
            self.objRequestModelplotResponseData?.surveyDate = objRequestModelplotResponseData?.surveyDate
        }else if iscomefrom == "savedforms"{
            let plotSourceid = plotResponseData?.plotSource
            
            if let ObjectarrPlotSource = arrPlotSource.filter({ $0.id == plotSourceid }).first{
                self.txtField_PlotSource.text = ObjectarrPlotSource.value
                self.objRequestModelplotResponseData?.plotSource = ObjectarrPlotSource.id
            }
            let plotrelocatedid = plotResponseData?.relocated
            if let ObjectarrPlotRelocated = arrPlotRelocated.filter({ $0.id == plotrelocatedid }).first{
                self.txtField_PlotRealocated.text = ObjectarrPlotRelocated.value
                self.objRequestModelplotResponseData?.relocated = ObjectarrPlotRelocated.id
            }
            let contractorid = plotResponseData?.contractor
            if let ObjectarrAssignTo = arrAssignTo.filter({ $0.id == contractorid }).first{
                self.txtField_AssignedTo.text = ObjectarrAssignTo.value
                self.objRequestModelplotResponseData?.contractor = ObjectarrAssignTo.id
            }
            let surveyorid = plotResponseData?.surveyor
            if let ObjectarrSurveyedBy = arrSurveyedBy.filter({ $0.id == surveyorid }).first{
                self.txtField_SurveyedBy.text = ObjectarrSurveyedBy.value
                self.objRequestModelplotResponseData?.surveyor = ObjectarrSurveyedBy.id
            }
            if self.txtField_PlotSource.text == "Surveyor" {
                self.view_PlotRelocated.isHidden = true
                self.constraints_view_PlotRelocated_H.constant = 0
                self.constraints_view_PlotRelocated_T.constant = 0
                
                self.view_PlotLocationOuter.isHidden = false
                self.constraints_view_PlotLocationOuter_H.constant = 111
                self.constraints_view_PlotLocationOuter_T.constant = 15
            }else{
                if self.txtField_PlotRealocated.text == "No" {
                    self.view_PlotLocationOuter.isHidden = false
                    self.constraints_view_PlotLocationOuter_H.constant = 0
                    self.constraints_view_PlotLocationOuter_T.constant = 0
                }else{
                    self.view_PlotLocationOuter.isHidden = false
                    self.constraints_view_PlotLocationOuter_H.constant = 111
                    self.constraints_view_PlotLocationOuter_T.constant = 15
                }
            }
            if (plotResponseData?.surveyDate)?.isBlank == false {
                let datevalue = convertDateFormatFromOneFormatToOther(date:(plotResponseData?.surveyDate)!,currentFormat:AppSetting.getServerDateFormate() ,reqFormat : AppSetting.getRequestDateFormate())
                txtField_SurveyDate.text = datevalue
            }
            
            self.objRequestModelplotResponseData?.surveyDate = plotResponseData?.surveyDate
            if self.txtField_AssignedTo.text == "Other Company" {
                self.view_OtherCompany.isHidden = false
                self.constraints_view_OtherCompany_T.constant = 15
                self.constraints_view_OtherCompany_H.constant = 50
                self.txtField_OtherCompany.text = plotResponseData?.otherContractor
                self.objRequestModelplotResponseData?.otherContractor = plotResponseData?.otherContractor
            }else{
                self.view_OtherCompany.isHidden = true
                self.constraints_view_OtherCompany_T.constant = 0
                self.constraints_view_OtherCompany_H.constant = 0
            }
            if self.txtField_SurveyedBy.text == "Other" {
                self.view_OtherSurvayor.isHidden = false
                self.constraints_view_OtherSurvayorr_T.constant = 15
                self.constraints_view_OtherSurvayorr_H.constant = 50
                txtField_OtherSurveyor.text = plotResponseData?.otherSurveyor
                self.objRequestModelplotResponseData?.otherSurveyor = plotResponseData?.otherSurveyor
            }else{
                self.view_OtherSurvayor.isHidden = true
                self.constraints_view_OtherSurvayorr_T.constant = 0
                self.constraints_view_OtherSurvayorr_H.constant = 0
            }
        }else{
            self.txtField_PlotSource.text = self.arrPlotSource[0].value
            self.txtField_PlotRealocated.text = self.arrPlotRelocated[0].value
            self.txtField_AssignedTo.text = self.arrAssignTo[0].value
            self.txtField_SurveyedBy.text = self.arrSurveyedBy[0].value
            
            self.objRequestModelplotResponseData?.plotSource = self.arrPlotSource[0].id
            self.objRequestModelplotResponseData?.relocated = self.arrPlotRelocated[0].id
            self.objRequestModelplotResponseData?.contractor = self.arrAssignTo[0].id
            self.objRequestModelplotResponseData?.surveyor = self.arrSurveyedBy[0].id
            
            self.view_OtherSurvayor.isHidden = true
            self.constraints_view_OtherSurvayorr_T.constant = 0
            self.constraints_view_OtherSurvayorr_H.constant = 0
            
            self.view_OtherCompany.isHidden = true
            self.constraints_view_OtherCompany_T.constant = 0
            self.constraints_view_OtherCompany_H.constant = 0
        }
        
    }
    //MARK: - Pickerview setup Method.
    func PickerviewSetup(){
        self.pickerView.dataSource = self
        self.pickerView.delegate = self
        self.pickerView.toolbarDelegate = self
        self.pickerView.reloadAllComponents()
    }
    
    func setuptextfield(){
        self.txtField_PlotID.isUserInteractionEnabled = false //plotid is not in model
        self.txtField_PlotID.text = "\(plotResponseData?.externalPlotId ?? 0)"  //plotid is not in model
        objRequestModelplotResponseData?.id = plotResponseData?.id
        objRequestModelplotResponseData?.externalPlotId = plotResponseData?.externalPlotId
    }
   
    @objc func doneButtonPressed() {
        if let  datePicker = self.txtField_SurveyDate.inputView as? UIDatePicker {
            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .medium
            dateFormatter.dateFormat = "yyyy-MM-dd"
            self.txtField_SurveyDate.text = dateFormatter.string(from: datePicker.date)
        }
        self.txtField_SurveyDate.resignFirstResponder()
     }
    
    //MARK: - Custom Method.
    func LocationviewSetupWithButton(){
        if self.txtField_PlotRealocated.text == "No" {
            if self.txtField_PlotSource.text != "Surveyor" {
                self.constraints_view_PlotLocationOuter_H.constant = 0
            }
        }else{
        self.constraints_view_PlotLocationOuter_H.constant = 81
        }
        self.view_PlotLocationInside.isHidden = true
        self.btn_Location.isHidden = false
    }
    func LocationviewSetupWithInformationView(){
        self.constraints_view_PlotLocationOuter_H.constant = 111
        self.view_PlotLocationInside.isHidden = false
        self.btn_Location.isHidden = true
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Location Button Action Method.
    @IBAction func btnLocationAction(_ sender: Any) {
        let dms = coordinateToDMS(latitude: self.lattitude, longitude: self.longitude)
        lbl_LatAndLong.text = dms.latitude + " " + dms.longitude + " ± \(self.altitude)"
        LocationviewSetupWithInformationView()
    }
    
    @IBAction func btnLocationCloseAction(_ sender: Any) {
        LocationviewSetupWithButton()
    }
    
    @IBAction func btn_PanaramicPhotoAction(_ sender: Any) {
        showAlertforcamera(source:AppSetting.getPanaromicImage())
    }
    @IBAction func btn_CrownPhotoAction(_ sender: Any) {
        showAlertforcamera(source: AppSetting.getCrownImage())
    }
    
    @IBAction func btn_PlotSourceAction(_ sender: Any) {
        self.txtField_PlotSource.becomeFirstResponder()
        
    }
    @IBAction func btn_PlotRelocateAction(_ sender: Any) {
        self.txtField_PlotRealocated.becomeFirstResponder()
    }
    @IBAction func btn_AssignToAction(_ sender: Any) {
        self.txtField_AssignedTo.becomeFirstResponder()
    }
    
    @IBAction func btn_SurveyDateToAction(_ sender: Any) {
        self.txtField_SurveyDate.becomeFirstResponder()
    }
    
    @IBAction func btn_SurveyedByAction(_ sender: Any) {
        self.txtField_SurveyedBy.becomeFirstResponder()
    }
    
    @IBAction func btn_OtherSurveyerAction(_ sender: Any){
    }
    
    //MARK: - Previous Button Action Method.
    @IBAction func btnPreviousAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Save & Next Button Action Method.
    @IBAction func saveAndNextBtnAction(){
        if self.txtField_AssignedTo.text == AppSetting.getOtherCompany() {
            self.objRequestModelplotResponseData?.otherContractor = txtField_OtherCompany.text
        }
        if self.txtField_SurveyedBy.text == AppSetting.getOther() {
            self.objRequestModelplotResponseData?.otherSurveyor = txtField_OtherSurveyor.text
        }
        if txtField_SurveyDate.isEmpty(){
            objRequestModelplotResponseData?.surveyDate = ""
        }else{
            if (txtField_SurveyDate.text)!.isBlank == false {
                let datevalue = convertDateFormatFromOneFormatToOther(date:txtField_SurveyDate.text!,currentFormat:AppSetting.getRequestDateFormate() ,reqFormat : AppSetting.getServerDateFormate())
                objRequestModelplotResponseData?.surveyDate = datevalue
            }
        }
        isInboxSave = true
        NotificationCenter.default.post(name:NSNotification.Name(API.updateInboxSave),object: nil)
        let measuredValuesViewController: MeasuredValuesViewController = UIStoryboard(name: Storyboard.SurveyForm.rawValue, bundle: nil).controller()
        measuredValuesViewController.lookupResponseData = lookupResponseData
        measuredValuesViewController.objRequestModelplotResponseData = self.objRequestModelplotResponseData
        measuredValuesViewController.plotResponseData = self.plotResponseData
        measuredValuesViewController.iscomefrom = iscomefrom
        self.navigationController?.pushViewController(measuredValuesViewController, animated: true)
    }
   
    
    func addGesturesOnOutlets(){
//        let plotSourceGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_PlotSource.addGestureRecognizer(plotSourceGesture)
//
//        let plotRelocatedGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_PlotRelocated.addGestureRecognizer(plotRelocatedGesture)
//
//        let assignedToGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_AssignedTo.addGestureRecognizer(assignedToGesture)
//
//        let surveyedByGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_SurveyedBy.addGestureRecognizer(surveyedByGesture)
//
//        let surveyDateGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGestureOn(sender:)))
//        self.view_surveyDate.addGestureRecognizer(surveyDateGesture)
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


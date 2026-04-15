
import UIKit

//MARK: - UIPickerView DataSource and Delegate Extension.
extension PlotDetialViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerType == AppSetting.getPlotSource() {
            return self.arrPlotSource.count
        }else if pickerType == AppSetting.getPlotRelocated() {
            return self.arrPlotRelocated.count
        }else if pickerType == AppSetting.getContractor() {
            return self.arrAssignTo.count
        }else if pickerType == AppSetting.getSurveyor() {
            return self.arrSurveyedBy.count
        }
        return 0
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerType == AppSetting.getPlotSource() {
            return arrPlotSource[row].value
        }else if pickerType == AppSetting.getPlotRelocated() {
            return arrPlotRelocated[row].value
        }else if pickerType == AppSetting.getContractor() {
            return arrAssignTo[row].value
        }else if pickerType == AppSetting.getSurveyor() {
            return arrSurveyedBy[row].value
        }
        return ""
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerType == AppSetting.getPlotSource() {
            self.txtField_PlotSource.text = self.arrPlotSource[row].value
        }else if pickerType == AppSetting.getPlotRelocated() {
            self.txtField_PlotRealocated.text = self.arrPlotRelocated[row].value
        }else if pickerType == AppSetting.getContractor() {
            self.txtField_AssignedTo.text = self.arrAssignTo[row].value
        }else if pickerType == AppSetting.getSurveyor() {
            self.txtField_SurveyedBy.text = self.arrSurveyedBy[row].value
        }
    }
}

//MARK: - UITextField Delegate Extension.
extension PlotDetialViewController : UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        textField.inputView = self.pickerView
        textField.inputAccessoryView = self.pickerView.toolbar
        if textField==self.txtField_PlotSource {
            pickerType = AppSetting.getPlotSource()
        }else if textField==self.txtField_PlotRealocated  {
            pickerType = AppSetting.getPlotRelocated()
        }else if textField==self.txtField_AssignedTo  {
            pickerType = AppSetting.getContractor()
        }else if textField==self.txtField_SurveyedBy  {
            pickerType = AppSetting.getSurveyor()
        }
        getSelectedIndexAndReloadComponent()
        return true
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            if textField==self.txtField_PlotSource || textField==self.txtField_PlotRealocated || textField==self.txtField_AssignedTo || textField==self.txtField_SurveyedBy || textField==self.txtField_SurveyDate {
                return false
            }
            return true
    }
    func textFieldDidEndEditing(_ textField: UITextField) {

    }
    func getSelectedIndexAndReloadComponent() {
        var selectedIndex = 0
        switch pickerType {
            //self.arrPlotRadious
        case AppSetting.getPlotSource():
                let index = self.arrPlotSource.firstIndex(where: { source in
                    source.value == self.txtField_PlotSource.text
                })
                selectedIndex = index ?? 0
           
            break
        case AppSetting.getPlotRelocated():
            let index = self.arrPlotRelocated.firstIndex(where: { layer in
                layer.value == self.txtField_PlotRealocated.text
            })
            selectedIndex = index ?? 0
            break
        case AppSetting.getContractor():
            let index = self.arrAssignTo.firstIndex(where: { layer in
                layer.value == self.txtField_AssignedTo.text
            })
            selectedIndex = index ?? 0
            break
        case AppSetting.getSurveyor():
            let index = self.arrSurveyedBy.firstIndex(where: { layer in
                layer.value == self.txtField_SurveyedBy.text
            })
            selectedIndex = index ?? 0
            break
       
        default:
            selectedIndex = 0
        }
        self.pickerView.reloadAllComponents()
        self.pickerView.selectRow(selectedIndex, inComponent: 0, animated: true)
    }
}

extension PlotDetialViewController: ToolbarPickerViewDelegate {
    
    func didTapDone() {
        let row = self.pickerView.selectedRow(inComponent: 0)
        if pickerType == AppSetting.getPlotSource() {
            self.txtField_PlotSource.text = self.arrPlotSource[row].value
            self.objRequestModelplotResponseData?.plotSource = self.arrPlotSource[row].id
            if self.txtField_PlotSource.text == "Surveyor" {
                self.view_PlotRelocated.isHidden = true
                self.constraints_view_PlotRelocated_H.constant = 0
                self.constraints_view_PlotRelocated_T.constant = 0
                
                self.view_PlotLocationOuter.isHidden = false
                self.constraints_view_PlotLocationOuter_H.constant = 111
                self.constraints_view_PlotLocationOuter_T.constant = 15
            }else{
                self.txtField_PlotRealocated.text = self.arrPlotRelocated[0].value
                self.objRequestModelplotResponseData?.relocated = self.arrPlotRelocated[0].id
                self.view_PlotRelocated.isHidden = false
                self.constraints_view_PlotRelocated_H.constant = 50
                self.constraints_view_PlotRelocated_T.constant = 15
            }
        }else if pickerType == AppSetting.getPlotRelocated() {
            self.txtField_PlotRealocated.text = self.arrPlotRelocated[row].value
            self.objRequestModelplotResponseData?.relocated = self.arrPlotRelocated[row].id
            
            if self.txtField_PlotRealocated.text == "No" {
                self.view_PlotLocationOuter.isHidden = true
                self.constraints_view_PlotLocationOuter_H.constant = 0
                self.constraints_view_PlotLocationOuter_T.constant = 0
            }else{
                self.view_PlotLocationOuter.isHidden = false
                self.constraints_view_PlotLocationOuter_H.constant = 111
                self.constraints_view_PlotLocationOuter_T.constant = 15
            }
        }else if pickerType == AppSetting.getContractor() {
            self.txtField_AssignedTo.text = self.arrAssignTo[row].value
            self.objRequestModelplotResponseData?.contractor = self.arrAssignTo[row].id
            if self.txtField_AssignedTo.text == "Other Company"{
                self.view_OtherCompany.isHidden = false
                self.constraints_view_OtherCompany_T.constant = 15
                self.constraints_view_OtherCompany_H.constant = 50
            }else{
                self.view_OtherCompany.isHidden = true
                self.constraints_view_OtherCompany_T.constant = 0
                self.constraints_view_OtherCompany_H.constant = 0
            }
            
        }else if pickerType == AppSetting.getSurveyor() {
            self.txtField_SurveyedBy.text = self.arrSurveyedBy[row].value
            self.objRequestModelplotResponseData?.surveyor = self.arrSurveyedBy[row].id
           
            if self.txtField_SurveyedBy.text == "Other" {
                self.view_OtherSurvayor.isHidden = false
                self.constraints_view_OtherSurvayorr_T.constant = 15
                self.constraints_view_OtherSurvayorr_H.constant = 50
            }else{
                self.view_OtherSurvayor.isHidden = true
                self.constraints_view_OtherSurvayorr_T.constant = 0
                self.constraints_view_OtherSurvayorr_H.constant = 0
            }
        }
        
        self.pickerView.selectRow(row, inComponent: 0, animated: false)
        self.txtField_PlotSource.resignFirstResponder()
        self.txtField_PlotRealocated.resignFirstResponder()
        self.txtField_AssignedTo.resignFirstResponder()
        self.txtField_SurveyedBy.resignFirstResponder()
    }
    
    func didTapCancel() {
        self.txtField_PlotSource.resignFirstResponder()
        self.txtField_PlotRealocated.resignFirstResponder()
        self.txtField_AssignedTo.resignFirstResponder()
        self.txtField_SurveyedBy.resignFirstResponder()
    }
}

extension PlotDetialViewController: PlotControllerDelegate {
    
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?) throws {
        debugPrint("rest")
    }
    
    
    func didReceivePlotListResponse(plotListResponse: ApiResource<Any>?)throws {
        if plotListResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            do{
                if (plotListResponse?.data) != nil{
//                    try setPlotControllerModelResponse(plotControllerModelResponse: (model as! PlotControllModelResponse))
//                    let plotControllModelResponse = try getPlotControllerModelResponse()
//                    self.plotResponseData = plotControllModelResponse.data!
                }else{
                    showAlert(title:Constants.getErrorAlertTitle()!, message: plotListResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                }
            }catch ResultType.error(let errorString){
                showAlert(title:Constants.getErrorAlertTitle()!, message: errorString, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                throw ResultType.error(errorString)
            }
            
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: plotListResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
}

extension PlotDetialViewController:UINavigationControllerDelegate, UIImagePickerControllerDelegate{
    
    func getImage(fromSourceType sourceType: UIImagePickerController.SourceType,cameraType:String,imgType:String) {
        
        if UIImagePickerController.isSourceTypeAvailable(sourceType) {
            
            let imagePickerController = UIImagePickerController()
            imagePickerController.delegate = self
            imagePickerController.sourceType = sourceType
            imagePickerController.allowsEditing = true
            imagePickerController.mediaTypes = [cameraType]
            imagePickerController.videoMaximumDuration = TimeInterval(15.0)
            imagePickerController.title = imgType
            self.present(imagePickerController, animated: true, completion: nil)
        }
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        let tempImage = info[UIImagePickerController.InfoKey.originalImage] as! UIImage
        if picker.title==AppSetting.getPanaromicImage(){
            if tempImage.imageAsset != nil {
                img_PanaramicPhoto.image = tempImage
                view_PanaramicPhoto.isHidden = true
            }
        }else{
            if tempImage.imageAsset != nil {
                img_CrownPhoto.image = tempImage
                view_CrownPhoto.isHidden = true
            }
        }
        self.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true, completion: nil)
    }
}
extension PlotDetialViewController : CEUserLocationDelegate{
    
    func getLatitudeLongitude(latitude: Double?, longitude: Double?, altitude: Double?) throws {
            self.lattitude = latitude!
            self.longitude = longitude!
            self.altitude = altitude!
        }
    
    func coordinateToDMS(latitude: Double, longitude: Double) -> (latitude: String, longitude: String) {
        let latDegrees = abs(Int(latitude))
        let latMinutes = abs(Int((latitude * 3600).truncatingRemainder(dividingBy: 3600) / 60))

        let lonDegrees = abs(Int(longitude))
        let lonMinutes = abs(Int((longitude * 3600).truncatingRemainder(dividingBy: 3600) / 60))

        return (String(format:"%d°%d'%@", latDegrees,latMinutes,latitude >= 0 ? "N" : "S"),
                String(format:"%d°%d'%@", lonDegrees,lonMinutes,longitude >= 0 ? "E" : "W"))
    }
}


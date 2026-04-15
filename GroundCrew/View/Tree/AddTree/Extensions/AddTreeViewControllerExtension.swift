
import Foundation
import UIKit
import MediaPlayer
import SystemConfiguration


//MARK: - UIPickerView DataSource and Delegate Extension.
extension AddTreeViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerType == AppSetting.getTreeLayer() {
            return self.arrTreeLayer.count
        }else if pickerType == AppSetting.getSpecies(){
            return self.arrSpecies.count
        }else if pickerType == AppSetting.getSiteIndexTree() {
            return self.arrSiteIndexTree.count
        }else{
            return 0
        }
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        
        if pickerType == AppSetting.getTreeLayer() {
            return arrTreeLayer[row].value
        }else if pickerType == AppSetting.getSpecies(){
            return arrSpecies[row].value
        }else if pickerType == AppSetting.getSiteIndexTree() {
            return arrSiteIndexTree[row].value
        }else{
            return ""
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        
        if pickerType == AppSetting.getTreeLayer() {
            self.txtField_layer.text = self.arrTreeLayer[row].value
            self.layerId = self.arrTreeLayer[row].id!
        }else if pickerType == AppSetting.getSpecies(){
            self.txtField_species.text = self.arrSpecies[row].value
            self.speciesId = self.arrSpecies[row].id!
        }else if pickerType == AppSetting.getSiteIndexTree() {
            self.txtField_siteIndex.text = self.arrSiteIndexTree[row].value
            self.siteIndextreeId = self.arrSiteIndexTree[row].id!
        }
    }
}

extension AddTreeViewController: ToolbarPickerViewDelegate {
    
    func didTapDone() {
        let row = self.pickerView.selectedRow(inComponent: 0)
        if pickerType == AppSetting.getLidartargetPlot() {
            self.txtField_layer.text = self.arrTreeLayer[row].value
        }else if pickerType == AppSetting.getLidartargetPlot() {
            self.txtField_species.text = self.arrSpecies[row].value
        }else if pickerType == AppSetting.getLidartargetPlot() {
            self.txtField_siteIndex.text = self.arrSiteIndexTree[row].value
        }
        self.txtField_layer.resignFirstResponder()
        self.txtField_species.resignFirstResponder()
        self.txtField_siteIndex.resignFirstResponder()
       
    }
    
    func didTapCancel() {
        self.txtField_layer.resignFirstResponder()
        self.txtField_species.resignFirstResponder()
        self.txtField_siteIndex.resignFirstResponder()
    }
}



//MARK: - UITextField Delegate Extension.
extension AddTreeViewController : UITextFieldDelegate {
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        
        if textField==self.txtField_layer {
            pickerType = AppSetting.getTreeLayer()
        }else if textField==self.txtField_species  {
            pickerType = AppSetting.getSpecies()
        }else if textField==self.txtField_siteIndex  {
            pickerType = AppSetting.getSiteIndexTree()
        }
        getSelectedIndexAndReloadComponent()
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField.keyboardType == .decimalPad {
            let textFieldString = textField.text! as NSString;
            let newString = textFieldString.replacingCharacters(in: range, with: string)
            let floatRegEx = "^([0-9]+)?(\\.([0-9]+)?)?$"
            let floatExPredicate = NSPredicate(format:"SELF MATCHES %@", floatRegEx)
            
            return floatExPredicate.evaluate(with: newString)//.evaluateWithObject(newString)
        }else if textField==self.txtField_layer || textField==self.txtField_species || textField==self.txtField_siteIndex  {
            return false
        }
        
        return true
    }
    func getSelectedIndexAndReloadComponent() {
        var selectedIndex = 0
        switch pickerType {
        case AppSetting.getTreeLayer():
                let index = self.arrTreeLayer.firstIndex(where: { layer in
                    layer.id == self.layerId
                })
                selectedIndex = index ?? 0
           
            break
        case AppSetting.getSpecies():
            let index = self.arrSpecies.firstIndex(where: { species in
                species.id == self.speciesId
            })
            selectedIndex = index ?? 0
            break
        case AppSetting.getSiteIndexTree():
            let index = self.arrSiteIndexTree.firstIndex(where: { siteIndex in
                siteIndex.id == self.siteIndextreeId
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


extension AddTreeViewController : TreeControllerDelegate
{
    func didReceiveUpdateTreeResponse(treeResponse: ApiResource<Any>?) {
        if treeResponse?.statusCode == HttpStatusCode.getStatusCodeOk(){
            if let model = treeResponse?.data{
                NotificationCenter.default.post(name:NSNotification.Name(API.updateTree),object: model)
            }
            showAlert(title:Constants.getSuccessAlertTitle()!, message: ServiceMessage.getTreeUpdateMessage(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert){ [weak self] (index) in
                switch index {
                case 0:
                    self?.navigationController?.popViewController(animated: true)
                default:
                    break
                }
            }
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: treeResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
    
    func didReceiveSaveTreeResponse(treeResponse: ApiResource<Any>?) {
        if treeResponse?.statusCode == HttpStatusCode.getStatusCodeOk(){
            if let model = treeResponse?.data{
                NotificationCenter.default.post(name:NSNotification.Name(API.getAddTreeData),object: model)
            }
            showAlert(title:Constants.getSuccessAlertTitle()!, message: ServiceMessage.getTreeSavedMessage(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert){ [weak self] (index) in
                switch index {
                case 0:
                    self?.navigationController?.popViewController(animated: true)
                default:
                    break
                }
            }
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: treeResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
    func didReceiveDeleteTreeResponse(treeResponse: ApiResource<Any>?){
        debugPrint("rest")
    }
}

extension AddTreeViewController: PlotControllerDelegate {
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?) throws {
        print("")
    }
    
    
    func didReceivePlotListResponse(plotListResponse: ApiResource<Any>?)throws {
        if plotListResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            do{
                if let model = plotListResponse?.data{
                    try setPlotControllerModelResponse(plotControllerModelResponse: (model as! PlotControllModelResponse))
                    let plotControllModelResponse = try getPlotControllerModelResponse()
                    self.plotResponseData = plotControllModelResponse.data!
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
    
    func getPlotControllerModelResponse()throws->PlotControllModelResponse {
        do{
            if plotControllerModelResponse != nil {
                return self.plotControllerModelResponse!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
        
    }
    func setPlotControllerModelResponse(plotControllerModelResponse:PlotControllModelResponse?)throws{
        do{
            if plotControllerModelResponse != nil {
                self.plotControllerModelResponse = plotControllerModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}
extension AddTreeViewController : CEUserLocationDelegate{
    
    func getLatitudeLongitude(latitude: Double?, longitude: Double?, altitude: Double?) throws {
        self.lattitude = latitude!
        self.longitude = longitude!
        self.altitude = altitude!
        self.txtField_treeX.text = String(self.lattitude)
        self.txtField_treeY.text = String(self.longitude)
        self.txtField_treeZ.text = String(self.altitude)
    }
}

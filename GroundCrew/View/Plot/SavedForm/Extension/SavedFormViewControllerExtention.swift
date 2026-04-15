import Foundation
import UIKit

extension SavedFormViewController : PlotControllerDelegate
{
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?) throws {
        self.hideLoader()
        if plotResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){ ///Now status code getting 201 on success
            do{
                if let model = plotResponse?.data{
                    let plotRecordResponseModel = model as? PlotRecordResponseModel
                    let plotRecord = plotRecordResponseModel?.data.insertedPlotAndTreeData
                    debugPrint(plotRecord!)
                    for i in 0..<plotRecord!.count{
                        let objRequestModelplotResponseData = PlotResponseData()
                        objRequestModelplotResponseData.id = plotRecord![i].id
                        objRequestModelplotResponseData.isSynced = true
                        try SQLiteSqlQuery.shareInstance.updatePlotsSyncInfo(object: objRequestModelplotResponseData)
                    }
                    if arrFilterplotResponseData.count>0{
                        print("uploaded")
                        self.btnUploadAllAction(self)
                        return
                    }
                    showAlert(title:Constants.getSuccessAlertTitle()!, message: Constants.getSuccessMessageForUploadforms(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                    
                }else{
                    showAlert(title:Constants.getErrorAlertTitle()!, message: plotResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                }
            }catch{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
            
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: plotResponse?.message, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
    
    func didReceivePlotListResponse(plotListResponse: ApiResource<Any>?)throws {
        if plotListResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            do{
                if let model = plotListResponse?.data{
                    debugPrint(model)
                    try setPlotControllModelResponse(plotResponseData: model as? [PlotResponseData])
                    let plotControllModelResponse = try getPlotControllModelResponse()
                    self.plotResponseData = plotControllModelResponse!
                    let filteredResponseData = plotResponseData!.filter { $0.isSavedPlot == true && $0.isSynced == false}
                    arrFilterplotResponseData = filteredResponseData //self.plotResponseData!
                    tableView_PlotList.reloadData()
                    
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

extension SavedFormViewController:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if self.arrFilterplotResponseData.count>0 {
            self.lbl_NoRecordFound.isHidden = true
            return self.arrFilterplotResponseData.count
        }else{
            self.lbl_NoRecordFound.isHidden = false
            return self.arrFilterplotResponseData.count

        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: CollectionviewClass.getSavedFormListTableViewCell()!, for: indexPath) as? SavedFormTableViewCell{
            cell.lbl_PlotId.text = self.arrFilterplotResponseData[indexPath.row].plotName ?? ""
            cell.btn_Upload.addTarget(self, action: #selector(sendRequestForAPI(sender:)), for: .touchUpInside)
            cell.btn_Upload.tag = indexPath.row
            return cell
        }
            return UITableViewCell()
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let administrativeDataViewController: AdministrativeDataViewController = UIStoryboard(name: Storyboard.SurveyForm.rawValue, bundle: nil).controller()
        administrativeDataViewController.plotResponseData = self.arrFilterplotResponseData[indexPath.row]
        administrativeDataViewController.iscomefrom = "savedforms"
        self.navigationController?.pushViewController(administrativeDataViewController, animated: true)
    }
}

extension SavedFormViewController:UISearchBarDelegate{
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        let filteredResponseData = plotResponseData!.filter { $0.isSavedPlot == true && $0.isSynced == false}
        arrFilterplotResponseData = searchText.isEmpty ? filteredResponseData : filteredResponseData.filter({(dataString: PlotResponseData!) -> Bool in
            return String(dataString.plotName!).range(of: searchText, options: .caseInsensitive) != nil
        })
//        if self.arrFilterplotResponseData.count == 0 {
//            showAlert(title:Constants.getEmptyAlertTitle()!, message:Constants.getSearchTitle(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
//        }
        arrFilterplotResponseData.sort { (id1:PlotResponseData, id2:PlotResponseData) -> Bool in
            return (id1.id!) < (id2.id!)
        }
        tableView_PlotList.reloadData()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar_PlotList.resignFirstResponder()
    }

}

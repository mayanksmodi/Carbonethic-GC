
import Foundation
import UIKit

extension InboxViewController:UITableViewDelegate,UITableViewDataSource{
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
        if let cell = tableView.dequeueReusableCell(withIdentifier: CollectionviewClass.getInboxListTableViewCell()!, for: indexPath) as? InboxTableviewCell{
            cell.lbl_PlotId.text = self.arrFilterplotResponseData[indexPath.row].plotName ?? ""
            return cell
        }
            return UITableViewCell()
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let administrativeDataViewController: AdministrativeDataViewController = UIStoryboard(name: Storyboard.SurveyForm.rawValue, bundle: nil).controller()
        administrativeDataViewController.plotResponseData = self.arrFilterplotResponseData[indexPath.row]
        administrativeDataViewController.isInboxSave = false
        self.navigationController?.pushViewController(administrativeDataViewController, animated: true)
    }
}

extension InboxViewController:UISearchBarDelegate{
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        let filteredResponseData = plotResponseData!.filter { $0.isSavedPlot == false }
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

extension InboxViewController : PlotControllerDelegate
{
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?) throws {
        debugPrint("rest")
    }
    
    func didReceivePlotListResponse(plotListResponse: ApiResource<Any>?)throws {
        if plotListResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            do{
                if let model = plotListResponse?.data{
                    debugPrint(model)
                    try setPlotControllModelResponse(plotResponseData: model as? [PlotResponseData])
                    let plotControllModelResponse = try getPlotControllModelResponse()
                    self.plotResponseData = plotControllModelResponse!
                    let filteredResponseData = plotResponseData!.filter { $0.isSavedPlot == false }
                    
                    arrFilterplotResponseData = filteredResponseData//self.plotResponseData!
                    arrFilterplotResponseData.sort { (id1:PlotResponseData, id2:PlotResponseData) -> Bool in
                        return (id1.id!) < (id2.id!)
                    }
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


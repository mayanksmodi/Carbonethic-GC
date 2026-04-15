
import Foundation
import UIKit

extension PlotListViewController : PlotControllerDelegate
{
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?) throws {
        if plotResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            showAlert(title:Constants.getSuccessAlertTitle()!, message: plotResponse?.message, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: plotResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
    
    func didReceivePlotListResponse(plotListResponse: ApiResource<Any>?)throws {
        if plotListResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            do{
                if let model = plotListResponse?.data{
                    try setPlotControllerModelResponse(plotControllerModelResponse: (model as! PlotControllModelResponse))
                    let plotControllModelResponse = try getPlotControllerModelResponse()
                    self.plotResponseData = plotControllModelResponse.data!
                    arrFilterplotResponseData = self.plotResponseData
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

extension PlotListViewController:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.arrFilterplotResponseData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: CollectionviewClass.getPlotListTableViewCell()!, for: indexPath) as? PlotListTableViewCell{
//            cell.lbl_PlotId.text = String(self.arrFilterplotResponseData[indexPath.row].plotId)
            return cell
        }
            return UITableViewCell()
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let TreeListViewController: TreeListViewController = UIStoryboard(name: Storyboard.TreeView.rawValue, bundle: nil).controller()
//        TreeListViewController.plotId = self.arrFilterplotResponseData[indexPath.row].plotId
        self.navigationController?.pushViewController(TreeListViewController, animated: true)
    }
}

extension PlotListViewController:UISearchBarDelegate{
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
//        arrFilterplotResponseData = searchText.isEmpty ? plotResponseData : plotResponseData.filter({(dataString: PlotResponseData) -> Bool in
//            
//            return String(dataString.plotId).range(of: searchText, options: .caseInsensitive) != nil
//        })
//        
//        tableView_PlotList.reloadData()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar_PlotList.resignFirstResponder()
    }

}

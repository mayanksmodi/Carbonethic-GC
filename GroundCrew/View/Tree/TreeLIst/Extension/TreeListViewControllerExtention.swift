

import Foundation
import UIKit

extension TreeListViewController:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrFilteredData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: CollectionviewClass.getTreeListViewCell()!, for: indexPath) as? TreeListViewCell{
            cell.lbl_PlotId.text = "\(arrFilteredData[indexPath.row].externalTreeId ?? 0)"
            cell.btn_Edit.tag = indexPath.row
            cell.btn_Edit.addTarget(self, action: #selector(btnEditAction(sender:)), for:.touchUpInside)
            return cell
        }
            return UITableViewCell()
    }
    
    @objc func btnEditAction(sender: UIButton){
        let TreeView: TreeViewController = UIStoryboard(name: Storyboard.TreeView.rawValue, bundle: nil).controller()
        TreeView.treeControllerModelResponse = arrTreeList[sender.tag]
        TreeView.isComeFromEdit = true
        self.navigationController?.pushViewController(TreeView, animated: true)
    }
}

extension TreeListViewController:UISearchBarDelegate{
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        arrFilteredData = searchText.isEmpty ? arrTreeList : arrTreeList.filter({(dataString: TreeControllerModelResponse) -> Bool in
            let stringofTreeId = "\(dataString.externalTreeId ?? 0)"
            return stringofTreeId.range(of: searchText, options: .caseInsensitive) != nil
        })
        tableView_TreeList.reloadData()
    }
   
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar_TreeList.resignFirstResponder()
    }

}

extension TreeListViewController : TreeControllerDelegate
{
    func didReceiveUpdateTreeResponse(treeResponse: ApiResource<Any>?) {
        debugPrint(treeResponse as Any)
    }
    
    func didReceiveSaveTreeResponse(treeResponse: ApiResource<Any>?) {
        if treeResponse?.statusCode == HttpStatusCode.getStatusCodeOk(){
            if let model = treeResponse?.data{
                self.arrTreeList = model as! [TreeControllerModelResponse]
                tableView_TreeList.reloadData()
            }else{
                showAlert(title:Constants.getErrorAlertTitle()!, message:treeResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
            }
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: treeResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
    func didReceiveDeleteTreeResponse(treeResponse: ApiResource<Any>?)
    {
        debugPrint("rest")
    }
    
}

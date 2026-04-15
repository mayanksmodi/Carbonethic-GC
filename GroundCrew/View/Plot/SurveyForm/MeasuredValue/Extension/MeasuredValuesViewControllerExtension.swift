//
//  MeasuredValuesViewControllerExtension.swift
//  GroundCrew
//
//  Created by EmpowerMac7 on 01/11/22.
//

import Foundation
import UIKit
import MediaPlayer
import SystemConfiguration


//MARK: - UIPickerView DataSource and Delegate Extension.
extension MeasuredValuesViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerType == AppSetting.getLidartargetPlot() {
            return self.arrLidarTargetPlot.count
        }else{
            return self.arrPlotRadious.count
        }
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerType == AppSetting.getLidartargetPlot() {
            return arrLidarTargetPlot[row].value
        }else{
            return arrPlotRadious[row].value
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerType == 1 {
            self.txtField_Layer1PlotRedious.text = self.arrPlotRadious[row].value
        }else if pickerType == 2 {
            self.txtField_Layer2PlotRedious.text = self.arrPlotRadious[row].value
        }else if pickerType == 3 {
            self.txtField_Layer3PlotRedious.text = self.arrPlotRadious[row].value
        }else if pickerType == 4 {
            self.txtField_Layer4PlotRedious.text = self.arrPlotRadious[row].value
        }else if pickerType == AppSetting.getLidartargetPlot(){
            self.txtField_LidarTagetPlot.text = self.arrLidarTargetPlot[row].value
        }
    }
}

//MARK: - UITextField Delegate Extension.
extension MeasuredValuesViewController : UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        
        if textField==self.txtField_Layer1PlotRedious {
            textField.inputView = self.pickerView
            textField.inputAccessoryView = self.pickerView.toolbar
            pickerType = 1
        }else if textField==self.txtField_Layer2PlotRedious  {
            textField.inputView = self.pickerView
            textField.inputAccessoryView = self.pickerView.toolbar
            pickerType = 2
        }else if textField==self.txtField_Layer3PlotRedious  {
            textField.inputView = self.pickerView
            textField.inputAccessoryView = self.pickerView.toolbar
            pickerType = 3
        }else if textField==self.txtField_Layer4PlotRedious  {
            textField.inputView = self.pickerView
            textField.inputAccessoryView = self.pickerView.toolbar
            pickerType = 4
        }else if textField==self.txtField_LidarTagetPlot  {
            textField.inputView = self.pickerView
            textField.inputAccessoryView = self.pickerView.toolbar
            pickerType = AppSetting.getLidartargetPlot()
        }
        getSelectedIndexAndReloadComponent()
        return true
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            if textField==self.txtField_Layer1PlotRedious || textField==self.txtField_Layer2PlotRedious || textField==self.txtField_Layer3PlotRedious || textField==self.txtField_Layer4PlotRedious || textField==self.txtField_LidarTagetPlot  {
                return false
            }
            return true
        }
    func getSelectedIndexAndReloadComponent() {
        var selectedIndex = 0
        switch pickerType {
            //self.arrPlotRadious
        case 1:
                let index = self.arrPlotRadious.firstIndex(where: { layer in
                    layer.value == self.self.txtField_Layer1PlotRedious.text
                })
                selectedIndex = index ?? 0
           
            break
        case 2:
            let index = self.arrPlotRadious.firstIndex(where: { layer in
                layer.value == self.txtField_Layer2PlotRedious.text
            })
            selectedIndex = index ?? 0
            break
        case 3:
            let index = self.arrPlotRadious.firstIndex(where: { layer in
                layer.value == self.txtField_Layer3PlotRedious.text
            })
            selectedIndex = index ?? 0
            break
        case 4:
            let index = self.arrPlotRadious.firstIndex(where: { layer in
                layer.value == self.txtField_Layer4PlotRedious.text
            })
            selectedIndex = index ?? 0
            break
        case AppSetting.getLidartargetPlot():
            //arrLidarTargetPlot
            let index = self.arrLidarTargetPlot.firstIndex(where: { target in
                target.value == self.txtField_LidarTagetPlot.text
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

extension MeasuredValuesViewController: ToolbarPickerViewDelegate {
    
    func didTapDone() {
        let row = self.pickerView.selectedRow(inComponent: 0)
        if pickerType == 1 {
            self.txtField_Layer1PlotRedious.text = self.arrPlotRadious[row].value
            self.objRequestModelplotResponseData?.l1PlotRadius = self.arrPlotRadious[row].id
        }else if pickerType == 2 {
            self.txtField_Layer2PlotRedious.text = self.arrPlotRadious[row].value
            self.objRequestModelplotResponseData?.l2PlotRadius = self.arrPlotRadious[row].id
        }else if pickerType == 3 {
            self.txtField_Layer3PlotRedious.text = self.arrPlotRadious[row].value
            self.objRequestModelplotResponseData?.l3PlotRadius = self.arrPlotRadious[row].id

        }else if pickerType == 4 {
            self.txtField_Layer4PlotRedious.text = self.arrPlotRadious[row].value
            self.objRequestModelplotResponseData?.l4PlotRadius = self.arrPlotRadious[row].id

        }else if pickerType == AppSetting.getLidartargetPlot(){
            self.txtField_LidarTagetPlot.text = self.arrLidarTargetPlot[row].value
            self.objRequestModelplotResponseData?.lidarTargetPlot = self.arrLidarTargetPlot[row].id

        }
        self.txtField_Layer1PlotRedious.resignFirstResponder()
        self.txtField_Layer2PlotRedious.resignFirstResponder()
        self.txtField_Layer3PlotRedious.resignFirstResponder()
        self.txtField_Layer4PlotRedious.resignFirstResponder()
        self.txtField_LidarTagetPlot.resignFirstResponder()
        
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
            self.view_GCPName.isHidden = false
            self.constraints_view_GCPName_T.constant = 15
            self.constraints_view_GCPName_H.constant = 50
            
            self.view_TreeHieght.isHidden = false
            self.constraints_view_TreeHieght_T.constant = 15
            self.constraints_view_TreeHieght_H.constant = 50
            
            self.view_TreeElevation.isHidden = false
            self.constraints_view_TreeElevation_T.constant = 15
            self.constraints_view_TreeElevation_H.constant = 50
            
            self.view_TargetLatitude.isHidden = false
            self.constraints_view_TargetLatitude_T.constant = 15
            self.constraints_view_TargetLatitude_H.constant = 50
            
            self.view_TagetLongitude.isHidden = false
            self.constraints_view_TagetLongitude_T.constant = 15
            self.constraints_view_TagetLongitude_H.constant = 50
        }
        
    }
    
    func didTapCancel() {
        self.txtField_Layer1PlotRedious.resignFirstResponder()
        self.txtField_Layer2PlotRedious.resignFirstResponder()
        self.txtField_Layer3PlotRedious.resignFirstResponder()
        self.txtField_Layer4PlotRedious.resignFirstResponder()
        self.txtField_LidarTagetPlot.resignFirstResponder()
    }
}
extension MeasuredValuesViewController:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,UIScrollViewDelegate{
  
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == collectionview_image{
            return self.arrImages.count + 1
        }
        if collectionView == collectionview_Video{
            return 1
        }
        if collectionView==collectionview_AddTreeData {
            return addTreeModelArray.count+1//addTreeArray.count+1
        }
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        
        if collectionView == collectionview_image{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier:CollectionviewClass.getCollectionViewCell()!, for: indexPath) as! CollectionViewCell
            if indexPath.row == 0{
                cell.imageview_camera.isHidden = false
                cell.btn_close.isHidden = true
                cell.imageview_select.isHidden = true
                cell.mainView.isHidden = false
            }else{
                cell.imageview_camera.isHidden = true
                cell.btn_close.isHidden = false
                cell.imageview_select.isHidden = false
                cell.imageview_select.image = arrImages[indexPath.row-1]
                cell.mainView.isHidden = true
                cell.btn_close.tag = indexPath.row - 1
                cell.btn_close.addTarget(self, action: #selector(editGroupAction(sender:)), for: .touchUpInside)
            }
            
            return cell
        }
        if collectionView == collectionview_Video{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CollectionviewClass.getVideoCollectionViewCell()!, for: indexPath) as! VideoCollectionViewCell
            if isVideoSelected == false{
                cell.imageview_select.isHidden = true
                cell.btn_close.isHidden = true
                cell.imageview_video.isHidden = false
                cell.mainView.isHidden = false
            }else{
                cell.imageview_select.isHidden = false
                cell.btn_close.isHidden = false
                cell.imageview_video.isHidden = true
                cell.mainView.isHidden = true
                
                let videoURL = arrVideos[indexPath.row]
                let ass = AVAsset(url:videoURL)
                if let videoThumbnail = ass.videoThumbnail{
                    debugPrint("Success")
                    cell.imageview_select.image = videoThumbnail
                }
                cell.btn_close.tag = indexPath.row
                cell.btn_close.addTarget(self, action: #selector(editVideoAction(sender:)), for: .touchUpInside)
            }
            return cell
        }
        if collectionView==collectionview_AddTreeData {
            if indexPath.row==addTreeModelArray.count{
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier:"AddTreeDefaultCell", for: indexPath) as! AddTreeDefaultCell
                cell.btn_AddTreeCell.addTarget(self, action: #selector(addTreeActionMethod(sender:)), for: .touchUpInside)
                return cell
            }else{
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier:"AddTreeDataCollectionCell", for: indexPath) as! AddTreeDataCollectionCell
               // let treeModel = addTreeModelArray[indexPath.row]
               // cell.lbl_treeCount.text = "\(treeModel.id ?? 0)"
                cell.btn_EditTree.tag = indexPath.row
                cell.btn_DeleteTree.tag = indexPath.row
                cell.lbl_treeCount.text = String(indexPath.row+1)
                cell.btn_EditTree.addTarget(self, action: #selector(editTreeAction(sender:)), for: .touchUpInside)
                cell.btn_DeleteTree.addTarget(self, action: #selector(deleteTreeAction(sender:)), for: .touchUpInside)
                return cell
            }
        }
        return UICollectionViewCell()
    }
     
    func collectionView(_ collectionView: UICollectionView,
                            layout collectionViewLayout: UICollectionViewLayout,
                            sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.collectionview_AddTreeData.bounds.size.width, height: self.collectionview_AddTreeData.bounds.size.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        if collectionView == collectionview_image{
//            if indexPath.row == 0{
//                isImageActionsheet = true
//                if arrImages.count > 9{
//                    showAlert(title:Constants.getErrorAlertTitle()!, message: Constants.getMaximumPhotoUploadLimit(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
//                }else{
//                    self.showAlertforcamera()
//                }
//            }
//        }else{
//            if isVideoSelected == false{
//                isImageActionsheet = false
//                self.showAlertforcamera()
//            }
//        }
    }
    
    @objc func editGroupAction(sender: UIButton) {
        arrImages.remove(at: sender.tag)
        setupCollectionCellls()
    }
    @objc func editVideoAction(sender: UIButton) {
        debugPrint(sender.tag)
        arrVideos.remove(at: sender.tag)
        isVideoSelected = false
//        self.textFieldValidations()
        self.collectionview_Video.reloadData()
    }
    
    @objc func editTreeAction(sender : UIButton) {
        editTreeModelIndex = sender.tag
        self.goToAddTreeController(isComeFromEdit: true, treeControllerModelResponse: addTreeModelArray[sender.tag])
    }
    
    @objc func deleteTreeAction(sender : UIButton) {
        deleteTreeModelIndex = sender.tag
        treeControllerModelResponse = addTreeModelArray[sender.tag]
        do{
            try setDeleteTreeViewModelRequest(treeControllerModelResponse: treeControllerModelResponse) //setDeleteTreeRequestModel(treeControllerModelResponse: arrTreeList[sender.tag])
            try doDelete()
        }catch {
            logger.error("\(error.localizedDescription)")
        }
    }
    
    func setupCollectionCellls(){
        if arrImages.count <= 2 {
            collectionview_Height.constant = CollectionviewClass.getImageheightConstraints1()
        }else if arrImages.count > 2 && arrImages.count < 6{
            collectionview_Height.constant = CollectionviewClass.getImageheightConstraints2()
        }else if arrImages.count >= 6 && arrImages.count <= 8{
            collectionview_Height.constant = CollectionviewClass.getImageheightConstraints3()
        }else if arrImages.count >= 9 && arrImages.count <= 11{
            collectionview_Height.constant = CollectionviewClass.getImageheightConstraints4()
        }
//        self.textFieldValidations()
        self.collectionview_image.reloadData()
    }
}
//MARK: - UINavigationController Delegate and UIImagePickerController Delegate Extension.
extension MeasuredValuesViewController:UINavigationControllerDelegate, UIImagePickerControllerDelegate{
    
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
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if isImageActionsheet == true{
            let tempImage = info[UIImagePickerController.InfoKey.originalImage] as! UIImage
            arrImages.append(tempImage)
            setupCollectionCellls()
            
        }else{
            if let videoURL = info[UIImagePickerController.InfoKey.mediaURL] as? URL{
                isVideoSelected = true
                arrVideos.append(videoURL)
//                self.textFieldValidations()
                collectionview_Video.reloadData()
            }
        }
        self.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true, completion: nil)
    }
    
    internal func scrollViewDidScroll(_ scrollView: UIScrollView)
    {
        if scrollView==self.collectionview_AddTreeData {
            let xPoint = scrollView.contentOffset.x + scrollView.frame.width / 2
            let yPoint = scrollView.frame.height / 2
            let center = CGPoint(x: xPoint, y: yPoint)
            if let ip = self.collectionview_AddTreeData.indexPathForItem(at: center) {
                if ip.row == addTreeModelArray.count {
                    self.lbl_TreeIndicator.isHidden = true
                }else{
                    self.lbl_TreeIndicator.isHidden = false
                    self.lbl_TreeIndicator.text = "\(ip.row+1) of \(addTreeModelArray.count)"

                }
            }
        }
    }
    
    @objc func addTreeActionMethod(sender: UIButton) {
        debugPrint(sender.tag)
        self.goToAddTreeController(isComeFromEdit: false, treeControllerModelResponse: nil)
//        addTreeArray.append("Tree\(sender.tag)")
//        self.collectionview_AddTreeData.reloadData()
//        treeIndicatorShowHide()
    }
    
    func treeIndicatorShowHide() {
        if addTreeModelArray.count>0 {
            self.lbl_TreeIndicator.isHidden = false
            collectionview_lbl_TreeIndicator_top.constant = 16
            collectionview_lbl_TreeIndicator_Height.constant = 19
        }else{
            self.lbl_TreeIndicator.isHidden = true
            collectionview_lbl_TreeIndicator_top.constant = 0
            collectionview_lbl_TreeIndicator_Height.constant = 0
        }

    }
}
extension MeasuredValuesViewController: TreeControllerDelegate {
    func didReceiveDeleteTreeResponse(treeResponse: ApiResource<Any>?) {
        if treeResponse?.statusCode == HttpStatusCode.getStatusCodeOk(){
            addTreeModelArray.remove(at: deleteTreeModelIndex)
            showAlert(title:Constants.getSuccessAlertTitle()!, message: ServiceMessage.getTreeDeletedMessage(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert){ [weak self] (index) in
                switch index {
                case 0:
                    self!.treeIndicatorShowHide()
                    self!.lbl_TreeIndicator.text = "\(self!.deleteTreeModelIndex) of \(self!.addTreeModelArray.count+1)"
                    self!.collectionview_AddTreeData.reloadData()
                default:
                    break
                }
            }
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: treeResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
    
    func didReceiveSaveTreeResponse(treeResponse: ApiResource<Any>?) {
        
    }
    
    func didReceiveUpdateTreeResponse(treeResponse: ApiResource<Any>?) {
        
    }
    
    
}

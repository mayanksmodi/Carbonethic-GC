
import Foundation
import UIKit
import MediaPlayer
import SystemConfiguration

//MARK: - UITextField Delegate Extension.
extension TreeViewController : UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        return true
    }
}

//MARK: - UICollectionView Delegate and DataSource Extension.
extension TreeViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == collectionview_image{
            return self.arrImages.count + 1
        }
        if collectionView == collectionview_Video{
            return 1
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
        return UICollectionViewCell()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let height = collectionView.bounds.size.width/3
        let width = height-10
        return CGSize(width: width, height:100)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == collectionview_image{
            if indexPath.row == 0{
                isImageActionsheet = true
                if arrImages.count > 9{
                    showAlert(title:Constants.getErrorAlertTitle()!, message: Constants.getMaximumPhotoUploadLimit(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                }else{
                    self.showAlertforcamera()
                }
            }
        }else{
            if isVideoSelected == false{
                isImageActionsheet = false
                self.showAlertforcamera()
            }
        }
    }
    
    @objc func editGroupAction(sender: UIButton) {
        arrImages.remove(at: sender.tag)
        setupCollectionCellls()
    }
    @objc func editVideoAction(sender: UIButton) {
        debugPrint(sender.tag)
        arrVideos.remove(at: sender.tag)
        isVideoSelected = false
        self.textFieldValidations()
        self.collectionview_Video.reloadData()
    }
    
    func setupCollectionCellls(){
        if arrImages.count <= 2 {
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints1()
        }else if arrImages.count > 2 && arrImages.count < 6{
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints2()
        }else if arrImages.count >= 6 && arrImages.count <= 8{
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints3()
        }else if arrImages.count >= 9 && arrImages.count <= 11{
            collectionview_image_Height.constant = CollectionviewClass.getImageheightConstraints4()
        }
        self.textFieldValidations()
        self.collectionview_image.reloadData()
    }
}

//MARK: - UINavigationController Delegate and UIImagePickerController Delegate Extension.
extension TreeViewController:UINavigationControllerDelegate, UIImagePickerControllerDelegate{
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if isImageActionsheet == true{
            let tempImage = info[UIImagePickerController.InfoKey.originalImage] as! UIImage
            arrImages.append(tempImage)
            setupCollectionCellls()
            
        }else{
            if let videoURL = info[UIImagePickerController.InfoKey.mediaURL] as? URL{
                isVideoSelected = true
                arrVideos.append(videoURL)
                self.textFieldValidations()
                collectionview_Video.reloadData()
            }
        }
        self.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true, completion: nil)
    }
}

//MARK: - UIPickerView DataSource and Delegate Extension.
extension TreeViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return self.plotResponseData.count
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return ""//String(self.plotResponseData[row].plotId)
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        self.txtField_plotID.text = ""//String(self.plotResponseData[row].plotId)
    }
}

extension TreeViewController: ToolbarPickerViewDelegate {
    
    func didTapDone() {
        let row = self.pickerView.selectedRow(inComponent: 0)
        self.pickerView.selectRow(row, inComponent: 0, animated: false)
        self.txtField_plotID.resignFirstResponder()
    }
    
    func didTapCancel() {
        self.txtField_plotID.resignFirstResponder()
    }
}

extension TreeViewController : TreeControllerDelegate
{
    func didReceiveUpdateTreeResponse(treeResponse: ApiResource<Any>?) {
        if treeResponse?.statusCode == HttpStatusCode.getStatusCodeOk(){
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

extension TreeViewController: PlotControllerDelegate {
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?) throws {
        debugPrint("rest")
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


//
//  AdministrativeDataViewControllerExtension.swift
//  GroundCrew
//
//  Created by EmpowerMac7 on 01/11/22.
//

import Foundation

extension AdministrativeDataViewController : LookupControllerDelegate
{
    func getlookUpData(lookUPData: ApiResource<Any>?)throws {
        self.hideLoader()
        if lookUPData?.statusCode==HttpStatusCode.getStatusCodeOk(){
            do{
                if let model = lookUPData?.data{
                    try setLookupResponseData(lookupResponseData: model as? [LookupResponseData])
                    lookupResponseData = try getLookupResponseData()
                }else{
                    showAlert(title:Constants.getErrorAlertTitle()!, message: lookUPData?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
                }
            }catch{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: lookUPData?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
}

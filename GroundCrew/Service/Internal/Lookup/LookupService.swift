//
//  LookupService.swift
//  GroundCrew
//
//  Created by Mayank Modi on 01/11/22.
//

import Foundation
import OSLog

class LookupService {
    private var lookUpViewModelRequest:LookUpViewModelRequest?
    private var lookUpControllModelResponse:LookUpControllModelResponse?
    private var lookupResponseData:[LookupResponseData]?
    
    private var apiResource:ApiResource<Any>?
    private let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getLoginService()!)
    
    init(){
    }
    
    func getLookUpViewModelRequest()throws-> LookUpViewModelRequest?{
        do{
            if self.lookUpViewModelRequest != nil {

                return self.lookUpViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
        }
        
    }
    func setLookUpViewModelRequest(lookUpViewModelRequest:LookUpViewModelRequest?)throws{
        do{
            if lookUpViewModelRequest != nil {
                self.lookUpViewModelRequest = lookUpViewModelRequest
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
        
    }
    
    
    func getLookUpDataFromAPI(completion:@escaping(Result<Data, APIError>) -> Void){
            
        CENetworkService().performRequest(url: API.BASE_URL+API.LoookUp, requestMethod: .get,completion: completion)
    }
    
    func getLookupData()throws{
        do{
            let lookupModel = try SQLiteSqlQuery.shareInstance.getAllLookUPData()
            var arrLookupResponseData = [LookupResponseData]()
            for i in 0..<lookupModel.count{
                let lookupResponseData = LookupResponseData()
                lookupResponseData.id = Int(lookupModel[i].id)
                lookupResponseData.categoryId = Int(lookupModel[i].categoryId)
                lookupResponseData.value = lookupModel[i].value
                lookupResponseData.valueType = lookupModel[i].valueType
                lookupResponseData.createdAt = lookupModel[i].createdAt
                lookupResponseData.updatedAt = lookupModel[i].updatedAt
                lookupResponseData.deletedAt = lookupModel[i].deletedAt

                arrLookupResponseData.append(lookupResponseData)
            }
            try setLookupResponseData(lookupResponseData: arrLookupResponseData)
            try setApiResource(apiResource: ApiResource.success(data: try getLookupResponseData()!, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getPlotListSuccessfullMessage()!))
            
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorMessage!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: ServiceMessage.getTreeNotSavedMessage()!))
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
    
    func getApiResource()throws -> ApiResource<Any>{
        do{
            if self.apiResource != nil {
                return self.apiResource!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
    }
    
    func setApiResource(apiResource: ApiResource<Any>?)throws{
        do{
            if apiResource != nil {
                self.apiResource = apiResource
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}

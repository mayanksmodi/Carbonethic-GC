//
//  LookupRepository.swift
//  GroundCrew
//
//  Created by Mayank Modi on 01/11/22.
//

import Foundation
import OSLog

class LookupRepository
{
    private var lookupService: LookupService?
    private var lookupController: LookupController?
    private var lookUpViewModelRequest:LookUpViewModelRequest?
    private var lookUpControllModelResponse:LookUpControllModelResponse?
    private var apiResource:ApiResource<Any>?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getLoginRepository()!)
    
    init(){
        self.lookupService = LookupService()        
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
    
    func getLookUpDataFromAPI(completion:@escaping(ApiResource<Any>) -> Void)throws{
         lookupService?.getLookUpDataFromAPI(completion: { [self] result in
            switch result {
            case .success(let data):
                guard let response = try? JSONDecoder().decode(LookUpControllModelResponse.self, from: data) else {
                    return
                }
                do{
                    try setLookUpControllModelResponse(lookUpControllModelResponse: response)
                    try self.setApiResource(apiResource: ApiResource.success(data:try self.getLookUpControllModelResponse()!, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getLoginSuccessMessage()!))
                    completion(try! getApiResource())
                }catch{
                    print("\(error)")
                }
            case .failure(let error):
                try? setApiResource(apiResource: ApiResource.error(error: error.localizedDescription, statusCode: error.code, message: error.description!))
                print("\(error)")
            }
        })
}
    
    func getLookupData()throws{
        do{
            try lookupService?.getLookupData()
            apiResource = try lookupService?.getApiResource()
            try setApiResource(apiResource: apiResource!)
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorMessage!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: ServiceMessage.getTreeNotSavedMessage()!))
        }
    }
    
    
    func setLookUpControllModelResponse(lookUpControllModelResponse: LookUpControllModelResponse?)throws{
        do{
            if lookUpControllModelResponse != nil {
                self.lookUpControllModelResponse = lookUpControllModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getLookUpControllModelResponse()throws -> LookUpControllModelResponse?{
        do{
            if self.lookUpControllModelResponse != nil {
                return self.lookUpControllModelResponse!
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


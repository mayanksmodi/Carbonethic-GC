
import Foundation
import OSLog

class LookupController
{
    var delegate : LookupControllerDelegate?
    private var lookupRepository: LookupRepository?
    private var lookUpViewModelRequest:LookUpViewModelRequest?
    private var lookUpControllModelResponse :LookUpControllModelResponse?
    private var apiResource:ApiResource<Any>?
    let logger = Logger(subsystem:Constants.getAppName()!, category: ClassName.getLoginController()!)
    
    init(){
        self.lookupRepository = LookupRepository()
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
    
    func getLookUpDataFromAPI()throws
    {
        do {
            try lookupRepository?.getLookUpDataFromAPI(completion: { [self] (result) in
                try? self.setApiResource(apiResource: result)
                apiResource = try? getApiResource()
                let model = apiResource?.data
                try? setLookUpControllModelResponse(lookUpControllModelResponse: model as? LookUpControllModelResponse)
                lookUpControllModelResponse = try? getLookUpControllModelResponse()
                debugPrint(lookUpControllModelResponse?.data.count as Any)
                try? setLookUpDataOnLocal()
            })
        } catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getLoginApiCallErrorMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource = try? lookupRepository!.getApiResource()
        }
        
    }
    func getLookUpData()throws
    {
        do {
            try lookupRepository?.getLookupData()
            apiResource = try lookupRepository?.getApiResource()
            try setApiResource(apiResource: apiResource!)
            try self.delegate?.getlookUpData(lookUPData: try getApiResource())
        } catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getLoginApiCallErrorMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource = try? lookupRepository!.getApiResource()
            try self.delegate?.getlookUpData(lookUPData: try getApiResource())
        }
        
    }
    
    
    func setLookUpDataOnLocal()throws{
        do{
            lookUpControllModelResponse = try getLookUpControllModelResponse()
            debugPrint(lookUpControllModelResponse?.data.count as Any)
            let lookupModel = try SQLiteSqlQuery.shareInstance.getAllLookUPData()
            print("lookup model \(lookupModel.count)")
            if lookupModel.count > 0{}else{
                for i in 0..<(lookUpControllModelResponse?.data.count)!{
                    try SQLiteSqlQuery.shareInstance.saveLookupData(object: (lookUpControllModelResponse?.data[i])!)
                }
            }
        }catch ResultType.error(let errorString){
            logger.error("\(errorString!)")
            throw ResultType.error(errorString)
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
    
    func getLookUpControllModelResponse()throws -> LookUpControllModelResponse{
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
}

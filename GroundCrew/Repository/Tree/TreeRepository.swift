import Foundation
import OSLog

class TreeRepository
{
    private var treeService: TreeService?
    var treeControllerModelResponse:TreeControllerModelResponse?
    var treeViewModelRequest:TreeViewModelRequest?
    private var apiResource:ApiResource<Any>?
    private let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getTreeRepository()!)
    
    init(){
        self.treeService = TreeService()
    }
    
    func getTreeViewModelRequest()throws-> TreeViewModelRequest?{
        do{
            if self.treeViewModelRequest != nil {
                return self.treeViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
        }
        
    }
    
    func setTreeViewModelRequest(treeViewModelRequest:TreeViewModelRequest?)throws{
        
        do{
            if treeViewModelRequest != nil {
                self.treeViewModelRequest = treeViewModelRequest
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    func doSave()throws{
        do{
            try treeService?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)
            try treeService?.doSave()
            apiResource = try treeService?.getApiResource()
            try setApiResource(apiResource: apiResource!)
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getTreeSaveApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
        }
    }
    func getTreebyPlotID()throws{
        do{
            try treeService?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)
            try treeService?.getTreebyPlotID()
            apiResource = try treeService?.getApiResource()
            try setApiResource(apiResource: apiResource!)
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getTreeSaveApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorMessage!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: ServiceMessage.getTreeNotSavedMessage()!))
        }
    }
    
    func doUpdate()throws{
        do{
            try treeService?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)
            try treeService?.doUpdate()
            apiResource = try treeService?.getApiResource()
            try setApiResource(apiResource: apiResource!)
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getTreeSaveApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message:errorString!))
        }
    }
    
    func doDelete()throws{
        do{
            try treeService?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)
            try treeService?.doDelete()
            apiResource = try treeService?.getApiResource()
            try setApiResource(apiResource: apiResource!)
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getTreeSaveApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message:errorString!))
        }
    }
    
    func setTreeControllerModelResponse(treeControllerModelResponse: TreeControllerModelResponse?)throws{
        
        do{
            if apiResource != nil {
                self.treeControllerModelResponse = treeControllerModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getTreeControllerModelResponse()throws -> TreeControllerModelResponse?{
        
        do{
            if self.treeControllerModelResponse != nil {
                return self.treeControllerModelResponse!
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

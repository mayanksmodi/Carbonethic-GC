import Foundation
import OSLog

class TreeController
{
    var delegate : TreeControllerDelegate?
    
    private var treeRepository: TreeRepository?
    var treeControllerModelResponse:TreeControllerModelResponse?
    var treeViewModelRequest:TreeViewModelRequest?
    private var apiResource:ApiResource<Any>?
    private let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getTreeController()!)
    
    init(){
        self.treeRepository = TreeRepository()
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
            try treeRepository?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)
            try treeRepository?.doSave()
            apiResource  = try treeRepository?.getApiResource()
            try setApiResource(apiResource: apiResource!)
            self.delegate?.didReceiveSaveTreeResponse(treeResponse: try getApiResource())
        }catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getTreePostApiCallErrorMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource  = try treeRepository?.getApiResource()
            self.delegate?.didReceiveSaveTreeResponse(treeResponse:try getApiResource())
        }
    }
    
    func getTreebyPlotID()throws{
        do{
            try treeRepository?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)//Review changes
            try treeRepository!.getTreebyPlotID()
            apiResource = try treeRepository!.getApiResource()
            try setApiResource(apiResource: apiResource!)
            self.delegate?.didReceiveSaveTreeResponse(treeResponse: try getApiResource())
        }catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getTreePostApiCallErrorMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource = try treeRepository!.getApiResource()
            self.delegate?.didReceiveSaveTreeResponse(treeResponse:try getApiResource())
        }
    }
    
    func doUpdate()throws{
        do{
            try treeRepository?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)
            try treeRepository?.doUpdate()
            apiResource  = try treeRepository?.getApiResource()
            try setApiResource(apiResource: apiResource!)
            self.delegate?.didReceiveUpdateTreeResponse(treeResponse: try getApiResource())
        }catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getTreePostApiCallErrorMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource  = try treeRepository?.getApiResource()
            self.delegate?.didReceiveUpdateTreeResponse(treeResponse:try getApiResource())
        }
    }
   
    func doDelete()throws{
        do{
            try treeRepository?.setTreeViewModelRequest(treeViewModelRequest: try getTreeViewModelRequest()!)
            try treeRepository?.doDelete()
            apiResource  = try treeRepository?.getApiResource()
            try setApiResource(apiResource: apiResource!)
            self.delegate?.didReceiveDeleteTreeResponse(treeResponse: try getApiResource())//didReceiveUpdateTreeResponse(treeResponse: try getApiResource())
        }catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getTreePostApiCallErrorMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource  = try treeRepository?.getApiResource()
            self.delegate?.didReceiveDeleteTreeResponse(treeResponse: try getApiResource())        }
    }


    func setTreeControllerModelResponse(treeControllerModelResponse: TreeControllerModelResponse?)throws{
        do{
            if treeControllerModelResponse != nil {
                self.treeControllerModelResponse = treeControllerModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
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

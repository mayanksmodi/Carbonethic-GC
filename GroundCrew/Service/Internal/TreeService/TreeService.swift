
import Foundation
import OSLog
class TreeService {
    private var treeViewModelRequest:TreeViewModelRequest?
    private var treeControllerModelResponse:TreeControllerModelResponse?
    private var apiResource:ApiResource<Any>?
    private let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getTreeService()!)
    
    init(){
    }
    
    func getTreeViewModelRequest()throws-> TreeViewModelRequest?{
        do{
            if self.treeViewModelRequest != nil {
                return self.treeViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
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
            try SQLiteSqlQuery.shareInstance.save(object: getTreeViewModelRequest()!)
           // let treeModel = try SQLiteSqlQuery.shareInstance.getAllData()
            try setApiResource(apiResource: ApiResource.success(data:getTreeViewModelRequest()!, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getTreeSavedMessage()!))
            
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
        }
    }
    
    func getTreebyPlotID()throws{
        do{
            let id = treeViewModelRequest?.plotId
            let treeModel = try SQLiteSqlQuery.shareInstance.getAllDataForTreeList(plotId: id!)
            
            var arrTreeControllerModelResponse = [TreeControllerModelResponse]()
            for i in 0..<treeModel.count{
                let treeControllerModelResponse = TreeControllerModelResponse()
                treeControllerModelResponse.id = treeModel[i].id
                treeControllerModelResponse.plotId = treeModel[i].plotId
                treeControllerModelResponse.externalTreeId = treeModel[i].externalTreeId
                treeControllerModelResponse.objectId = treeModel[i].objectId
                treeControllerModelResponse.externalCsuId = treeModel[i].externalCsuId
                treeControllerModelResponse.customerId = treeModel[i].customerId
                treeControllerModelResponse.annualCarbonSeq = treeModel[i].annualCarbonSeq
                treeControllerModelResponse.barkBiomass = treeModel[i].barkBiomass
                treeControllerModelResponse.branchBiomass = treeModel[i].branchBiomass
                treeControllerModelResponse.deadTimberVolume = treeModel[i].deadTimberVolume
                treeControllerModelResponse.ecoType = treeModel[i].ecoType
                treeControllerModelResponse.foliageBiomass = treeModel[i].foliageBiomass
                treeControllerModelResponse.lifeTimeCarbonSeq = treeModel[i].lifeTimeCarbonSeq
                treeControllerModelResponse.liveTimberVolume = treeModel[i].liveTimberVolume
                treeControllerModelResponse.totalBiomass = treeModel[i].totalBiomass
                treeControllerModelResponse.treeHeight = treeModel[i].treeHeight
                treeControllerModelResponse.wholeStemBiomass = treeModel[i].wholeStemBiomass
                treeControllerModelResponse.ageCorrected = treeModel[i].ageCorrected
                treeControllerModelResponse.ageCounted = treeModel[i].ageCounted
                treeControllerModelResponse.carbonSequestration = treeModel[i].carbonSequestration
                treeControllerModelResponse.carbonSequestrationRate = treeModel[i].carbonSequestrationRate
                treeControllerModelResponse.cwdBottomDiameter = treeModel[i].cwdBottomDiameter
                treeControllerModelResponse.cwdTopDiameter = treeModel[i].cwdTopDiameter
                treeControllerModelResponse.diameterDbh = treeModel[i].diameterDbh
                treeControllerModelResponse.allowanceRemoval = treeModel[i].allowanceRemoval
                treeControllerModelResponse.confirmClass = treeModel[i].confirmClass
                treeControllerModelResponse.diameter = treeModel[i].diameter
                treeControllerModelResponse.allowanceRemoval = treeModel[i].allowanceRemoval
                treeControllerModelResponse.confirmClass = treeModel[i].confirmClass
                treeControllerModelResponse.diameter = treeModel[i].diameter
                treeControllerModelResponse.hardwoodClass = treeModel[i].hardwoodClass
                treeControllerModelResponse.insurance = treeModel[i].insurance
                treeControllerModelResponse.name = treeModel[i].name
                treeControllerModelResponse.siteIndex = treeModel[i].siteIndex
                treeControllerModelResponse.status = treeModel[i].status
                treeControllerModelResponse.treeLocationLatitude = treeModel[i].treeLocationLatitude
                treeControllerModelResponse.treeLocationLongitude = treeModel[i].treeLocationLongitude
                treeControllerModelResponse.treeX = treeModel[i].treeX
                treeControllerModelResponse.treeY = treeModel[i].treeY
                treeControllerModelResponse.treeZ = treeModel[i].treeZ
                treeControllerModelResponse.layer = treeModel[i].layer
                treeControllerModelResponse.species = treeModel[i].species
                treeControllerModelResponse.age = treeModel[i].age
                treeControllerModelResponse.notes = treeModel[i].notes
                //allowanceRemoval String?
                //confirmClass int64?
                //diameter Double?
                //hardwoodClass Int64?
                //insurance String?
                //name  String?
                //siteIndex Int64?
                //status String?
                //treeLocationLatitude Double?
                //treeLocationLongitude Double?
                //treeX Double?
                //treeY Double?
                //treeZ Double?
                
                arrTreeControllerModelResponse.append(treeControllerModelResponse)
            }
            try setApiResource(apiResource: ApiResource.success(data:arrTreeControllerModelResponse, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getTreeSavedMessage()!))
            
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorMessage!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: ServiceMessage.getTreeNotSavedMessage()!))
        }
    }
    
    func doUpdate()throws{
        do{
            try SQLiteSqlQuery.shareInstance.Update(object: getTreeViewModelRequest()!)
           // let updateModelID = try getTreeViewModelRequest()?.id//try SQLiteSqlQuery.shareInstance.getAllData()
            try setApiResource(apiResource: ApiResource.success(data:getTreeViewModelRequest()!, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getTreeSavedMessage()!))
            
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
        }
    }
    
    func doDelete()throws{
        do{
            try SQLiteSqlQuery.shareInstance.Delete(object: getTreeViewModelRequest()!)
            let model = try SQLiteSqlQuery.shareInstance.getAllData()
            try setApiResource(apiResource: ApiResource.success(data:model.count, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getTreeDeletedMessage()!))
            
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
        }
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
    
    func getTreeControllerModelResponse()throws-> TreeControllerModelResponse?{
        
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

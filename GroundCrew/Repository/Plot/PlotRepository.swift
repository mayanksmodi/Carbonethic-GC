import Foundation
import OSLog

class PlotRepository
{
    private var plotService: PlotService?
    private var plotControllerModelResponse: PlotControllModelResponse?
    private var apiResource:ApiResource<Any>?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getPlotRepository()!)
    private var plotResponseData:[PlotResponseData]?
    var arrPlotRecord:NSMutableArray = NSMutableArray()
    
    init(){
        self.plotService = PlotService()
    }
    
    func getRemotePlots(completion:@escaping(ApiResource<Any>) -> Void)throws
    {
        do {
            try plotService?.getRemotePlots(completion: { [self] (result) in
                try? self.setApiResource(apiResource: result)
                completion(try! getApiResource())
            })
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getLoginApiCallExceptionMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
            throw ResultType.error(errorString)
        }
    }
    
    func postRemotePlots(plotViewModelRequest : PlotViewModelRequest, completion:@escaping(ApiResource<Any>) -> Void)throws
        {
            do {
                try plotService?.postPlotDataToServerAPI(parameters: getParameterForPlotAPI(plotViewModelRequest: plotViewModelRequest), completion: { [self] (result) in
                    arrPlotRecord = NSMutableArray()
                    try? self.setApiResource(apiResource: result)
                    completion(try! getApiResource())
                })
            }catch ResultType.error(let errorString) {
                let errorMessage = RepositoryMessage.getLoginApiCallExceptionMessage(exception:errorString)
                logger.log ("\(errorMessage.debugDescription)")
                try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
                throw ResultType.error(errorString)
            }
        }
    
    func postAllSavedPlots(plotViewModelRequest : [PlotViewModelRequest],completion:@escaping(ApiResource<Any>) -> Void)throws{
        do {
            arrPlotRecord = NSMutableArray()
            for i in 0..<plotViewModelRequest.count{
                arrPlotRecord = getParameterForPlotAPI(plotViewModelRequest: plotViewModelRequest[i])
            }
            
            try plotService?.postPlotDataToServerAPI(parameters:arrPlotRecord, completion: { [self] (result) in
                arrPlotRecord = NSMutableArray()
                try? self.setApiResource(apiResource: result)
                completion(try! getApiResource())
            })
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getLoginApiCallExceptionMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
            throw ResultType.error(errorString)
        }
    }
    
    
    func getParameterForPlotAPI(plotViewModelRequest : PlotViewModelRequest) -> NSMutableArray{
            let tree = try? SQLiteSqlQuery.shareInstance.getAllTreeForPost(plotId: Int64(plotViewModelRequest.id ?? 0))
            
            let arrTreeRecord:NSMutableArray = NSMutableArray()
            var treeParam:[String : Any]? = [:]
            if tree!.count>0 {
                for i in 0..<tree!.count{
                    treeParam = ["plotId": tree![i].plotId,
                                 "externalTreeId": tree![i].externalTreeId,
                                 "species": tree![i].species,
                                 "notes": tree![i].notes!,
                                 "age": tree![i].age,
                                 "treeX": tree![i].treeX,
                                 "treeY": tree![i].treeY,
                                 "treeZ": tree![i].treeZ,
                                 "treeHeight": tree![i].treeHeight,
                                 "diameterDbh": tree![i].diameterDbh,
                                 "treeLocationLatitude": tree![i].treeLocationLatitude,
                                 "treeLocationLongitude": tree![i].treeLocationLongitude
                    ] as [String : Any]
                    arrTreeRecord.add(treeParam!)
                }
                print(arrTreeRecord)
            }
            let param:[String : Any] = ["id":plotViewModelRequest.id ?? 0,
                                        "plotId":plotViewModelRequest.externalPlotId ?? 0,
                                        "projectId":plotViewModelRequest.projectId ?? 0,
                                        "ecoType":plotViewModelRequest.ecoType ?? 0,
                                        "landscapeUnit":plotViewModelRequest.landscapeUnit ?? "",
                                        "targetElevation":plotViewModelRequest.targetElevation ?? 0.0,
                                        "targetLongitude":plotViewModelRequest.targetLongitude ?? 0.0,
                                        "otherSurveyor": plotViewModelRequest.otherSurveyor ?? "",
                                        "otherContractor": plotViewModelRequest.contractor ?? 0,
                                        "projectYear":plotViewModelRequest.projectYear ?? "",
                                        "targetLatitude":plotViewModelRequest.targetLatitude ?? 0.0,
                                        "targetHeight":plotViewModelRequest.targetHeight ?? 0.0,
                                        "gcpName":plotViewModelRequest.gcpName ?? 0,
                                        "lidarTargetPlot":plotViewModelRequest.lidarTargetPlot ?? 0,
                                        "polygonId":plotViewModelRequest.polygonId ?? 0,
                                        "fiz":plotViewModelRequest.fiz ?? "",
                                        "latitudeDd":plotViewModelRequest.latitudeDd ?? 0.0,
                                        "longitudeDd":plotViewModelRequest.longitudeDd ?? 0.0,
                                        "gridType":plotViewModelRequest.gridType ?? "",
                                        "l2PlotRadius":plotViewModelRequest.l2PlotRadius ?? 0,
                                        "l3PlotRadius":plotViewModelRequest.l3PlotRadius ?? 0,
                                        "l4PlotRadius":plotViewModelRequest.l4PlotRadius ?? 0,
                                        "l1PlotRadius":plotViewModelRequest.l1PlotRadius ?? 0,
                                        "plotSource":plotViewModelRequest.plotSource ?? 0,
                                        "surveyor":plotViewModelRequest.surveyor ?? 0,
                                        "gridSize":plotViewModelRequest.gridSize ?? 0,
                                        "relocated":plotViewModelRequest.relocated ?? 0,
                                        "tree":arrTreeRecord]
            
            arrPlotRecord.add(param)
            print(arrPlotRecord)
            return arrPlotRecord
        }
    
    
    func getPlots()throws
    {
        do {
            try plotService?.getPlot()
            plotResponseData = try plotService?.getPlotControllModelResponse()
            apiResource = try plotService?.getApiResource()
            try setApiResource(apiResource: apiResource!)
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getPlotListApiCallExceptionMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorMessage!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: ServiceMessage.getInvalidUserMessage()!))
            throw ResultType.error(errorMessage)
        }
    }
    
    func setPlotControllModelResponse(plotResponseData: [PlotResponseData]?)throws{
        
        do{
            if plotResponseData != nil {
                self.plotResponseData = plotResponseData
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getPlotControllModelResponse()throws -> [PlotResponseData]?{
        do{
            if self.plotResponseData != nil {
                return self.plotResponseData!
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


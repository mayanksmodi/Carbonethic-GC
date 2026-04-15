import Foundation
import OSLog
class PlotService {
    
    private var plotControllModelResponse:PlotControllModelResponse?
    private var apiResource:ApiResource<Any>?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getLoginService()!)
    private var plotResponseData:[PlotResponseData]?
    
    init(){
        
    }
    
    func getRemotePlots(completion:@escaping(ApiResource<Any>) -> Void)throws{
        CENetworkService().performRequest(url: API.BASE_URL+API.plotApi, requestMethod: .get, completion: { [self] result in
            switch result {
            case .success(let data):
                guard let response = try? JSONDecoder().decode(PlotControllModelResponse.self, from: data) else {
                    return
                }
                debugPrint(response)
                
                do{
                    let treeModel = try SQLiteSqlQuery.shareInstance.getAllPlots()
                    print(treeModel.count)
                    if let responseData =  response.data{
                        for i in 0..<responseData.count{
                            var ismatched = false
                            for j in 0..<treeModel.count{
                                if response.data![i].id! == treeModel[j].id{
                                    ismatched = true
                                }
                            }
                            if ismatched == false{
                                try SQLiteSqlQuery.shareInstance.savePlots(object: response.data![i])
                            }
                        }
                    }
                try setApiResource(apiResource: ApiResource.success(data:response, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getPlotListSuccessfullMessage()!))
                    completion(try getApiResource())
                }catch{
                    print("\(error)")
                }
            case .failure(let error):
                try? setApiResource(apiResource: ApiResource.error(error: error.localizedDescription, statusCode: error.code, message: error.description!))
                print("\(error)")
            }
        })
    }
    
    func postPlotDataToServerAPI(parameters :NSMutableArray, completion:@escaping(ApiResource<Any>) -> Void)throws{
        CENetworkService().performPostRequest(url: API.BASE_URL+API.uploadPlotApi, requestMethod: .post, bodyParameter: parameters, completion: { [self] result in
            switch result {
            case .success(let data):
                do{
                    guard let response = try? JSONDecoder().decode(PlotRecordResponseModel.self, from: data) else {
                        let asJSON = try JSONSerialization.jsonObject(with: data)
                        print("JSONresponse:\(asJSON)")
                        try? setApiResource(apiResource: ApiResource.error(error:ServiceMessage.getBedRequest()!, statusCode:HttpStatusCode.getStatusCodeBadRequest(), message:ServiceMessage.getErrorMessage()!))
                        completion(try! getApiResource())
                        return
                    }
                    let asJSON = try JSONSerialization.jsonObject(with: data)
                    print("JSONresponse:\(asJSON)")
                    try? setApiResource(apiResource: ApiResource.success(data:response, statusCode:response.data.statusCode, message:response.data.successMessage))
                    completion(try! getApiResource())
                }catch{
                    
                }
                break
            case .failure(let error):
                try? setApiResource(apiResource: ApiResource.error(error: error.localizedDescription, statusCode: error.code, message: error.description!))
                print("\(error)")
            }
        })
    }
    func getPlot()throws{
        
        do {
                let plotModel = try SQLiteSqlQuery.shareInstance.getAllPlots()
                
                var arrplotResponseData = [PlotResponseData]()
                for i in 0..<plotModel.count{
                    let plotResponseData = PlotResponseData()
                    plotResponseData.id = Int(plotModel[i].id)
                    plotResponseData.projectId = plotModel[i].projectId!
                    plotResponseData.landscapeUnit = plotModel[i].landscapeUnit!
                    plotResponseData.polygonId = Int(plotModel[i].polygonId)
                    plotResponseData.externalPlotId = Int(plotModel[i].externalPlotId)
                    plotResponseData.objectId = Int(plotModel[i].objectId)
                    plotResponseData.externalCsuId = Int(plotModel[i].externalCsuId)
                    plotResponseData.customerId = Int(plotModel[i].customerId)
                    plotResponseData.projectYear = plotModel[i].projectYear!
                    plotResponseData.plotNo = Int(plotModel[i].plotNo)
                    plotResponseData.plotName = plotModel[i].plotName!
                    plotResponseData.shape = plotModel[i].shape!
                    plotResponseData.status = plotModel[i].status ?? ""
                    plotResponseData.statusId = Int(plotModel[i].statusId)
                    plotResponseData.latitudeDd = Double(plotModel[i].latitudeDd)
                    plotResponseData.longitudeDd = Double(plotModel[i].longitudeDd)
                    plotResponseData.insurance = plotModel[i].insurance
                    plotResponseData.ecoType = plotModel[i].ecoType
                    plotResponseData.allowanceRemoval = plotModel[i].allowanceRemoval
                    plotResponseData.fiz = plotModel[i].fiz
                    plotResponseData.gridSize = Int(plotModel[i].gridSize)
                    plotResponseData.gridType = plotModel[i].gridType
                    plotResponseData.l1PlotRadius = Int(plotModel[i].l1PlotRadius)
                    plotResponseData.l2PlotRadius = Int(plotModel[i].l2PlotRadius)
                    plotResponseData.l3PlotRadius = Int(plotModel[i].l3PlotRadius)
                    plotResponseData.l4PlotRadius = Int(plotModel[i].l4PlotRadius)
                    plotResponseData.plotHeight = Double(plotModel[i].plotHeight)
                    plotResponseData.siteIndexTreeAge = Int(plotModel[i].siteIndexTreeAge)
                    plotResponseData.siteIndexTreeNo = Int(plotModel[i].siteIndexTreeNo)
                    plotResponseData.elevation = Double(plotModel[i].elevation)
                    plotResponseData.utmEasting = Double(plotModel[i].utmEasting)
                    plotResponseData.utmNorthing = Double(plotModel[i].utmNorthing)
                    plotResponseData.utmZone = Int(plotModel[i].utmZone)
                    plotResponseData.albersEasting = Double(plotModel[i].albersEasting)
                    plotResponseData.albersNorthing = Double(plotModel[i].albersNorthing)
                    plotResponseData.photo1 = plotModel[i].photo1
                    plotResponseData.photo2 = plotModel[i].photo2
                    plotResponseData.plotSource = Int(plotModel[i].plotSource)
                    plotResponseData.contractor = Int(plotModel[i].contractor)
                    plotResponseData.surveyor = Int(plotModel[i].surveyor)
                    plotResponseData.otherSurveyor = plotModel[i].otherSurveyor
                    plotResponseData.surveyDate = plotModel[i].surveyDate
                    plotResponseData.relocated = Int(plotModel[i].relocated)
                    plotResponseData.newLatitude = Double(plotModel[i].newLatitude)
                    plotResponseData.newLongitude = Double(plotModel[i].newLongitude)
                    plotResponseData.treeCount = Double(plotModel[i].treeCount)
                    plotResponseData.lidarTargetPlot = Int(plotModel[i].lidarTargetPlot)
                    plotResponseData.gcpName = Int(plotModel[i].gcpName)
                    plotResponseData.targetHeight = Double(plotModel[i].targetHeight)
                    plotResponseData.height = Double(plotModel[i].height)
                    plotResponseData.targetLatitude = Double(plotModel[i].targetLatitude)
                    plotResponseData.targetLongitude = Double(plotModel[i].targetLongitude)
                    plotResponseData.targetElevation = Double(plotModel[i].targetElevation)
                    plotResponseData.version = Double(plotModel[i].version)
                    plotResponseData.samplingDate = plotModel[i].samplingDate
                    plotResponseData.isActive = plotModel[i].isActive
                    plotResponseData.createdAt = plotModel[i].createdAt
                    plotResponseData.updatedAt = plotModel[i].updatedAt
                    plotResponseData.deletedAt = plotModel[i].deletedAt
                    plotResponseData.isSavedPlot = plotModel[i].isSavedPlot
                    plotResponseData.isSynced = plotModel[i].isSynced
                    plotResponseData.otherContractor = plotModel[i].otherContractor
                    arrplotResponseData.append(plotResponseData)
                }
                
                try setPlotControllModelResponse(plotResponseData: arrplotResponseData)
                try setApiResource(apiResource: ApiResource.success(data:getPlotControllModelResponse()!, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getPlotListSuccessfullMessage()!))
            
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getPlotListApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorMessage!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: ServiceMessage.getPlotListNotAvailableMessage()))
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


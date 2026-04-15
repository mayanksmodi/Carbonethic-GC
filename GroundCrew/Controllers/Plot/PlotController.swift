import Foundation
import OSLog

class PlotController
{
    var delegate : PlotControllerDelegate?
    private var plotRepository: PlotRepository?
    private var plotControllerModelResponse: PlotControllModelResponse?
    private var plotViewModelRequest: PlotViewModelRequest?
    private var apiResource:ApiResource<Any>?
    let logger = Logger(subsystem:Constants.getAppName()!, category: ClassName.getPlotController()!)
    private var plotResponseData:[PlotResponseData]?
    
    init(){
        self.plotRepository = PlotRepository()
    }
    func getPlotViewModelRequest()throws-> PlotViewModelRequest?{
        
        do{
            if self.plotViewModelRequest != nil {
                return self.plotViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
        }
    }
    
    func setPlotViewModelRequest(plotViewModelRequest:PlotViewModelRequest?)throws{
        
        do{
            if plotViewModelRequest != nil {
                self.plotViewModelRequest = plotViewModelRequest
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    func getRemotePlots()throws
    {
        do {
            try plotRepository?.getRemotePlots(completion: { [self] (result) in
                try? self.setApiResource(apiResource: result)
                try? self.delegate?.didReceiveRemotePlot(plotResponse: try getApiResource())
            })
        } catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getLoginApiCallErrorMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource = try plotRepository!.getApiResource()
            try? self.delegate?.didReceiveRemotePlot(plotResponse: try getApiResource())
        }
    }
    
    
    func getPlots()throws{
        do {
            try plotRepository?.getPlots()
            plotResponseData = try plotRepository!.getPlotControllModelResponse()
            apiResource = try plotRepository!.getApiResource()
            try setApiResource(apiResource: apiResource!)
            try self.delegate?.didReceivePlotListResponse(plotListResponse: try getApiResource())
        } catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getPlotListApiCallErrorMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try self.delegate?.didReceivePlotListResponse(plotListResponse:apiResource)
        }
    }
    
    func postAllSavedPlots(plotViewModelRequest : [PlotViewModelRequest])throws{
        do {
            try plotRepository?.postAllSavedPlots(plotViewModelRequest: plotViewModelRequest, completion: { [self] (result) in
                try? self.setApiResource(apiResource: result)
                try? self.delegate?.didReceiveRemotePlot(plotResponse: try getApiResource())
            })
        } catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getLoginApiCallErrorMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource = try plotRepository!.getApiResource()
            try? self.delegate?.didReceiveRemotePlot(plotResponse: try getApiResource())
        }
    }
    func postRemotePlots(plotViewModelRequest :PlotViewModelRequest)throws
    {
        do {
            try plotRepository?.postRemotePlots(plotViewModelRequest: plotViewModelRequest, completion: { [self] (result) in
                try? self.setApiResource(apiResource: result)
                try? self.delegate?.didReceiveRemotePlot(plotResponse: try getApiResource())
            })
        } catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getLoginApiCallErrorMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource = try plotRepository!.getApiResource()
            try? self.delegate?.didReceiveRemotePlot(plotResponse: try getApiResource())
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


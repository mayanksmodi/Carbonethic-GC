import Foundation

protocol PlotControllerDelegate {
    func didReceivePlotListResponse(plotListResponse: ApiResource<Any>?)throws
    func didReceiveRemotePlot(plotResponse: ApiResource<Any>?)throws
}

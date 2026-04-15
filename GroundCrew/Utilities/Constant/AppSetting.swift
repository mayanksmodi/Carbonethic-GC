
import UIKit

class AppSetting {
    
//    static func getPlotIdList() ->[PlotResponseData]? {
//        
//        let plotId1 = PlotResponseData.init(plotId: 1001)
//        let plotId2 = PlotResponseData.init(plotId: 1002)
//        let plotId3 = PlotResponseData.init(plotId: 1003)
//        let plotId4 = PlotResponseData.init(plotId: 1004)
//        let plotId5 = PlotResponseData.init(plotId: 1005)
//        let plotId6 = PlotResponseData.init(plotId: 1006)
//        
//        var PlotResponseData = [PlotResponseData]()
//        PlotResponseData.append(plotId1)
//        PlotResponseData.append(plotId2)
//        PlotResponseData.append(plotId3)
//        PlotResponseData.append(plotId4)
//        PlotResponseData.append(plotId5)
//        PlotResponseData.append(plotId6)
//        return PlotResponseData
//    }
    
    static func getLimitOfImages()->Int {
        return 10
    }
    static func getLimitOfVideoInSeconds() ->Int{
        return 15
    }
    static func getDateFormat() -> String{
        return "yyyyMMddHHmmss"
    }
    static func getImageFileName()->String {
        return "TreeImage_"
    }
    static func getImageType()->String {
        return ".png"
    }
    static func getVideoType()->String{
        return ".MOV"
    }
    static func getVideoFolderName()->String{
        return "/video/"
    }
    static func getVideoFileName()->String{
        return "video_"
    }
    static func getVideoFolderPathPrefix()->String{
        return "/video"
    }
    static func getBlankStringValue()->String {
        return ""
    }
    static func  getDoubleDefaultValue()->Double {
        return 0.0
    }
    static func getDefaultValue()->String {
        return "0"
    }
    static func  getIntZero()->Int64{
        return 0
    }
    static func  getIntegerZero()->Int{
        return 0
    }
    static func getIntOne()->Int64 {
        return 1
    }
    static func getdoubleZero()->Double {
        return 0.0
    }
    static func getPlotId()-> String {
        return "plotId";
    }
    static func getProcessedImage()->String {
        return "processedImage";
    }
    static func getConvertedFile()->String {
        return "convertedfile";
    }
    static func getImageTypePNG()->String {
        return ".png"
    }
    static func getPanaromicImage()->String {
        return "PanaromicImage"
    }
    static func getCrownImage()->String {
        return "CrownImage"
    }
    static func getPlotSource()->Int {
        return 1001
    }
    static func getPlotRelocated()->Int {
        return 1002
    }
    static func getContractor()->Int {
        return 1003
    }
    static func getSurveyor()->Int {
        return 1004
    }
    static func getPlotRadius()->Int {
        return 1005
    }
    static func getLidartargetPlot()->Int {
        return 1006
    }
    static func getTreeLayer()->Int {
        return 1007
    }
    static func getSpecies()->Int {
        return 1008
    }
    static func getSiteIndexTree()->Int {
        return 1009
    }
    static func getRequestDateFormate()->String {
        return "yyyy-MM-dd"
    }
    static func getServerDateFormate()->String {
        return "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
    }
    static func getOtherCompany()->String {
        return "Other Company"
    }
    static func getOther()->String {
        return "Other"
    }
    
    
}

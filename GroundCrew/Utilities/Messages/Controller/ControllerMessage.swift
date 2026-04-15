
import UIKit



class ControllerMessage {
    
    static func getLoginApiCallErrorMessage(exception:String?) ->String? {
        return "Exception in call login API at LoginController. \(exception ?? Constants.getEmptyValue()!)"
    }
    static func getTreePostApiCallErrorMessage(exception:String?)->String? {
        return "Exception in call Post Tree API at TreeController. \(exception ?? Constants.getEmptyValue()!)"
    }
    static func getTreeListApiCallErrorMessage(exception:String?)->String? {
        return "Exception in call Get Tree list API at TreeController. \(exception ?? Constants.getEmptyValue()!)"
    }
    static func getPlotListApiCallErrorMessage(exception:String?) ->String? {
        return "Exception in call Plot List API at PlotController. \(exception ?? Constants.getEmptyValue()!)"
    }
}



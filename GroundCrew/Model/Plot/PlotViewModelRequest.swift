
import Foundation

class PlotViewModelRequest : PlotBaseModel
{
    var treeData:[Tree]?
    
    func settreeData(treeData:[Tree]?)throws{
        do{
            if treeData != nil {
                self.treeData = treeData!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
}



import Foundation

protocol TreeControllerDelegate {
    func didReceiveSaveTreeResponse(treeResponse: ApiResource<Any>?)
    func didReceiveUpdateTreeResponse(treeResponse: ApiResource<Any>?)
    func didReceiveDeleteTreeResponse(treeResponse: ApiResource<Any>?)

}

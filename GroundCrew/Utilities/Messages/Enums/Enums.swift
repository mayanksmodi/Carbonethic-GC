
import Foundation
import UIKit

enum ResultType:Error {
    case success
    case error(String?)
}

enum Storyboard: String {
    case LoginViewController = "LoginViewController"
    case TreeView = "TreeView"
    case HomeView = "HomeView"
    case PlotListView = "PlotListView"
    case AddTreeView = "AddTreeView"
    case InboxView = "InboxView"
    case SavedFormView = "SavedFormView"
    case SurveyForm = "SurveyForm"
    
    var filename: String {
        switch self {
        default: return rawValue
        }
    }
}

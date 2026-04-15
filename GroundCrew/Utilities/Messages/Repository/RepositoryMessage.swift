//
//  RepositoryMessage.swift
//  GroundCrew
//
//  Created by Mayank Modi on 03/10/22.
//

import UIKit

class RepositoryMessage {
    
    static func getInvalidUserMessage()->String?{
        return "Invalid credentials.";
    }
    
    static func getLoginApiCallExceptionMessage(exception:String?) ->String?{
        return "Exception in call login API at LoginRepository. \(exception ?? Constants.getEmptyValue()!)"
    }
    
    static func getTreeSaveApiCallExceptionMessage(exception:String?) ->String? {
        return "Exception in call login API at TreeRepository. \(exception ?? Constants.getEmptyValue()!)"
    }
    static func getInvalidTreeDataMessage()->String? {
        return "Invalid tree record is inserted.";
    }
    
    static func getTreeListApiCallExceptionMessage(exception:String?) ->String? {
        return "Exception in call Get Tree list API at TreeRepository. \(exception ?? Constants.getEmptyValue()!)"
    }
    static func getPlotListApiCallExceptionMessage(exception:String?) ->String?{
        return "Exception in call Plot List API at PlotListRepository. \(exception ?? Constants.getEmptyValue()!)"
    }
}

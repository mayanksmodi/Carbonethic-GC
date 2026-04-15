//
//  APIConstant.swift
//  GroundCrew
//
//  Created by Mayank Modi on 02/11/22.
//

import Foundation

struct API {
    static let BASE_URL = "https://gqmp7sovt8.execute-api.us-west-2.amazonaws.com/Prod"
    static let LoookUp = "/v1/look/up?actorType=user&actionType=getLookup&eventType=get"
    static let plotApi = "/v1/plot?actorType=user&actionType=getPlot&eventType=get"
    static let savePlotApi = "/v1/plot?actorType=user&actionType=getPlot&eventType=get"
    static let uploadPlotApi = "/v1/plot?actorType=user&actionType=postPlot&eventType=post"
    static let updateResource = "updateResource"
    static let updateplots = "updateplots"
    static let getAddTreeData = "addTreeData"
    static let getEditTreeData = "editTreeData"
    static let updateTree = "updateTree"
    static let updateAllplots = "updateAllplots"
    static let updateplotsSyncInfo = "updateplotsSyncInfo"
    static let updateInboxSave = "updateInboxSave"
    
}

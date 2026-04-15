//
//  PlotRecordResponseModel.swift
//  GroundCrew
//
//  Created by Mayank Modi on 07/11/22.
//

import Foundation

// MARK: - Welcome
class PlotRecordResponseModel: Codable {
    let data: PlotRecordModel

    init(data: PlotRecordModel) {
        self.data = data
    }
}

// MARK: - DataClass
class PlotRecordModel: Codable {
    let statusCode: Int
    let successMessage: String
    let insertedPlotAndTreeData: [PlotRecord]

    init(statusCode: Int, successMessage: String, insertedPlotAndTreeData: [PlotRecord]) {
        self.statusCode = statusCode
        self.successMessage = successMessage
        self.insertedPlotAndTreeData = insertedPlotAndTreeData
    }
}

// MARK: - Plot
class PlotRecord: Codable {
    let id: Int?
    let plotId: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case plotId
    }

    init(id: Int,plotId: Int) {
        self.id = id
        self.plotId = plotId
       
    }
}



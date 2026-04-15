//
//  LookUpControllModelResponse.swift
//  GroundCrew
//
//  Created by Mayank Modi on 01/11/22.
//

import Foundation

// MARK: - Welcome
class LookUpControllModelResponse: Codable {
    let data: [LookupResponseData]

    init(data: [LookupResponseData]) {
        self.data = data
    }
}

// MARK: - Datum
class LookupResponseData: LookUpBaseModel {

    enum CodingKeys: String, CodingKey {
        case id
        case categoryId
        case value, valueType
        case descriptions
        case createdAt, updatedAt, deletedAt
    }
}


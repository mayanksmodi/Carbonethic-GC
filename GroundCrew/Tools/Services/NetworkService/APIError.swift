//
//  APIError.swift
//  Carbon Ethic
//
//  Created by Mayank Modi on 13/09/22.
//

import Foundation

class APIError: Error {

    var code: Int?
    var errorDescription: String? { return description }
    var description: String?

    init(description: String, code: Int?) {
        self.description = description
        self.code = code
    }

    init(_ error: Error) {
        self.code = error.code
        self.description = error.localizedDescription
    }

}

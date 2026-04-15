//
//  Error.swift
//  Carbon Ethic
//
//  Created by Mayank Modi on 12/09/22.
//

import Foundation

extension Error {
    var code: Int { return (self as NSError).code }
    var domain: String { return (self as NSError).localizedDescription }
}

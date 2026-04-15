//
//  lookupControllerDelegate.swift
//  GroundCrew
//
//  Created by Mayank Modi on 01/11/22.
//

import Foundation
import UIKit

protocol LookupControllerDelegate: AnyObject {
    func getlookUpData(lookUPData: ApiResource<Any>?)throws
}

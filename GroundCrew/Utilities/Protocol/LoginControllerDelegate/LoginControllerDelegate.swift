//
//  LoginControllerDelegate.swift
//  GroundCrew
//
//  Created by Mayank Modi on 04/10/22.
//

import Foundation

protocol LoginControllerDelegate {
    func didReceiveLoginResponse(loginResponse: ApiResource<Any>?)
}

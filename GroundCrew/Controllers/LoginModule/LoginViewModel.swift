//
//  LoginViewModel.swift
//  Carbon Ethicc
//
//  Created by Mayank Modi on 12/09/22.
//

import Foundation

class LoginViewModel {
    func loginUserWith(data:AuthDetails,completion:@escaping(LoginDataModel?) -> Void){
        guard
            let email = data.email,
            let pwd = data.password else {
            return
        }
        APIRequestServices().loginUserWith(email: email, password: pwd) {(result) in
            switch result {
            case .success(let data):
            guard let response = try? JSONDecoder().decode(LoginDataModel.self, from: data) else {
                completion(nil)
                return
            }
               // saveLoginData(response.customerAccessToken!)
                UserDefaults.standard.set(true, forKey: User.isLoggedIn.rawValue)
                completion(response)
            case .failure:
                completion(nil)
               }
        }
    }
}

//
//  CENetworkService.swift
//  Carbon Ethic
//
//  Created by Mayank Modi on 13/09/22.
//

import Foundation
import Alamofire

protocol CENetworkServiceProtocol {

    func request<Parameter: Codable, Response: Codable>(url: String, bodyParameter: Parameter?, requestMethod: RequestMethod, responseType: Response.Type, completion: @escaping (Result<Response, APIError>) -> Void)
    
}

class CENetworkService: CENetworkServiceProtocol {
    
    func request<Parameter: Codable, Response: Codable>(url: String, bodyParameter: Parameter?, requestMethod: RequestMethod, responseType: Response.Type, completion: @escaping (Result<Response, APIError>) -> Void) {
        
        AF.request(url, method: requestMethod.httpMethod, parameters: bodyParameter, headers: nil).responseJSON { (response) in
            switch response.result {
            
            case .success:
                guard let responseData = response.data, response.response?.statusCode == 200 else {
                    completion(.failure(APIError(description: "SOMETHING_WENT_WRONG".localized(), code: response.response?.statusCode)))
                    return
                }
                
                do {
                    let dataObject = try JSONDecoder().decode(Response.self, from: responseData)
                    completion(.success(dataObject))
                    
                } catch(let error) {
                    completion(.failure(APIError(error)))
                }
                
            case .failure(let error):
                completion(.failure(APIError(error)))
            }
        }
    }
    func performRequest(url: String, requestMethod: RequestMethod, completion: @escaping (Result<Data, APIError>) -> Void) {
        //HTTPHeaders.ReqHeader()
        debugPrint(url)
        AF.request(url, method:.get, encoding: JSONEncoding.prettyPrinted, headers:HTTPHeaders.ReqHeader()).validate(statusCode: 200..<500).responseData { response in
            switch response.result {
            case .success(let data):
                do{
                    let asJSON = try JSONSerialization.jsonObject(with: data)
                    print("JSONresponse:\(asJSON)")
                    completion(.success(data))
                }catch{
                    print("Error while decoding response:\(error)")
                }
            case.failure(let error):
                completion(.failure(APIError(error)))
            }
        }
    }
    
    func performPostRequest(url: String, requestMethod: RequestMethod, bodyParameter: NSMutableArray, completion: @escaping (Result<Data, APIError>) -> Void) {
            debugPrint(url)
            let dat = try? JSONSerialization.data(withJSONObject: bodyParameter, options: JSONSerialization.WritingOptions.prettyPrinted)
            let str = String(data: dat!, encoding: String.Encoding.utf8)
            let asJSON = try? JSONSerialization.jsonObject(with: dat!)
            debugPrint(str!)
            print("JSONresponse:\(asJSON ?? "")")
            let url = URL(string: url)
            var request = URLRequest(url: url!)
            request.httpMethod = requestMethod.httpMethod.rawValue
            request.httpBody = try! JSONSerialization.data(withJSONObject: bodyParameter, options: [])
            request.headers = HTTPHeaders.ReqHeader()
            AF.request(request).responseData { response in
                switch response.result {
                case .success(let data):
                    do{
                        let asJSON = try JSONSerialization.jsonObject(with: data)
                        print("JSONresponse:\(asJSON)")
                        completion(.success(data))
                    }catch{
                        print("Error while decoding response:\(error)")
                    }
                case.failure(let error):
                    completion(.failure(APIError(error)))
                }
            }.responseString { response in
                print("Success: \(response.result)")
        }
    }
    
}

public enum RequestMethod: String {
    case get
    case post
    case delete
    case put
}

extension RequestMethod {
    var httpMethod: HTTPMethod {
        let returnValue: HTTPMethod
        switch self {
        case .get:
            returnValue = HTTPMethod.get
        case .post:
            returnValue = HTTPMethod.post
        case .delete:
            returnValue = HTTPMethod.delete
        case .put:
            returnValue = HTTPMethod.put
        }
        return returnValue
    }
}
extension HTTPHeaders {
    static func ReqHeader() -> HTTPHeaders {
//        let plainString = "\(String(describing: ApiConstants.Username)):\(String(describing: ApiConstants.Password))" as NSString
//        let plainData = plainString.data(using: String.Encoding.utf8.rawValue)
//        let accessToken = (plainData?.base64EncodedString())!
//        let reqHeader:HTTPHeaders = [HeaderKey.Authorization: "Basic "+accessToken]
        let reqHeader:HTTPHeaders = [HeaderKey.Authorization: "Bearer test"]
        return reqHeader
    }
}

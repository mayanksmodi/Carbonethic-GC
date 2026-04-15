
import Foundation
import OSLog
class LoginService {
    
    private var loginViewModelRequest:LoginViewModelRequest?
    private var loginControllerModelResponse:LoginControllerModelResponse?
    private var apiResource:ApiResource<Any>?
    private let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getLoginService()!)
    
    init(){
    }
    
    func getLoginViewModelRequest()throws-> LoginViewModelRequest{
        do{
            if self.loginViewModelRequest != nil {
                return self.loginViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
        }
        
    }
    
    func setLoginViewModelRequest(loginViewModelRequest:LoginViewModelRequest?)throws{
        do{
            if loginViewModelRequest != nil {
                self.loginViewModelRequest = loginViewModelRequest
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    func doLogin()throws{
        do{
            if UserCredential.getAdminEmail()! == loginViewModelRequest?.email?.lowercased() && UserCredential.getAdminPassword()! == loginViewModelRequest?.password{
                try setLoginControllerModelResponse(loginControllerModelResponse: LoginControllerModelResponse(userName: UserCredential.getUserName()!, email: UserCredential.getAdminEmail()!))
                try setApiResource(apiResource: ApiResource.success(data:try getLoginControllerModelResponse()!, statusCode: HttpStatusCode.getStatusCodeOk(), message: ServiceMessage.getLoginSuccessMessage()!))
            }else{
                throw ResultType.error(ServiceMessage.getInvalidUserMessage())
            }
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getLoginApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: ServiceMessage.getInvalidUserMessage()!))
        }
    }
    
    func setLoginControllerModelResponse(loginControllerModelResponse: LoginControllerModelResponse?)throws{
        do{
            if loginControllerModelResponse != nil {
                self.loginControllerModelResponse = loginControllerModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getLoginControllerModelResponse()throws -> LoginControllerModelResponse?{
        do{
            if self.loginControllerModelResponse != nil {
                return self.loginControllerModelResponse!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
    }
    
    func getApiResource()throws -> ApiResource<Any>{
        do{
            if self.apiResource != nil {
                return self.apiResource!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
    }
    
    func setApiResource(apiResource: ApiResource<Any>?)throws{
        do{
            if apiResource != nil {
                self.apiResource = apiResource
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}

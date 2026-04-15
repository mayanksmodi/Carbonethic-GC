
import Foundation
import OSLog

class LoginRepository
{
    private var loginService: LoginService?
    private var loginValidator: LoginValidator?
    private var loginControllerModelResponse:LoginControllerModelResponse?
    private var loginViewModelRequest:LoginViewModelRequest?
    private var apiResource:ApiResource<Any>?
    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getLoginRepository()!)
    
    init(){
        self.loginService = LoginService()
        self.loginValidator = LoginValidator()
    }
    
    func getLoginViewModelRequest()throws-> LoginViewModelRequest?{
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
            
    func doLogin()throws
    {
        do {
            try loginValidator?.Validate(loginViewModelRequest: getLoginViewModelRequest()!)
            try loginService?.setLoginViewModelRequest(loginViewModelRequest: getLoginViewModelRequest())
            try loginService?.doLogin()
            apiResource = try loginService?.getApiResource()
            try setApiResource(apiResource: apiResource!)
        }catch ResultType.error(let errorString) {
            let errorMessage = RepositoryMessage.getLoginApiCallExceptionMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            try setApiResource(apiResource: ApiResource.error(error:errorString!, statusCode: HttpStatusCode.getStatusCodeBadRequest(), message: errorString!))
            throw ResultType.error(errorString)
        }
    }
    
    func getControllerModelResponse()throws -> LoginControllerModelResponse{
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


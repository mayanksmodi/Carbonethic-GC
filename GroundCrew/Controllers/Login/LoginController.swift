
import Foundation
import OSLog

class LoginController
{
    var delegate : LoginControllerDelegate?
    private var loginRepository: LoginRepository?
    private var loginViewModelRequest:LoginViewModelRequest?
    private var loginControllerModelResponse :LoginControllerModelResponse?
    private var apiResource:ApiResource<Any>?
    let logger = Logger(subsystem:Constants.getAppName()!, category: ClassName.getLoginController()!)
    
    init(){
        self.loginRepository = LoginRepository()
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
    
    func onLoginButtonClick()throws
    {
        do {
            try loginRepository?.setLoginViewModelRequest(loginViewModelRequest:getLoginViewModelRequest())
            try loginRepository?.doLogin()
            apiResource = try loginRepository!.getApiResource()
            try setApiResource(apiResource: apiResource!)
            self.delegate?.didReceiveLoginResponse(loginResponse: try getApiResource())
        } catch ResultType.error(let errorString) {
            let errorMessage = ControllerMessage.getLoginApiCallErrorMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            apiResource = try loginRepository!.getApiResource()
            self.delegate?.didReceiveLoginResponse(loginResponse:try getApiResource())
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

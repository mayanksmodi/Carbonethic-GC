
import Foundation
import OSLog

class LoginValidator {
    
    var loginViewModelRequest:LoginViewModelRequest?
    var validationResult:ValidationResult?

    let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getLoginValidator()!)
    
    init(){
        
    }
    
    func Validate(loginViewModelRequest: LoginViewModelRequest)throws{
        
        do {
            if(!loginViewModelRequest.email!.isValidEmail)
            {
                try setValidationResult(validationResult: ValidationResult(success: false, error:ServiceMessage.getInvalidEmailMessage()!))
                throw ResultType.error(ServiceMessage.getInvalidEmailMessage()!)
            }else if(!loginViewModelRequest.password!.isValidPassword)
            {
                try setValidationResult(validationResult: ValidationResult(success: false, error:ServiceMessage.getInvalidPasswordMessage()!))
                throw ResultType.error(ServiceMessage.getInvalidPasswordMessage()!)
            }else
            {
                try setValidationResult(validationResult: ValidationResult(success: true, error: Constants.getEmptyValue()!))
            }
            
        }catch ResultType.error(let errorString){
            let errorMessage = RepositoryMessage.getLoginApiCallExceptionMessage(exception:errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
    }
    
    func setValidationResult(validationResult: ValidationResult?)throws{
        do{
            if validationResult != nil {
                self.validationResult = validationResult
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getValidationResult()throws -> ValidationResult?{
        
        do{
            if self.validationResult != nil {
                return self.validationResult!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
    }
    
}

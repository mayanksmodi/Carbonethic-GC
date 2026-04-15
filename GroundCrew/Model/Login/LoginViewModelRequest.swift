
import Foundation

class LoginViewModelRequest : LoginBaseModel
{
    var password: String?
   
    init(email:String?,password:String?) {
        super.init(email: email)
        self.password = password
    }
    
    func setPassword(password:String?)throws{
        do{
            if password != nil {
                self.password = password
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
}

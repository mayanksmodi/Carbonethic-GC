

import Foundation

class LoginBaseModel : Encodable
{
    var email:String?
    
    init(email:String?) {
        self.email = email
    }
    
    func setEmail(email:String?)throws{
        do{
            if email != nil {
                self.email = email
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}

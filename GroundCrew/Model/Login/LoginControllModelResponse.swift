
import Foundation

class LoginControllerModelResponse : Decodable
{
    var userName: String?
    var email: String?
    
    init(userName:String?,email:String?) {
        self.userName = userName!
        self.email = email!
    }

    enum CodingKeys: String, CodingKey {
        case userName
        case email
    }
    
    func setemail(email:String?)throws{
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
    
    func setUserName(userName:String?)throws{
        do{
            if userName != nil {
                self.userName = userName
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}


import Foundation

class ValidationResult:Decodable {
    
    let success: Bool
    let error : String?

    init(success:Bool,error:String) {
        self.success   = success
        self.error    = error
    }
}

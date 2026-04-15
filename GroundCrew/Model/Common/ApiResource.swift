
import Foundation

class ApiResource<T> {
    
    var data: T?
    var error: String?
    var statusCode: Int?
    var message: String?
    
    init (data: T,statusCode: Int,message: String) {
        self.data = data
        self.statusCode = statusCode
        self.message = message
    }
    
    init (error: String,statusCode: Int,message: String) {
        self.error = error
        self.statusCode = statusCode
        self.message = message
    }
    
    static func success(data:T,statusCode:Int,message:String)->ApiResource{
        return ApiResource(data: data, statusCode: statusCode, message: message)
    }
    
    static func error(error:String,statusCode:Int,message:String)->ApiResource{
        return ApiResource(error: error, statusCode: statusCode, message: message)
    }
    
    // method that return T type variable
    func getData() -> T {
        return self.data!
    }
}


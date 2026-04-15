
import UIKit


class ServiceMessage {
    
    static func getInvalidCharacterMessage() -> String? {
        return " Use Lower Case in email."
    }
    static func getInvalidUserMessage() -> String? {
        return "User does not exist with entered credentials."
    }
    static func getInvalidEmailMessage() -> String? {
        return "Entered email is invalid."
    }
    static func getInvalidPasswordMessage() -> String? {
        return "Password must contain 8–16 characters that include atleast 1 uppercase character, 1 lowercase character, 1 number, and 1 special character."
    }
    static func getInvalidSetRequestModelMessage() -> String? {
        return "Invalid set Request."
    }
    static func getInvalidGetRequestModelMessage() -> String? {
        return "Invalid get Request."
    }
    static func getInvalidSetResponseModelMessage() -> String? {
        return "Invalid set Response."
    }
    static func getInvalidGetResponseModelMessage() -> String? {
        return "Invalid get Response."
    }
    static func getAuthenticationFailedMessage() -> String? {
        return "Authentication Failed."
    }
    static func getLoginSuccessMessage() -> String? {
        return "Login successfully."
    }
    
    static func getLoginApiCallExceptionMessage(exception:String?) -> String? {
        return "Exception in call login API at LoginService \(String(describing: exception))"
    }
    
    static func getTreeNotSavedMessage() -> String? {
        return "Tree record is not inserted."
    }
    static func getExternalTreeIdNotBeingSameMessage() -> String? {
        return "Tree ID should be unique."
    }
    
    static func getTreeApiCallExceptionMessage(exception:String?) -> String? {
        return "Exception in call save Tree API at TreeService \(exception ?? Constants.getEmptyValue()!)"
    }
    
    static func getTreeListApiCallExceptionMessage(exception:String?) -> String? {
        return "Exception in call Get Tree list API at TreeService\(String(describing: exception))"
    }
    
    static func getTreeListErrorMessage() -> String? {
        return "Error in getting tree list."
    }
    static func getPlotListApiCallExceptionMessage(exception:String?) -> String? {
        return "Exception in call get Plot List API at PlotService \(String(describing: exception))"
    }
    
    static func getPlotListNotAvailableMessage() -> String {
        return "Plot list not avilable."
    }
    static func getPlotListSuccessfullMessage() -> String? {
        return "Plot list get successfully."
    }
    static func getTreeSavedMessage() -> String? {
        return "Tree record added successfully."
    }
    static func getInvalidLocationRequestMessage() -> String? {
        return "Invalid Location Request."
    }
    static func getTreeUpdateMessage() -> String? {
        return "Tree record Updated Successfully."
    }
    static func getTreeUpdateErrorMessage() -> String? {
        return "Tree record not updated."
    }
    static func getTreeDeletedMessage() -> String? {
        return "Tree record deleted successfully."
    }
    static func getPlotSavedMessage() -> String? {
        return "FORM SAVED in local successfully."
    }
    static func getFormsSyncedMessage() -> String? {
            return "All the Forms have been successfully synced."
    }
    static func getErrorMessage() -> String? {
            return "A technical problem is occurred please contact with carbonethic support team."
    }
    static func getBedRequest() -> String? {
            return "Bad Request"
    }
}





import UIKit

extension UITextField {
    
    func isEmpty() -> Bool {
        guard let textString = self.text?.trimmingCharacters(in: .whitespaces), textString.count > 0  else { return true }
        return false
    }
   
    func isValidEmail(email: String) -> Bool {
       
       var returnValue = true
       let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
       
       do {
           let regex = try NSRegularExpression(pattern: emailRegEx)
           let nsString = email as NSString
           let results = regex.matches(in: email, range: NSRange(location: 0, length: nsString.length))
           
           if results.count == 0
           {
               returnValue = false
           }
           
       } catch let error as NSError {
           print("invalid regex: \(error.localizedDescription)")
           returnValue = false
       }
       
       return  returnValue
   }
    
    func isValidPassword(passsword: String) -> Bool {
       
       var returnValue = true
       let passwordRegx = "^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&<>*~:`-]).{8,}$"
       
       do {
           let regex = try NSRegularExpression(pattern: passwordRegx)
           let nsString = passsword as NSString
           let results = regex.matches(in: passsword, range: NSRange(location: 0, length: nsString.length))
           
           if results.count == 0
           {
               returnValue = false
           }
           
       } catch let error as NSError {
           print("invalid regex: \(error.localizedDescription)")
           returnValue = false
       }
       return  returnValue
   }
    
    func setCEPlaceholderFontAndColor() {
        let attributeString = [
            NSAttributedString.Key.foregroundColor: UIColor.textFieldPlaceholder,
            NSAttributedString.Key.font: FontAsset.robotoRegular.font(ofSize: 18)
        ] as [NSAttributedString.Key : Any]
        guard let placeholder = self.placeholder else { return }
        self.attributedPlaceholder = NSAttributedString(string: placeholder, attributes: attributeString)
    }
    
    func setErrorPlaceholderFontAndColor(with text:String) {
        let attributeString = [
            NSAttributedString.Key.foregroundColor: UIColor.red,
            NSAttributedString.Key.font: FontAsset.robotoRegular.font(ofSize: 16)
        ] as [NSAttributedString.Key : Any]
        guard self.placeholder != nil else { return }
        self.attributedPlaceholder = NSAttributedString(string: text, attributes: attributeString)
    }
}

//MARK: - Date Picker Method.
extension UITextField {

   func addInputViewDatePicker(target: Any, selector: Selector) {

    let screenWidth = UIScreen.main.bounds.width

    let datePicker = UIDatePicker(frame: CGRect(x: 0, y: 0, width: screenWidth, height: 216))
    datePicker.datePickerMode = .date
    datePicker.preferredDatePickerStyle = UIDatePickerStyle.wheels
    self.inputView = datePicker

    let toolBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: screenWidth, height: 44))
    let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
    let cancelBarButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelPressed))
    let doneBarButton = UIBarButtonItem(title: "Done", style: .plain, target: target, action: selector)
    toolBar.setItems([cancelBarButton, flexibleSpace, doneBarButton], animated: false)

    self.inputAccessoryView = toolBar
 }

   @objc func cancelPressed() {
     self.resignFirstResponder()
   }
}

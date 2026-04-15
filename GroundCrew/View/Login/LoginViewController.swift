
import UIKit
import Security
import OSLog

class LoginViewController: UIViewController {
    
    @IBOutlet weak var txtField_email: UITextField! {
        didSet {
            txtField_email.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var txtField_password: UITextField! {
        didSet {
            txtField_password.setCEPlaceholderFontAndColor()
        }
    }
    @IBOutlet weak var btn_secureTextPassword: UIButton!{
        didSet {
            btn_secureTextPassword.tag = 0
        }
    }
    
    @IBOutlet weak var imgView_logo: UIImageView!
    @IBOutlet weak var btn_login: CEButton!
    @IBOutlet weak var view_login: UIView!
    private var loginViewModelRequest:LoginViewModelRequest?
    private var loginControllerModelResponse :LoginControllerModelResponse?
    private var loginController:LoginController?
    let logger = Logger(subsystem:Constants.getAppName()!, category: ClassName.getLoginViewController()!)

    required init?(coder aDecoder: NSCoder) {
       super.init(coder: aDecoder)
        loginController = LoginController()
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
            return .lightContent
        }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loginController?.delegate = self
//        self.txtField_email.text = "mmodi@gmail.com"
//        self.txtField_password.text = "Mayank@123"
        [txtField_email, txtField_password]
            .forEach({ $0.addTarget(self, action: #selector(editingChanged), for: .allEvents) })
        view_login.roundCorners(viewname: view_login, radius: 50)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    @objc func editingChanged(_ textField: UITextField) {
        textFieldValidations()
    }
    
    private func textFieldValidations() {
        btn_login.isSelected = !txtField_email.isEmpty() && !txtField_password.isEmpty()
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
   
    @IBAction func securePasswordClicked(_ sender: UIButton) {
        if txtField_password.isSecureTextEntry {
            btn_secureTextPassword.setImage(.eyeClose, for: .normal)
            txtField_password.isSecureTextEntry = false
        } else {
            btn_secureTextPassword.setImage(.eyeOpen, for: .normal)
            txtField_password.isSecureTextEntry = true
        }
    }
   
    @IBAction func loginBtnAction(){
        self.view.endEditing(true)
        guard
            let email = txtField_email.text,
            let password = txtField_password.text else {
            return
        }
        do{
            let loginViewModelRequest = LoginViewModelRequest(email: email, password: password)
            try setLoginViewModelRequest(loginViewModelRequest: loginViewModelRequest)
            try loginController?.setLoginViewModelRequest(loginViewModelRequest:getLoginViewModelRequest())
            try loginController?.onLoginButtonClick()
        }catch{
            logger.log("\(ServiceMessage.getAuthenticationFailedMessage()!)")
            showAlert(title:Constants.getErrorAlertTitle()!, message:ServiceMessage.getAuthenticationFailedMessage(), buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
}

extension LoginViewController : UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        return true
    }
}

extension LoginViewController : LoginControllerDelegate
{
    func didReceiveLoginResponse(loginResponse: ApiResource<Any>?){
    
        if loginResponse?.statusCode==HttpStatusCode.getStatusCodeOk(){
            let homeView: HomeViewController = UIStoryboard(name: Storyboard.HomeView.rawValue, bundle: nil).controller()
            self.navigationController?.pushViewController(homeView, animated: true)
        }else{
            showAlert(title:Constants.getErrorAlertTitle()!, message: loginResponse?.error, buttonTitles: [Constants.getOkAlertTitle()!], preferredStyle:.alert)
        }
    }
}

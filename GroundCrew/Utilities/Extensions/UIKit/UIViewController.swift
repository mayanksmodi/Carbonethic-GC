
import UIKit

extension UIViewController {
    
    var window: UIWindow? {
        if #available(iOS 13, *) {
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let delegate = windowScene.delegate as? SceneDelegate, let window = delegate.window else { return nil }
            return window
        }
        
        guard let delegate = UIApplication.shared.delegate as? AppDelegate, let window = delegate.window else { return nil }
        return window
    }
    
    func showLoader(with message: String = Constants.getEmptyValue()!) {
        DispatchQueue.main.async { [self] in
            ZJMProgressView.showProgressOnView(self.view, withTitle: message)
            view.isUserInteractionEnabled = false
        }
    }
    
    func hideLoader() {
        DispatchQueue.main.async { [self] in
            ZJMProgressView.hideProgressView()
            view.isUserInteractionEnabled = true
        }
    }
    
    func showAlert(title: String? = nil, message: String? = nil, buttonTitles: [String], destructiveButtonIndex: Int = -1, cancelButtonIndex: Int = -1, preferredStyle: UIAlertController.Style = .alert, alertViewButtonTapBlock: ((_ clickedButtonIndex: Int) -> Void)? = nil) {
        let attributedString = NSAttributedString(string: title!, attributes: [
            NSAttributedString.Key.font : FontAsset.robotoRegular.font(ofSize: 17),
            NSAttributedString.Key.foregroundColor : UIColor.alertTitleColour
        ])
        let alertController = UIAlertController(title: title, message: message, preferredStyle: preferredStyle)
        alertController.setValue(attributedString, forKey: "attributedTitle")
        
        for index in 0..<buttonTitles.count {

            let style: UIAlertAction.Style = index == destructiveButtonIndex ? .destructive : index == cancelButtonIndex ? .cancel : .default
            let action = UIAlertAction(title:buttonTitles[index], style: style, handler: { _ in
                alertViewButtonTapBlock?(index)
            })
            alertController.addAction(action)
            alertController.view.tintColor = .black
        }
        present(alertController, animated: true)
    }
    func showAlert(
        with message: String,
        title: String? = "",
        okTitle: String = "OK".localized(),
        cancelTitle: String? = nil,
        preferredStyle: UIAlertController.Style = .alert,
        okBtnStyle: UIAlertAction.Style = .default,
        cancelCall: @escaping () -> Void = { },
        okCall: @escaping () -> Void = { }) {
            
            let alert = UIAlertController(title: title, message: message, preferredStyle: preferredStyle)
            
            if let cancel = cancelTitle {
                let cancelAction = UIAlertAction(title: cancel, style: .cancel) { (_) in
                    cancelCall()
                }
                cancelAction.setValue(UIColor.black, forKey: "titleTextColor")
                alert.addAction(cancelAction)
            }
            
            let okayAction = UIAlertAction(title: okTitle, style: okBtnStyle) { (_) in
                okCall()
            }
            okayAction.setValue(UIColor.black, forKey: "titleTextColor")
            alert.addAction(okayAction)
            present(alert, animated: true)
        }
}

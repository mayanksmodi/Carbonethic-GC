
import UIKit

extension UINavigationController {
    
    func getViewController(ofClass: AnyClass) -> UIViewController? {
        return viewControllers.last(where: { $0.isKind(of: ofClass) })
    }
}

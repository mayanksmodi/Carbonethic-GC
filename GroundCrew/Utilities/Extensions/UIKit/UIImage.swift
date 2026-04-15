
import UIKit

extension UIImageView {
  func setImageColor(color: UIColor) {
    let templateImage = self.image?.withRenderingMode(.alwaysTemplate)
    self.image = templateImage
    self.tintColor = color
  }
}

extension UIImage {
    public class var logo: UIImage {
        return UIImage(named: "logo")!
    }
    public class var EditSelectable: UIImage {
        return UIImage(named: "EditSelectable")!
    }
    public class var EditUnselectable: UIImage {
        return UIImage(named: "EditUnselectable")!
    }
    public class var eyeClose: UIImage {
        return UIImage(named: "eyeClose")!
    }
    
    public class var eyeOpen: UIImage {
        return UIImage(named: "eyeOpen")!
    }
}

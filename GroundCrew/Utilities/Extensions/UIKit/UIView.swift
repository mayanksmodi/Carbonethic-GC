
import UIKit

extension UIView {
    func dropShadow(scale: Bool = true, offSet: CGSize = CGSize(width: 0, height: 1), radius: CGFloat = 1, opacity: Float = 1) {
        layer.masksToBounds = false
        layer.shadowColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.16).cgColor
        layer.shadowOpacity = opacity
        layer.shadowOffset = offSet
        layer.shadowRadius = radius
        layer.shouldRasterize = true
        layer.rasterizationScale = scale ? UIScreen.main.scale : 1
    }
    
    func makeDashedBorder(dashColor: UIColor, radius: CGFloat) {
        let dashBorder = CAShapeLayer()
        dashBorder.lineWidth = 1
        dashBorder.strokeColor = dashColor.cgColor
        dashBorder.lineDashPattern = [3, 3] as [NSNumber]
        dashBorder.frame = bounds
        dashBorder.fillColor = nil
        if radius > 0 {
            dashBorder.path = UIBezierPath(roundedRect: frame, cornerRadius: radius).cgPath
        } else {
            dashBorder.path = UIBezierPath(rect: bounds).cgPath
        }
        layer.addSublayer(dashBorder)
    }
    
    func removeDashBorder() {
        guard let layers = self.layer.sublayers else { return }
        for layer in layers {
            layer.removeFromSuperlayer()
        }
    }
   
    func roundCorners(viewname:UIView,radius:CGFloat){
        viewname.clipsToBounds = true
        viewname.layer.cornerRadius = radius
        viewname.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        
    }
}

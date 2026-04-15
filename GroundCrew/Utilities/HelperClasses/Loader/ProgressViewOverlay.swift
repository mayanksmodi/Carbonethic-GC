//
//  ProgressViewOverlay.swift
//  Carbon Ethic
//
//  
//

import Foundation
import UIKit

class ProgressViewOverlay: UIView {
    @IBOutlet var progressIndicator: UIActivityIndicatorView!
    @IBOutlet var titleLabel: UILabel!
    
    private static var progressViewOverlay: ProgressViewOverlay?
    
    fileprivate func show(onView view: UIView, title: String) {
        if isHidden {
            isHidden = false
            self.removeFromSuperview()
            view.addSubview(self)
            self.translatesAutoresizingMaskIntoConstraints = false
            self.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
            self.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
            self.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
            self.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
            self.layer.zPosition = 1001
            progressIndicator.isHidden = false
            if !title.isEmpty {
                titleLabel.isHidden = false
                titleLabel.text = title
            } else {
                titleLabel.isHidden = true
            }
            
            progressIndicator.startAnimating()
        }
    }
    
    fileprivate func hide() {
        isHidden = true
        progressIndicator.stopAnimating()
        self.removeFromSuperview()
    }
    
    class func show(_ inView: UIView, withTitle title: String) {
        if ProgressViewOverlay.progressViewOverlay == nil {
            ProgressViewOverlay.progressViewOverlay =
                Bundle.main.loadNibNamed("ProgressViewOverlay",
                                         owner: nil,
                                         options: nil)?[0] as? ProgressViewOverlay
        }
        progressViewOverlay?.show(onView: inView, title: title)
    }
    
    class func hide() {
        ProgressViewOverlay.progressViewOverlay?.hide()
    }
}

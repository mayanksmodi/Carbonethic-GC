//
//  ProgressViewOverlay.swift
//  Carbon Ethic
//
//
//

import UIKit

class ZJMProgressView: UIView {
    class func showProgressOnView(_ inView: UIView, withTitle inTitleString: String) {
        ProgressViewOverlay.show(inView, withTitle: inTitleString)
    }

    class func hideProgressView(_ inView: UIView? = nil) {
        ProgressViewOverlay.hide()
    }
}

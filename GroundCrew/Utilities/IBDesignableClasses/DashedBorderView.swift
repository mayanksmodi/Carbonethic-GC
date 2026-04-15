//
//  DashedBorderView.swift
//  Carbon Ethic
//
//  Created by Mayank Modi on 12/09/22.
//

import Foundation
import UIKit

class DashedBorderView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override func draw(_ rect: CGRect) {
        let path = UIBezierPath(roundedRect: rect, cornerRadius: 10)
        UIColor.clear.setFill()
        path.fill()
        UIColor.AccentColor.setStroke()
        path.lineWidth = 1.5
        let dashPattern : [CGFloat] = [3, 3]
        path.setLineDash(dashPattern, count: 2, phase: 0)
        path.stroke()
    }
    
}

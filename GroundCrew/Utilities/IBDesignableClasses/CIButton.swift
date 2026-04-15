//
//  CEButton.swift
//  Carbon Ethic
//
//  Created by Mayank Modi on 12/09/22.
//

import Foundation
import UIKit

class CEButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        setup()
    }
    
    func setup() {
        clipsToBounds = true
        layer.cornerRadius = bounds.height / 2
        setTitleColor(.white, for: .normal)
        setTitleColor(.black, for: .selected)
        backgroundColor = isSelected ? .AccentColor : .btn_unselectedColour
        isUserInteractionEnabled = isSelected ? true : false
    }
}

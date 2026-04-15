//
//  StylishUILabel.swift
//

import UIKit

@IBDesignable
class StylishUILabel: UILabel {
    
    convenience init(attributes: [NSAttributedString.Key: Any]) {
            self.init()
            self.attributes = attributes
        }

    var attributes: [NSAttributedString.Key: Any] = [:] {
            didSet {
                guard let existingString = super.attributedText?.string else { return }
                super.attributedText = NSAttributedString(string: existingString, attributes: attributes)
            }
        }
        
    @IBInspectable var letterSpacing: CGFloat {
            get { return attributes[.kern] as? CGFloat ?? 0 }
            set { attributes[.kern] = newValue }
        }
    
    override func layoutSubviews() {
        super.layoutSubviews()
    }
    
    // MARK: Private
    
        private var paragraphStyle: NSMutableParagraphStyle? {
            return attributes[.paragraphStyle] as? NSMutableParagraphStyle
        }
        /// Sets a value at the specified KeyPath of ParagraphStyle.
        private func setParagraphValue<T>(_ value: T, for keyPath: ReferenceWritableKeyPath<NSMutableParagraphStyle, T>) {
            let style = paragraphStyle ?? NSMutableParagraphStyle()
            style[keyPath: keyPath] = value
            attributes[.paragraphStyle] = style
        }
        // MARK: Unavailable
        @available(*, unavailable)
        override var attributedText: NSAttributedString? { willSet { } }
}












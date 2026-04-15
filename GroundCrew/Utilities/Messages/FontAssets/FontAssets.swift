//
//  FontAssets.swift
//  Carbon Ethic
//
//  Created by Mayank Modi on 12/09/22.
//

import Foundation
import UIKit

public enum FontAsset: String {

    case robotoLight                 = "roboto_light"
    case robotoMediumItalic          = "roboto_medium_italic"
    case robotoBold                  = "roboto_bold"
    case robotoBlackItalic           = "roboto_black_italic"
    case robotoThin                  = "roboto_thin"
    case robotoThinItalic            = "roboto_thin_italic"
    case robotoBlack                 = "roboto_black"
    case robotoMedium                = "roboto_medium"
    case robotoRegular               = "roboto_regular"
    case robotoItalic                = "roboto_italic"
    case robotoBoldItalic            = "roboto_bold_italic"
    case robotoLightItalic           = "roboto_light_italic"
    
    
    case SFProTextLight                  = "SF-Pro-Text-Light"
    case SFProTextLightItalic            = "SF-Pro-Text-LightItalic"
    case SFProTextHeavy                  = "SF-Pro-Text-Heavy"
    case SFProTextHeavyItalic            = "SF-Pro-Text-HeavyItalic"
    case SFProTextSemibold               = "SF-Pro-Text-Semibold"
    case SFProTextSemiboldItalic         = "SF-Pro-Text-SemiboldItalic"
    case SFProTextMedium                 = "SF-Pro-Text-Medium"
    case SFProTextMediumItalic           = "SF-Pro-Text-MediumItalic"
    case SFProTextThin                   = "SF-Pro-Text-Thin"
    case SFProTextThinItalic             = "SF-Pro-Text-ThinItalic"
    case SFProTextBlack                  = "SF-Pro-Text-Black"
    case SFProTextBlackItalic            = "SF-Pro-Text-BlackItalic"
    case SFProTextBold                   = "SF-Pro-Text-Bold"
    case SFProTextBoldItalic             = "SF-Pro-Text-BoldItalic"
    case SFProTextRegular                = "SF-Pro-Text-Regular"
    case SFProTextRegularItalic          = "SF-Pro-Text-RegularItalic"
    case SFProTextUltralight             = "SF-Pro-Text-Ultralight"
    case SFProTextUltralightItalic       = "SF-Pro-Text-UltralightItalic"
    
    

  public func font(ofSize size: CGFloat) -> UIFont { UIFont(name: self.rawValue, size: size) ?? UIFont.systemFont(ofSize: size) }
}

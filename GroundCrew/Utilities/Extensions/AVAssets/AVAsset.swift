//
//  AVAsset.swift
//  GroundCrew
//
//  Created by Mayank Modi on 29/09/22.
//

import Foundation
import UIKit
import MediaPlayer
import SystemConfiguration

extension AVAsset{
    var videoThumbnail:UIImage?{

        let assetImageGenerator = AVAssetImageGenerator(asset: self)
        assetImageGenerator.appliesPreferredTrackTransform = true

        var time = self.duration
        time.value = min(time.value, 2)

        do{
            let imageRef = try assetImageGenerator.copyCGImage(at: time, actualTime: nil)
            let thumbNail = UIImage.init(cgImage: imageRef)
            return thumbNail
        }catch let error as NSError {
            print("\(error.localizedDescription)")
            return nil
        }
    }
}

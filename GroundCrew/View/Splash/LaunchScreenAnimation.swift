//
//  LaunchScreenAnimation.swift
//  GroundCrew
//
//  Created by Mayank Modi on 28/09/22.
//

import Foundation
import UIKit

class LaunchScreenAnimation: UIViewController {
    
    var imageView: UIImageView = {
        
        let imageView = UIImageView(frame: CGRect(x:0, y:0, width:280,height:108))
        imageView.image = .logo
       
        return imageView
    }()
    override var preferredStatusBarStyle: UIStatusBarStyle {
            return .lightContent
        }
    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(imageView)
        DispatchQueue.main.asyncAfter(deadline: .now()+2){
            self.performSegue(withIdentifier:Constants.getLaunchScreenSegue()!, sender: self)
        }
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        imageView.center = view.center
        DispatchQueue.main.asyncAfter(deadline: .now()+10){
            self.animation()
        }
    }
    
    func animation(){
        UIView.animate(withDuration: 10, delay:0.5, options: .curveEaseIn, animations: {
            self.imageView.alpha = 1.0
        }, completion: { (finished: Bool) in
            self.imageView.isHidden = true
        })
    }
}

//
//  TreeListViewCell.swift
//  GroundCrew
//
//  Created by EmpowerMac7 on 03/10/22.
//

import Foundation
import UIKit

class TreeListViewCell: UITableViewCell {

    @IBOutlet weak var lbl_PlotId: UILabel!
    @IBOutlet weak var btn_Upload: UIButton!
    @IBOutlet weak var btn_Edit: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

}

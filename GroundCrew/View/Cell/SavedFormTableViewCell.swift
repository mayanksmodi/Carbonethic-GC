//
//  SavedFormTableViewCell.swift
//  GroundCrew
//
//  Created by EmpowerMac6 on 27/10/22.
//

import UIKit

class SavedFormTableViewCell: UITableViewCell {

    @IBOutlet weak var lbl_PlotId: UILabel!
    @IBOutlet weak var btn_Upload: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

}

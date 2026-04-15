//
//  PlotListTableViewCell.swift
//  GroundCrew
//
//  Created by EmpowerMac7 on 30/09/22.
//

import UIKit

class PlotListTableViewCell: UITableViewCell {

    @IBOutlet weak var lbl_PlotId: UILabel!
    @IBOutlet weak var btn_Upload: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

}

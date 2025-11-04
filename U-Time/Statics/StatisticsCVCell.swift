//
//  StatisticsCVCell.swift
//  U-Time
//
//  Created by Silstone on 24/06/20.
//  Copyright © 2020 Silstone Group. All rights reserved.
//

import UIKit

class StatisticsCVCell: UICollectionViewCell {

    @IBOutlet weak var meditationHeight: NSLayoutConstraint!
    @IBOutlet weak var cookHeight: NSLayoutConstraint!
    @IBOutlet weak var exerciseHeight: NSLayoutConstraint!
    @IBOutlet weak var wellnessHeight: NSLayoutConstraint!
    @IBOutlet weak var journalHeight: NSLayoutConstraint!
    @IBOutlet weak var readHeight: NSLayoutConstraint!
    @IBOutlet weak var musicHeight: NSLayoutConstraint!
    @IBOutlet weak var artHeight: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        meditationHeight.constant = 0
        cookHeight.constant = 0
        exerciseHeight.constant = 0
        wellnessHeight.constant = 0
        journalHeight.constant = 0
        readHeight.constant = 0
        musicHeight.constant = 0
        artHeight.constant = 0
    }

}

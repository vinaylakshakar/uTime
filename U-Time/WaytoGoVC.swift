//
//  WaytoGoVC.swift
//  U-Time
//
//  Created by Silstone on 06/08/20.
//  Copyright © 2020 Silstone Group. All rights reserved.
//

import UIKit

class WaytoGoVC: UIViewController {

    @IBOutlet weak var roundView: UIView!
    var Dict = [String: Any]()
    @IBOutlet weak var userLevel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        myPickerData = ["April 8, 2020","April 7, 2020","April 6, 2020","Today, April 5, 2020","Today, April 4, 2020","Today, April 3, 2020"]

        roundView.clipsToBounds = true
        roundView.layer.cornerRadius = 30
        roundView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        let replaced = (Dict["Level"] as! String).replacingOccurrences(of: "Level", with: "")
        self.userLevel.text = "You have achieved Level \(replaced) in \(String(describing: Dict["CategoryName"]!))"
        
        // Do any additional setup after loading the view.
    }
    
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
 
    
    @IBAction func doneBtnAction(_ sender: UIButton) {
        
        self.dismiss(animated: true, completion: nil)
    }
}

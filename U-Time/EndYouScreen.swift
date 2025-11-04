//
//  EndYouScreen.swift
//  U-Time
//
//  Created by Silstone on 09/12/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit

class EndYouScreen: UIViewController,UITableViewDelegate,UITableViewDataSource {

 
    @IBOutlet weak var viewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var tableviewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var scrollview: UIScrollView!
        @IBOutlet weak var roundedview: UIView!
        @IBOutlet weak var scheduleview: UIView!
    
    var teacher = ["Dot","Keto","Vogue"]
    var abc = [UIColor.init(red: 141.0/255.0, green: 220.0/255.0, blue: 228.0/255.0, alpha: 1.0),UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.init(red: 153.0/255.0, green: 227.0/255.0, blue: 156.0/255.0, alpha: 1.0)]
    var bca = [UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.init(red: 153.0/255.0, green: 227.0/255.0, blue: 156.0/255.0, alpha: 1.0),UIColor.white]
    var suggestedname = ["Meditation","Cook","Fashion"]
    var viewlbl = ["Headspace","keto"," VogueFashion"]
    
        override func viewDidLoad() {
            super.viewDidLoad()

          let width:CGFloat = (UIScreen.main.bounds.width / 2.1) + 125;
            tableviewheightconstraint.constant = 150.0 * CGFloat(teacher.count)
          
            viewheightconstraint.constant = 355.5 + tableviewheightconstraint.constant
            
          scheduleview.clipsToBounds = true
          scheduleview.layer.cornerRadius = 30
          scheduleview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
            
          if #available(iOS 11.0, *) {
              scrollview.contentInsetAdjustmentBehavior = .never
          } else {
              automaticallyAdjustsScrollViewInsets = false
          }
            
          roundedview.clipsToBounds = true
          roundedview.layer.cornerRadius = 30
          roundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
            
         
          
        }
        

       
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return teacher.count
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
            cell.Endyoufrontcolorview.clipsToBounds = true
            cell.Endyoufrontcolorview.layer.cornerRadius = 30
            cell.Endyoufrontcolorview.layer.maskedCorners = [.layerMinXMaxYCorner]
            
            cell.Endyouimagebackview.translatesAutoresizingMaskIntoConstraints = false
            cell.Endyouimagebackview.layoutIfNeeded()
            cell.Endyouimagebackview.layer.cornerRadius = cell.Endyouimagebackview.frame.height * 0.1
            cell.Endyouimagebackview.layer.masksToBounds = true
            
            cell.Endyoueyebackview.translatesAutoresizingMaskIntoConstraints = false
            cell.Endyoueyebackview.layoutIfNeeded()
            cell.Endyoueyebackview.layer.cornerRadius = cell.Endyoueyebackview.frame.height * 0.5
            cell.Endyoueyebackview.layer.masksToBounds = true
            
            cell.Endyouimageview.image = UIImage(named: teacher[indexPath.row])
            cell.Endyoufrontcolorview.backgroundColor = abc[indexPath.row]
            cell.Endyoubackcolorview.backgroundColor = bca[indexPath.row]
            cell.Endyouviewlbl.text = suggestedname[indexPath.row]
            cell.Endyouimagenamelbl.text = viewlbl[indexPath.row]
           
            
            return cell
        }
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 150.0;//Choose your custom row height
        }
    //    @objc func addToCartAct(sender: UIButton)
    //    {
    //
    //
    //
    //        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Meditation") as! Meditation
    //
    //        self.navigationController?.pushViewController(myView, animated: true)
    //
    //
    //    }
        
        
        
        
        
    }

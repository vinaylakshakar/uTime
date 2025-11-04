//
//  EditSchedule.swift
//  U-Time
//
//  Created by Silstone on 09/12/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit

class EditSchedule: UIViewController {

    @IBOutlet weak var dailyeditbtn: UIButton!
    @IBOutlet weak var weeklyeditbtn: UIButton!
    
    @IBOutlet weak var sunrisebackview: UIView!
    var commonFunctions = CommonFunctions()
    var DTimeStr = ""
    @IBOutlet weak var titleNavigationLable: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        
        
        
       sunrisebackview.layer.cornerRadius = 30
       sunrisebackview.layer.shadowColor = UIColor.black.cgColor
       sunrisebackview.layer.shadowOffset =  CGSize(width: 0.5, height: 0.4)
       sunrisebackview.layer.shadowOpacity = 0.9
       sunrisebackview.layer.shadowRadius = 5.0
        
    }
    @IBAction func weeklybtn(_ sender: Any) {
        dailyeditbtn.isSelected = false
        
        if weeklyeditbtn.isSelected == true {
          weeklyeditbtn.isSelected = false
        }else {
          weeklyeditbtn.isSelected = true
          DTimeStr = "weekly"
        }
        
    }
    
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func dailybtn(_ sender: Any) {
        weeklyeditbtn.isSelected = false
        
        if dailyeditbtn.isSelected == true {
          dailyeditbtn.isSelected = false
        }else {
          dailyeditbtn.isSelected = true
           DTimeStr = "daily"
        }
    }
    
    @IBAction func userbtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
    @IBAction func morningbutton(_ sender: Any) {
        
        if dailyeditbtn.isSelected == false && weeklyeditbtn.isSelected == false{
            commonFunctions.ShowAlertWithoutTittle(message: "Please select Daily Schedule", in: self)
        }else
        {
            self.saveUserDefaul(Session: "morning")
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Timespent") as! Timespent
            self.navigationController?.pushViewController(myView, animated: true)
        }
        
    }
    
    @IBAction func nightbutton(_ sender: Any) {
        if dailyeditbtn.isSelected == false && weeklyeditbtn.isSelected == false{
            commonFunctions.ShowAlertWithoutTittle(message: "Please select Daily Schedule", in: self)
        }else
        {
            self.saveUserDefaul(Session: "night")
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Timespent") as! Timespent
            self.navigationController?.pushViewController(myView, animated: true)
        }
        
    }
    
    func saveUserDefaul(Session :String)  {
        //vinay here
        var dict = [String:String]()
        dict["Session"] = Session
        dict["DTime"] = DTimeStr
        dict["ScheduleId"] = "0"
        
        let encodedData = NSKeyedArchiver.archivedData(withRootObject: dict)
        let userDefaults = UserDefaults.standard
        userDefaults.set(encodedData, forKey: kUserSession)
    }
    
    
}

//MARK: - UIScrollViewDelegate -
extension EditSchedule : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        
        let collectionOffset = scrollView.contentOffset.y
        if collectionOffset > 50 {
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = false
                self.titleLabel.isHidden = true
            }
        }else{
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = true
                self.titleLabel.isHidden = false
            }
        }
    }
}

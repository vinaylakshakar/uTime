//
//  Schedule.swift
//  U-Time
//
//  Created by Silstone on 11/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import iOSDropDown
import Alamofire
import iProgressHUD
class Schedule: UIViewController,UITextFieldDelegate {

    
    @IBOutlet weak var scrollviewssssss: UIScrollView!
    @IBOutlet weak var kutiyoiio: UIView!
    @IBOutlet weak var ugfhj: UIView!
//    @IBOutlet weak var commutesec: DropDown!
    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var commutemint: DropDown!
//    @IBOutlet weak var petsec: DropDown!
    @IBOutlet weak var petsmint: DropDown!
//    @IBOutlet weak var kidsec: DropDown!
    @IBOutlet weak var kidsmints: DropDown!
//    @IBOutlet weak var othersec: DropDown!
    @IBOutlet weak var othermint: DropDown!
    
    //vinay here-
    //@IBOutlet weak var commuteToSec: DropDown!
   // @IBOutlet weak var workHourSec: DropDown!
    @IBOutlet weak var commuteToMint: DropDown!
    @IBOutlet weak var workhourMint: DropDown!
    @IBOutlet weak var navigationTitleVIew: UIView!
    
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
   
    var catSubcatDict = [String:[String]]()
    var commit = [String:String]()
    var pets = [String:String]()
    var kids = [String:String]()
    var others = [String:String]()
    //vinay here-
    var commuteToDict = [String:String]()
    var workHourDict = [String:String]()
    
    var allDicts = [[String: Any]]()
    //For datePicker
    @IBOutlet weak var workHourSec: UITextField!
    @IBOutlet weak var commuteToSec: UITextField!
    @IBOutlet weak var othersec: UITextField!
    @IBOutlet weak var kidsec: UITextField!
    @IBOutlet weak var petsec: UITextField!
    @IBOutlet weak var commutesec: UITextField!
    
    @IBOutlet weak var fromTimePicker: UIDatePicker!
    @IBOutlet weak var toTimePicker: UIDatePicker!
    @IBOutlet weak var timePickerView: UIView!
    var tagValue = 0
    var UserImpactFactorsTimeArray = [NSDictionary]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
    iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        
        self.setOptions()
        GetDashboard()
    }
    
    func setOptions() {
//        let option =  Options()
//        commutesec.delegate = self
//        commutesec.optionArray = option.countries
//        commutesec.optionIds = option.ids
//        petsec.delegate = self
//        petsec.optionArray = option.countries
//        petsec.optionIds = option.ids
//        kidsec.delegate = self
//        kidsec.optionArray = option.countries
//        kidsec.optionIds = option.ids
//        othersec.delegate = self
//        othersec.optionArray = option.countries
//        othersec.optionIds = option.ids
//        commutesec.delegate = self
//        commutemint.optionArray = option.count
//        petsmint.delegate = self
//        petsmint.optionArray = option.count
//        kidsmints.delegate = self
//        kidsmints.optionArray = option.count
//        othermint.delegate = self
//        othermint.optionArray = option.count
//
//        //vinay here-
//        commuteToSec.delegate = self
//        commuteToSec.optionArray = option.countries
//        commuteToSec.optionIds = option.ids
//        commuteToMint.delegate = self
//        commuteToMint.optionArray = option.count
//
//        workHourSec.delegate = self
//        workHourSec.optionArray = option.countries
//        workHourSec.optionIds = option.ids
//        workhourMint.delegate = self
//        workhourMint.optionArray = option.count
        
        roundedview.layer.cornerRadius = 30; // this value vary as per your desire
        roundedview.clipsToBounds = true;
        roundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
    }
    
    @IBAction func setScheduleAction(_ sender: UIButton) {
        
        timePickerView.isHidden  = false
        toTimePicker.minimumDate = fromTimePicker.date
        
        if sender.tag == 1 {
            tagValue = 11
        }
        if sender.tag == 2 {
            tagValue = 12
        }
        if sender.tag == 3 {
            tagValue = 13
        }
        if sender.tag == 4 {
            tagValue = 14
        }
        if sender.tag == 5 {
            tagValue = 15
        }
        if sender.tag == 6 {
            tagValue = 16
        }
    }
    
    
    
    @IBAction func doneBtnAction(_ sender: UIButton) {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"
        if let theTextField = self.view.viewWithTag(tagValue) as? UITextField {
            theTextField.text = dateFormatter.string(from: fromTimePicker.date)
            print(theTextField.text!)
        }
        
        timePickerView.isHidden  = true
       // startTimeTxt.text = fromTimePicker.date
        calculateTime()
        
    }
    
    @IBAction func cancelBtnAction(_ sender: UIButton) {
        
        if let theTextField = self.view.viewWithTag(tagValue) as? UITextField {
            theTextField.text = ""
            print(theTextField.text!)
        }
        timePickerView.isHidden  = true
        if tagValue == 11 {
            workhourMint.text = ""
        }
        if tagValue == 12 {
            commuteToMint.text = ""
        }
        if tagValue == 13 {
            commutemint.text = ""
        }
        if tagValue == 14 {
            kidsmints.text = ""
        }
        if tagValue == 15 {
            petsmint.text = ""
        }
        if tagValue == 16 {
            othermint.text = ""
        }
    }
    
    func calculateTime()  {
//        let date1 = fromTimePicker.date
//        let date2 = toTimePicker.date
//
//        let diff = Calendar.current.dateComponents([.hour, .minute], from: date1, to: date2)
//        print("\(diff.hour!), \(diff.minute!)")
//        let HourMinStr = String(format: "%02d:%02d Hours", diff.hour!, diff.minute!)
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"
        let HourMinStr = dateFormatter.string(from: toTimePicker.date)
        
        if tagValue == 11 {
            workhourMint.text = HourMinStr
        }
        if tagValue == 12 {
            commuteToMint.text = HourMinStr
        }
        if tagValue == 13 {
            commutemint.text = HourMinStr
        }
        if tagValue == 14 {
            kidsmints.text = HourMinStr
        }
        if tagValue == 15 {
            petsmint.text = HourMinStr
        }
        if tagValue == 16 {
            othermint.text = HourMinStr
        }
        
    }
    @IBAction func changeFromTime(_ sender: UIDatePicker) {
        
        toTimePicker.minimumDate = sender.date
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == commutesec {
            self.isEditing = true
        } else if textField == commutemint {
            self.isEditing = true
        }
        tagValue = textField.tag
        print(tagValue)
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == commutesec {
            self.isEditing = true
        } else if textField == commutemint{
            self.isEditing = true
        }
    }
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if textField == commutesec {
            self.isEditing = true
        } else if textField == commutemint{
            self.isEditing = true
        }
        return true
    }
    @IBAction func nextbtn(_ sender: Any) {
     
    schedulingTime()
       
        
    }
    
    //MARK: API METHODS-
        func GetDashboard() {
                    view.showProgress()
                    netwoking.GetDashboard(apiMethod: "", parameters: "") { (response) in
        
                        self.view.dismissProgress()
                        switch response.result {
                        case .success(_):
                            print(response.result.value as Any)
                            
                            if let dic = response.result.value as? [String:Any] {
                                
                                let Status = (dic["status"]) as! String
                                if (Status == "1") {
                                    
                                    let dataDict = dic["data"] as! [String:Any]
                                    
                                     self.UserImpactFactorsTimeArray = dataDict["UserImpactFactors"] as! [NSDictionary]
    //                                let sortedTime = self.getSortedTime(impactFactor: self.UserImpactFactorsTimeArray as NSArray)
    //                                print(sortedTime)
                                    
                                    for Dict in self.UserImpactFactorsTimeArray {
                                        self.setUserImpactFactorsTime(busyhourDict: Dict)
                                    }
                                    
                                }else{
                                    
                                }
                                
                                
    //                            print(self.ActivitiesNameArray)
    //                            self.collectionView.reloadData()

                            }
    //
                        case .failure(let error):
                            print(error)
        
                            break
                        }
                    }
                }
    
    
    func setUserImpactFactorsTime(busyhourDict:NSDictionary)  {
        let scheduleType = busyhourDict["Type"] as! String
        
        if scheduleType == "Commute To" {
            commuteToSec.text = busyhourDict["StartTime"] as? String
            commuteToMint.text = busyhourDict["Duration"] as? String
        }
        
        if scheduleType == "Work Hours" {
            workHourSec.text = busyhourDict["StartTime"] as? String
            workhourMint.text = busyhourDict["Duration"] as? String
        }
        
        if scheduleType == "Commute From" {
            commutesec.text = busyhourDict["StartTime"] as? String
            commutemint.text = busyhourDict["Duration"] as? String
        }
        
        if scheduleType == "Pets" {
            petsec.text = busyhourDict["StartTime"] as? String
            petsmint.text = busyhourDict["Duration"] as? String
        }
        
        if scheduleType == "Kids" {
            kidsec.text = busyhourDict["StartTime"] as? String
            kidsmints.text = busyhourDict["Duration"] as? String
        }
        
        if scheduleType == "Others" {
            othersec.text = busyhourDict["StartTime"] as? String
            othermint.text = busyhourDict["Duration"] as? String
        }
    }
    
    
    
    func schedulingTime() {
        self.view.showProgress()
        
        //vinay here-
        self.allDicts.removeAll()
        
        let userid = UserDefaults.standard.string(forKey: kUserID)!
        print(userid)
        let commuteType = "Commute From"
        let commuteStartTime = commutesec.text!
        let commuteDuration = commutemint.text!
       
        let petsType = "Pets"
        let petsStartTime = petsec.text!
        let petsDuration = petsmint.text!

        let kidsType = "Kids"
        let kidsStartTime = kidsec.text!
        let kidsDuration = kidsmints.text!

        let othersType = "Others"
        let othersStartTime = othersec.text!
        let othersDuration = othermint.text!
        
        //vinay here-
        let commuteToType = "Commute To"
        let commuteToStartTimeTime = commuteToSec.text!
        let commuteToDuration = commuteToMint.text!

        let workHoursType = "Work Hours"
        let workHoursStartTime = workHourSec.text!
        let workHoursDuration = workhourMint.text!
        
        commuteToDict.updateValue(userid, forKey: "UserId")
        commuteToDict.updateValue(commuteToType, forKey: "Type")
        commuteToDict.updateValue(commuteToStartTimeTime, forKey: "StartTime")
        commuteToDict.updateValue(commuteToDuration, forKey: "Duration")
        self.allDicts.append(commuteToDict as [String: Any])
        workHourDict.updateValue(userid, forKey: "UserId")
        workHourDict.updateValue(workHoursType, forKey: "Type")
        workHourDict.updateValue(workHoursStartTime, forKey: "StartTime")
        workHourDict.updateValue(workHoursDuration, forKey: "Duration")
        self.allDicts.append(workHourDict as [String: Any])

        commit.updateValue(userid, forKey: "UserId")
        commit.updateValue(commuteType, forKey: "Type")
        commit.updateValue(commuteStartTime, forKey: "StartTime")
        commit.updateValue(commuteDuration, forKey: "Duration")
        self.allDicts.append(commit as [String: Any])
        pets.updateValue(userid, forKey: "UserId")
        pets.updateValue(petsType, forKey: "Type")
        pets.updateValue(petsStartTime, forKey: "StartTime")
        pets.updateValue(petsDuration, forKey: "Duration")
        self.allDicts.append(pets as [String: Any])
        kids.updateValue(userid, forKey: "UserId")
        kids.updateValue(kidsType, forKey: "Type")
        kids.updateValue(kidsStartTime, forKey: "StartTime")
        kids.updateValue(kidsDuration, forKey: "Duration")
        self.allDicts.append(kids as [String: Any])
        others.updateValue(userid, forKey: "UserId")
        others.updateValue(othersType, forKey: "Type")
        others.updateValue(othersStartTime, forKey: "StartTime")
        others.updateValue(othersDuration, forKey: "Duration")
        self.allDicts.append(others as [String: Any])
       
        
        //let parameters = ["factors":allDicts]
       let parameters = ["factors":allDicts]
         print(self.allDicts)
        netwoking.impactFactor(apiMethod: kLogin, params: parameters) { (response) in
            print(kLogin)
            print(parameters)
            self.view.dismissProgress()
            switch response.result {

            case .success(_):



                print(response.result.value as Any)

                if let dic =  response.result.value as? [String : Any]{
                let myView = self.storyboard?.instantiateViewController(withIdentifier: "Practise") as! Practise
                self.navigationController?.pushViewController(myView, animated: true)
                }  else {


                }


            case .failure(let error):
                print(error)
                break
            }
        }
    }
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    

}

//MARK: - UIScrollViewDelegate -
extension Schedule : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        
        let collectionOffset = scrollView.contentOffset.y
        if collectionOffset > 50 {
            UIView.animate(withDuration: 1.0) {
                self.navigationTitleVIew.isHidden = false
            }
        }else{
            UIView.animate(withDuration: 1.0) {
                self.navigationTitleVIew.isHidden = true
            }
        }
    }
}

//
//  ScheduleTiming.swift
//  U-Time
//
//  Created by Silstone on 03/12/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import AuthenticationServices
import iProgressHUD

class ScheduleTiming: UIViewController,UITableViewDelegate,UITableViewDataSource  {

    @IBOutlet weak var scheduletodaytableview: UITableView!
    @IBOutlet weak var scheduleyesterdaytableview: UITableView!
    @IBOutlet weak var scheduletodayheightconstraint: NSLayoutConstraint!
    
    @IBOutlet weak var repeatallview: UIView!
    @IBOutlet weak var clockview: UIView!
    @IBOutlet weak var scheduletimebackview: UIView!
    @IBOutlet weak var scheduleyesterdayheightcontraint: NSLayoutConstraint!
    @IBOutlet weak var viewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var titleNavigationLable: UILabel!
    
    var TodaySchedulesArray = [NSDictionary]()
    var YesterdaySchedulesArray = [NSDictionary]()
    var UserImpactFactorsTimeArray = [NSDictionary]()
    @IBOutlet weak var defaultColorview: UIView!
    
    var ScheduleDict = [String: Any]()
    var suggestedname = ["Meditation","Cook","Fashion"]
    var viewlbl = ["Headspace","keto"," VogueFashion"]
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    @IBOutlet weak var ScheduleStartTimeLbl: UILabel!
    var morningDate: Date? = Date.FromString("05:00:00")
    var AppScheduleTodayTimeArray = [NSString]()
    var AppScheduleYesterdayTimeArray = [NSString]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)

        scrollview.clipsToBounds = true
        scrollview.layer.cornerRadius = 30
        scrollview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        scheduletimebackview.clipsToBounds = true
        scheduletimebackview.layer.cornerRadius = 30
        scheduletimebackview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        repeatallview.translatesAutoresizingMaskIntoConstraints = false
        repeatallview.layoutIfNeeded()
        repeatallview.layer.cornerRadius = repeatallview.frame.height * 0.2
        repeatallview.layer.masksToBounds = true
        
        clockview.translatesAutoresizingMaskIntoConstraints = false
        clockview.layoutIfNeeded()
        clockview.layer.cornerRadius = clockview.frame.height * 0.2
        clockview.layer.masksToBounds = true
        
    }
    override func viewWillAppear(_ animated: Bool) {
        self.GetSchedule()
    }
    //vinay here-
    func updateConstraints()  {
        
        let width:CGFloat = 150.0;
        scheduletodayheightconstraint.constant = width * CGFloat(TodaySchedulesArray.count)
        
        scheduleyesterdayheightcontraint.constant = width * CGFloat(YesterdaySchedulesArray.count)
        viewheightconstraint.constant = 500.0 + scheduletodayheightconstraint.constant + scheduleyesterdayheightcontraint.constant
    }
    
    //vinay here-
        func GetSchedule() {
                    view.showProgress()
                    netwoking.GetSchedule(apiMethod: "", parameters: "") { (response) in
        
                        self.view.dismissProgress()
                        switch response.result {
                        case .success(_):
                            print(response.result.value as Any)
                            if let dic = response.result.value as? [String:Any] {
                               // self.appScheduleArray = dic["data"] as! [NSDictionary]
                                let dataDict = dic["data"] as! [String:Any]
                                self.TodaySchedulesArray = dataDict["TodaySchedules"] as! [NSDictionary]
                                self.YesterdaySchedulesArray = dataDict["YesterdaySchedules"] as! [NSDictionary]
                                self.UserImpactFactorsTimeArray = dataDict["UserImpactFactors"] as! [NSDictionary]
                                
                                self.AppScheduleTodayTimeArray.removeAll()
                                for Dict in self.TodaySchedulesArray {
                                    let ScheduleTime = Dict["ScheduleTime"] as! String
                                    self.AppScheduleTodayTimeArray.append(ScheduleTime as NSString)
                                }
                                self.AppScheduleYesterdayTimeArray.removeAll()
                                for Dict in self.YesterdaySchedulesArray {
                                    let ScheduleTime = Dict["ScheduleTime"] as! String
                                    self.AppScheduleYesterdayTimeArray.append(ScheduleTime as NSString)
                                }
                                
                                self.ScheduleDict = dic
                                //uncomment this
                                self.updateLayout(dict: dataDict as NSDictionary)
                                self.updateConstraints()
                                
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
    
    //vinay here-
    
    func updateLayout(dict:NSDictionary)  {
           
//           self.getScheduleTimeToday(UserSchedules: dict["TodaySchedules"] as! NSArray)
//           self.getScheduleTimeYesterday(UserSchedules: dict["YesterdaySchedules"] as! NSArray)
         //  self.ScheduleStartTimeLbl.text = dict["ScheduleStartTime"] as? String
           self.scheduletodaytableview.reloadData()
           self.scheduleyesterdaytableview.reloadData()
           
    }
    //vinay here-
    func getScheduleTimeToday(UserSchedules:NSArray) {
            
        var SessionStr = ""
        if UserSchedules.count>0  {
            let SessionDict = UserSchedules[0] as? [String:Any]
            SessionStr = SessionDict?["Session"] as! String
        }
        print(SessionStr)
        if SessionStr=="morning"  {
            self.morningDate = Date.FromString("06:30:00")
            updateUserBusyScheduleMorning(UserSchedules: UserSchedules, dayStr: "Today")
        }else{
            self.morningDate = Date.FromString("18:00:00")
            updateUserBusyScheduleEvening(UserSchedules: UserSchedules, dayStr: "Today")
        }
        }
    
    func getScheduleTimeYesterday(UserSchedules:NSArray) {
        
              var SessionStr = ""
               if UserSchedules.count>0  {
                   let SessionDict = UserSchedules[0] as? [String:Any]
                   SessionStr = SessionDict?["Session"] as! String
               }
               print(SessionStr)
        if SessionStr=="morning"  {
            self.morningDate = Date.FromString("06:30:00")
            updateUserBusyScheduleMorning(UserSchedules: UserSchedules, dayStr: "Yesterday")
        }else{
            self.morningDate = Date.FromString("18:00:00")
            updateUserBusyScheduleEvening(UserSchedules: UserSchedules, dayStr: "Yesterday")
        }
    }
    
    func updateUserBusyScheduleMorning(UserSchedules:NSArray,dayStr:NSString) {
        
        var ScheduleTimeArray = [NSString]()
            for Dict in UserSchedules as! [NSDictionary] {
                        let ScheduleTimeStr = Dict["ScheduleTime"] as? String
                        let str2 = ScheduleTimeStr!.replacingOccurrences(of: " min", with: "")
                        let TimeInMin = Int(str2)
                        morningDate = morningDate?.addingTimeInterval(TimeInterval(-TimeInMin!*60))
                        
                        var scheduleDate = ""
                        for Dict in UserImpactFactorsTimeArray {
                            let startTimeStr = Dict["StartTime"] as! String
                            let EndTimeStr = Dict["Duration"] as! String
            //                let startTimeStr = "19:00"
            //                let EndTimeStr = "19:30"
                            if startTimeStr != "" && EndTimeStr != "" {
                                scheduleDate = getMorningAppScheduleTime(startTime: startTimeStr as NSString, endTime: EndTimeStr as NSString) as String
                            }
                            
                            
                        }
                
    //            morningDate = morningDate?.addingTimeInterval(TimeInterval(-TimeInMin!*60))
                
                        if scheduleDate == "" {
                                        let formatter = DateFormatter()
                                        // initially set the format based on your datepicker date / server String
                                        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss z"
                            
                                        let myString = formatter.string(from: morningDate!)
                                        let localTime =  localToUTC(date: myString)
                                        // string purpose I add here
                                        let myStringafd = self.convertDateFormater(localTime)
                            
                                        print(myStringafd)
                                        ScheduleTimeArray.append(myStringafd as NSString)
                        } else {
                            ScheduleTimeArray.append(scheduleDate as NSString)
                        }
                        
                       
                        
                       // print(morningDate!)
                    }
        
        if dayStr == "Today" {
            AppScheduleTodayTimeArray = ScheduleTimeArray.reversed()
        } else {
            AppScheduleYesterdayTimeArray = ScheduleTimeArray.reversed()
        }
            print(ScheduleTimeArray)
        }
        
    func updateUserBusyScheduleEvening(UserSchedules:NSArray, dayStr:NSString) {
        
        var ScheduleTimeArray = [NSString]()
            for Dict in UserSchedules as! [NSDictionary] {
                        let ScheduleTimeStr = Dict["ScheduleTime"] as? String
                        let str2 = ScheduleTimeStr!.replacingOccurrences(of: " min", with: "")
                        let TimeInMin = Int(str2)
                        morningDate = morningDate?.addingTimeInterval(TimeInterval(TimeInMin!*60))
                        
                        var scheduleDate = ""
                        for Dict in UserImpactFactorsTimeArray {
                            let startTimeStr = Dict["StartTime"] as! String
                            let EndTimeStr = Dict["Duration"] as! String
            //                let startTimeStr = "19:00"
            //                let EndTimeStr = "19:30"
                            if startTimeStr != "" && EndTimeStr != "" {
                                scheduleDate = getEveningAppScheduleTime(startTime: startTimeStr as NSString, endTime: EndTimeStr as NSString) as String
                            }
                            
                            
                        }
                        
                        if scheduleDate == "" {
                                        let formatter = DateFormatter()
                                        // initially set the format based on your datepicker date / server String
                                        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss z"
                            
                                        let myString = formatter.string(from: morningDate!)
                                        let localTime =  localToUTC(date: myString)
                                        // string purpose I add here
                                        let myStringafd = self.convertDateFormater(localTime)
                            
                                        print(myStringafd)
                                        ScheduleTimeArray.append(myStringafd as NSString)
                        } else {
                            ScheduleTimeArray.append(scheduleDate as NSString)
                        }
                        
                        

                        
                       // print(morningDate!)
                    }
            
            if dayStr == "Today" {
                AppScheduleTodayTimeArray = ScheduleTimeArray
            } else {
                AppScheduleYesterdayTimeArray = ScheduleTimeArray
            }
        }
        
        func getMorningAppScheduleTime(startTime:NSString,endTime:NSString) -> NSString {
            
            
            let StartTime: Date? = Date.FromString(startTime as String)
            let EndTime: Date? = Date.FromString(endTime as String)
            
            if isTimeStampCurrent(timeStamp: morningDate! as NSDate, startTime: StartTime! as NSDate, endTime: EndTime! as NSDate) {
                print("is between")
                self.morningDate = Date.FromString(startTime as String)
                let diff = Calendar.current.dateComponents([.minute], from: StartTime!, to: EndTime!)
                        print("\(diff.minute!)")
                let MinStr = String(format: "%02d", diff.minute!)
                print(MinStr)
                let TimeInMin = Int(MinStr)
                morningDate = morningDate?.addingTimeInterval(TimeInterval(-TimeInMin!*60))
                
            }else{
                print("is not")
            }
            let formatter = DateFormatter()
            // initially set the format based on your datepicker date / server String
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss z"

            let myString = formatter.string(from: morningDate!)
            let localTime =  localToUTC(date: myString)
            // string purpose I add here
            let myStringafd = self.convertDateFormater(localTime)

            
         print("StartTime-,EndTime-,self.morningDate-",StartTime!,EndTime!,self.morningDate!)
            

            print(myStringafd)
            return  myStringafd as NSString
        }
        
    
    func getEveningAppScheduleTime(startTime:NSString,endTime:NSString) -> NSString {
        
        
        let StartTime: Date? = Date.FromString(startTime as String)
        let EndTime: Date? = Date.FromString(endTime as String)
        
        if isTimeStampCurrent(timeStamp: morningDate! as NSDate, startTime: StartTime! as NSDate, endTime: EndTime! as NSDate) {
            print("is between")
            self.morningDate = Date.FromString(endTime as String)
        }else{
            print("is not")
        }
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss z"

        let myString = formatter.string(from: morningDate!)
        let localTime =  localToUTC(date: myString)
        // string purpose I add here
        let myStringafd = self.convertDateFormater(localTime)

        print(myStringafd)
        return  myStringafd as NSString
    }
    
    func isTimeStampCurrent(timeStamp:NSDate, startTime:NSDate, endTime:NSDate)->Bool{
        if timeStamp.earlierDate(endTime as Date) == timeStamp as Date && timeStamp.laterDate(startTime as Date) == timeStamp as Date{
            return true
        }
        return false
    }
    //
    //    func UTCToLocal(date:String) -> String {
    //        let dateFormatter = DateFormatter()
    //        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss z"
    //        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
    //
    //        let dt = dateFormatter.date(from: date)
    //        dateFormatter.timeZone = TimeZone.current
    //        dateFormatter.dateFormat = "h:mm a"
    //
    //        return dateFormatter.string(from: dt!)
    //    }
        
        func localToUTC(date:String) -> String {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss z"
            dateFormatter.calendar = NSCalendar.current
            dateFormatter.timeZone = TimeZone.current

            let dt = dateFormatter.date(from: date)
            dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
            dateFormatter.dateFormat = "h:mm a"

            return dateFormatter.string(from: dt!)
        }
        
        func convertDateFormater(_ date: String) -> String
        {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "h:mm a"
            let date = dateFormatter.date(from: date)
            dateFormatter.dateFormat = "h:mm a"
            return  dateFormatter.string(from: date!)

        }
    func PostYesterdayScheduleAllApp() {
                            view.showProgress()
            //                let header: HTTPHeaders = [
            //                    //            "Username": "sdsol",
            //                    //            "Password": "sdsol99",
            //                    "Authorization" : "application/json",
            //                    "Content-Type" : "application/x-www-form-urlencoded"
            //                ]
                    //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
                            let userid = UserDefaults.standard.string(forKey: kUserID)!
                            //let parameters: [String: Any] = ["userId" : userid]
                            
                            
                           // netwoking.callPostApi(headers: header, apiMethod: "PostYesterdayScheduleAllApp", params: parameters)
                            let param = "userId=\(userid)"
                            
                            netwoking.callPostWithStr(apiFor: "PostYesterdayScheduleAllApp", parameters: param){ (response) in
                                print(kLogin)
                                print(param)
                                self.view.dismissProgress()
                                switch response.result {
                                    
                                case .success(_):
                                    
                                    
                                    
                                    print(response.result.value as Any)
                                    
                                    if let dic =  response.result.value as? [String : Any]{
                                        
                                        let status = (dic["status"]) as! String
                                        let message = (dic["message"]) as! String
                                        if (status == "1") {
                                            
                                            self.GetSchedule()
                                            if let responsedic =  dic["data"] as? [String : Any] {
                                                print(responsedic)
                                                
                                                
                                            }
                                            
                                            
                                            
                //           let myView = self.storyboard?.instantiateViewController(withIdentifier: "Suggestedapps") as! Suggestedapps
                //            self.navigationController?.pushViewController(myView, animated: true)

                                        } else if (status == "0") {
                                            self.commonFunctions.ShowAlertWithoutTittle(message: message, in: self)
                                        }
                                    }  else {
                                        
                                        
                                    }
                                    if #available(iOS 13.0, *) {
                                        ActivityLoader().hideActivityIndicator(uiView: self.view)
                                    } else {
                                        // Fallback on earlier versions
                                    }
                                    
                                case .failure(let error):
                                    print(error)
                                    break
                                }
                            }
                        }

    @IBAction func repeatAllAction(_ sender: UIButton) {
        
        let actionsheet = UIAlertController(title: nil, message: "Would You like to repeat schedule as Yesterday?", preferredStyle: UIAlertController.Style.alert)
        
        actionsheet.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: { (action) -> Void in
            self.PostYesterdayScheduleAllApp()
            
        }))
        actionsheet.addAction(UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel, handler: { (action) -> Void in
            
            
        }))
        
         self.present(actionsheet, animated: true, completion: nil)
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView==scheduletodaytableview{
        return TodaySchedulesArray.count
        }else{
            return YesterdaySchedulesArray.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cells", for: indexPath) as! TableViewCell
        if tableView==scheduletodaytableview {
        cell.scheduletimecolorview.clipsToBounds = true
        cell.scheduletimecolorview.layer.cornerRadius = 30
        cell.scheduletimecolorview.layer.maskedCorners = [.layerMinXMaxYCorner]
        
        cell.scheduletimeimagebackview.translatesAutoresizingMaskIntoConstraints = false
        cell.scheduletimeimagebackview.layoutIfNeeded()
//        cell.scheduletimeimagebackview.layer.cornerRadius = cell.scheduletimeimagebackview.frame.height * 0.2
            //vinay here-
        cell.scheduletimeimagebackview.layer.cornerRadius = 15
        cell.scheduletimeimagebackview.layer.masksToBounds = true
        
        cell.scheduletimeeyeview.translatesAutoresizingMaskIntoConstraints = false
        cell.scheduletimeeyeview.layoutIfNeeded()
        cell.scheduletimeeyeview.layer.cornerRadius = cell.scheduletimeeyeview.frame.height * 0.5
        cell.scheduletimeeyeview.layer.masksToBounds = true
        
        
        
        //cell.scheduletimeimageview.image = UIImage(named:"Dot")

//            if indexPath.row%3==0 {
//                 cell.scheduletimecolorview.backgroundColor = abc[0]
//                 cell.scheduletimecolorbackview.backgroundColor = bca[0]
//            }else if indexPath.row%2==0 {
//                 cell.scheduletimecolorview.backgroundColor = abc[2]
//                 cell.scheduletimecolorbackview.backgroundColor = bca[2]
//            } else {
//                cell.scheduletimecolorview.backgroundColor = abc[1]
//                cell.scheduletimecolorbackview.backgroundColor = bca[1]
//            }
            
            
//            if indexPath.row == AppScheduleTodayTimeArray.count-1 {
//                cell.scheduletimecolorview.backgroundColor = abc[indexPath.row]
//                cell.scheduletimecolorbackview.backgroundColor = UIColor.white
//            } else {
//                cell.scheduletimecolorview.backgroundColor = abc[indexPath.row]
//                cell.scheduletimecolorbackview.backgroundColor = bca[indexPath.row]
//            }
            
            cell.scheduletimenamelbl.text = TodaySchedulesArray[indexPath.row]["AppName"] as? String
            cell.scheduletimeimageview.image = UIImage(named: cell.scheduletimenamelbl.text!)
            cell.scheduletimeimageview.layer.cornerRadius = 20
            cell.scheduletimeimageview.layer.masksToBounds = true
            
            cell.scheduletimecategorynamelbl.text = TodaySchedulesArray[indexPath.row]["CategoryName"] as? String
            cell.scheduletimecolorview.backgroundColor = UIColor.init(named: cell.scheduletimecategorynamelbl.text!)
            if indexPath.row == TodaySchedulesArray.count-1 {
                
                cell.scheduletimecolorbackview.backgroundColor = UIColor.white
            } else {
                let colorname = TodaySchedulesArray[indexPath.row + 1]["CategoryName"] as? String
                cell.scheduletimecolorbackview.backgroundColor = UIColor.init(named: colorname!)
            }
            
            let colorname = TodaySchedulesArray[0]["CategoryName"] as? String
            defaultColorview.backgroundColor = UIColor.init(named: colorname!)
            
            
            cell.timelbl.text = convertTimeStr( self.AppScheduleTodayTimeArray[indexPath.row] as String)
       //vinay here-
       cell.dashboardnextbtn.tag = indexPath.row
       cell.dashboardnextbtn.addTarget(self, action: #selector(addToCartAct), for: .touchUpInside)
        return cell
    } else {
            
            cell.scheduleyesterimgbackview.translatesAutoresizingMaskIntoConstraints = false
            cell.scheduleyesterimgbackview.layoutIfNeeded()
//            cell.scheduleyesterimgbackview.layer.cornerRadius = cell.scheduleyesterimgbackview.frame.height * 0.2
            //vinay here-
            cell.scheduleyesterimgbackview.layer.cornerRadius = 15
            cell.scheduleyesterimgbackview.layer.masksToBounds = true
            
            cell.scheduleyesterdayeyeview.translatesAutoresizingMaskIntoConstraints = false
            cell.scheduleyesterdayeyeview.layoutIfNeeded()
            cell.scheduleyesterdayeyeview.layer.cornerRadius = cell.scheduleyesterdayeyeview.frame.height * 0.5
            cell.scheduleyesterdayeyeview.layer.masksToBounds = true
            
            //cell.scheduleyesterimgview.image = UIImage(named: "Dot")
            cell.scheduleyesternamelbl.text = YesterdaySchedulesArray[indexPath.row]["AppName"] as? String
            cell.scheduleyesterimgview.image = UIImage(named: cell.scheduleyesternamelbl.text!)
            cell.scheduleyesterimgview.layer.cornerRadius = 20
            cell.scheduleyesterimgview.layer.masksToBounds = true
            
            cell.scheduleyestercategorynamelbl.text = YesterdaySchedulesArray[indexPath.row]["CategoryName"] as? String
            cell.timelbl.text = convertTimeStr(self.AppScheduleYesterdayTimeArray[indexPath.row] as String)
            
            return cell
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView==scheduletodaytableview {
        return 150.0;//Choose your custom row height
        }; return 150.0;
    }
    @objc func addToCartAct(sender: UIButton) {
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Meditation") as! Meditation
        myView.ScheduleDict = TodaySchedulesArray[sender.tag] as! [String : Any]
        myView.timeStr = self.AppScheduleTodayTimeArray[sender.tag] as String
        self.navigationController?.pushViewController(myView, animated: true)
        
    }
    
    func convertTimeStr(_ date: String) -> String
      {
          let dateFormatter = DateFormatter()
          dateFormatter.dateFormat = "H:mm"
          let date = dateFormatter.date(from: date)
          dateFormatter.dateFormat = "h:mm a"
          return  dateFormatter.string(from: date!)

      }

    @IBAction func backbtn(_ sender: Any) {
        
        self.navigationController?.popViewController(animated: true)
        
    }
    
    @IBAction func userbtn(_ sender: Any) {
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
        self.navigationController?.pushViewController(myView, animated: true)
        
    }
    
    @IBAction func nextbtn(_ sender: Any) {
        print("ScheduleTiming")
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "AlarmSet") as! AlarmSet
        myView.ScheduleDict = self.ScheduleDict
        self.navigationController?.pushViewController(myView, animated: true)
       // self.PostScheduleTime()
        
    }
    
    @IBAction func settingBtnAction(_ sender: UIButton) {
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "AlarmSet") as! AlarmSet
        myView.settingActive = true
        myView.ScheduleDict = self.ScheduleDict
        self.navigationController?.pushViewController(myView, animated: false)
    }
    
}

//MARK: - UIScrollViewDelegate -
extension ScheduleTiming : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        
        let collectionOffset = scrollView.contentOffset.y
        if collectionOffset > 50 {
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = false
            }
        }else{
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = true
            }
        }
    }
}

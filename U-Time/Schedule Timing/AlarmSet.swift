//
//  AlarmSet.swift
//  U-Time
//
//  Created by Silstone on 27/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import EventKit

class AlarmSet: UIViewController,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var switchbtn: UISwitch!
    
    @IBOutlet weak var alarmsethidebtn: UIButton!
    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var alarmsetview: UIView!
    @IBOutlet weak var switchcalenderbtn: UISwitch!
    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var scheduleview: UIView!
    var settingActive : Bool = false
    var savedEventId = ""
    var ScheduleTypeStr = ""
    @IBOutlet weak var ScheduleStartTimeLbl: UILabel!
    @IBOutlet weak var scheduleDateWithTimelbl: UILabel!
    var TodaySchedulesArray = [NSDictionary]()
    var ScheduleDict = [String: Any]()
    var AppScheduleTimeArray = [NSString]()
    var UserImpactFactorsTimeArray = [NSDictionary]()
    @IBOutlet weak var scheduleTable: UITableView!
    var morningDate: Date? = Date.FromString("05:00:00")
    var commonFunctions = CommonFunctions()
    var isFromDashboard : Bool = false
    @IBOutlet weak var weeklyScheduleLabel: UILabel!
    @IBOutlet weak var scheduletodayheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var viewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var clockview: UIView!
    @IBOutlet weak var titleNavigationLable: UILabel!
    @IBOutlet weak var alarmsetBackview: UIView!
    let eventStore = EKEventStore()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //uncomment this-
        self.updateLayout(dict: ScheduleDict["data"] as! NSDictionary)

      switchbtn.translatesAutoresizingMaskIntoConstraints = false
      switchbtn.layoutIfNeeded()
      switchbtn.layer.cornerRadius = switchbtn.frame.height * 0.45
      switchbtn.layer.masksToBounds = true
        
      switchcalenderbtn.translatesAutoresizingMaskIntoConstraints = false
      switchcalenderbtn.layoutIfNeeded()
      switchcalenderbtn.layer.cornerRadius = switchcalenderbtn.frame.height * 0.45
      switchcalenderbtn.layer.masksToBounds = true
        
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
      
      alarmsetview.translatesAutoresizingMaskIntoConstraints = false
      alarmsetview.layoutIfNeeded()
      alarmsetview.layer.cornerRadius = switchbtn.frame.height * 0.4
      alarmsetview.layer.masksToBounds = true
        
     //vinay here-
        clockview.translatesAutoresizingMaskIntoConstraints = false
        clockview.layoutIfNeeded()
        clockview.layer.cornerRadius = clockview.frame.height * 0.2
        clockview.layer.masksToBounds = true
        NotificationCenter.default.addObserver(self, selector: #selector(self.popView(notification:)), name: Notification.Name("isFromSetAlarm"), object: nil)
        
        if settingActive {
            self.alarmsetbutn(NSNull.self)
        } else {
             self.alarmsetview.isHidden = true
                alarmsethidebtn.isHidden = true
        }
    }
    
    // handle notification
    @objc func popView(notification: NSNotification) {
        self.navigationController?.popViewController(animated: true)
    }
    //vinay here-
    func getDayOfWeek(_ today:String) -> Int? {
        let formatter  = DateFormatter()
        formatter.dateFormat = "dd-MMM-yyyy HH:mm a"
        guard let todayDate = formatter.date(from: today) else { return nil }
        let myCalendar = Calendar(identifier: .gregorian)
        let weekDay = myCalendar.component(.weekday, from: todayDate)
        return weekDay
    }
    
    func Weekday(dayNumber:Int) -> String {
        
        switch dayNumber {
            case 1:
            return "WEEKLY - Sunday"
            case 2:
            return "WEEKLY - Monday"
            case 3:
            return "WEEKLY - Tuesday"
            case 4:
            return "WEEKLY - Wednesday"
            case 5:
            return "WEEKLY - Thursday"
            case 6:
            return "WEEKLY - Friday"
            case 7:
            return "WEEKLY - Saturday"
        default:
            break
        }
        return ""
    }
    
    //vinay here-
    func updateLayout(dict:NSDictionary)  {
        
        //self.ScheduleStartTimeLbl.text = dict["ScheduleStartTime"] as? String
        //self.scheduleDateWithTimelbl.text = dict["ScheduleStartTime"] as? String
        if isFromDashboard == true {
            TodaySchedulesArray = dict["UserSchedules"] as! [NSDictionary]
            for Dict in self.TodaySchedulesArray {
                let ScheduleTime = Dict["ScheduleTime"] as! String
                self.AppScheduleTimeArray.append(ScheduleTime as NSString)
            }
        } else {
            TodaySchedulesArray = dict["TodaySchedules"] as! [NSDictionary]
            for Dict in self.TodaySchedulesArray {
                let ScheduleTime = Dict["ScheduleTime"] as! String
                self.AppScheduleTimeArray.append(ScheduleTime as NSString)
            }
        }
        UserImpactFactorsTimeArray = dict["UserImpactFactors"] as! [NSDictionary]
        
        if TodaySchedulesArray.count>0 {
           // self.getScheduleTime(UserSchedules:TodaySchedulesArray as NSArray)
//             let FromTime = AppScheduleTimeArray[0] as String
//             let ToTime =  AppScheduleTimeArray[AppScheduleTimeArray.count-1] as String
//             let todayDate = self.convertDateStr(dict["ScheduleStartTime"] as! String)
//             self.scheduleDateWithTimelbl.text = "\(todayDate) \(FromTime) - \(ToTime)"
            if ScheduleTypeStr == "weekly" {
                
                let FromTime = AppScheduleTimeArray[0] as String
                //let ToTime =  AppScheduleTimeArray[AppScheduleTimeArray.count-1] as String
                let ToTime =  self.TodaySchedulesArray[self.TodaySchedulesArray.count-1]["EndTime"] as! String
                let Dict = self.ScheduleDict["data"] as! [String: Any]
                let weekday = getDayOfWeek(Dict["ScheduleStartTime"] as! String)
                weeklyScheduleLabel.text = self.Weekday(dayNumber: weekday!)
                self.scheduleDateWithTimelbl.text = "\(String(describing: weeklyScheduleLabel.text!)), \(convertTimeStr(FromTime)) - \(convertTimeStr(ToTime))"
                
            } else {
                let FromTime = AppScheduleTimeArray[0] as String
                //let ToTime =  AppScheduleTimeArray[AppScheduleTimeArray.count-1] as String
                let ToTime =  self.TodaySchedulesArray[self.TodaySchedulesArray.count-1]["EndTime"] as! String
                
                let todayDate = self.convertDateToStr(date: NSDate())
                self.scheduleDateWithTimelbl.text = "\(todayDate) \(convertTimeStr(FromTime)) - \(convertTimeStr(ToTime))"
            }
            // self.durationlbl.text = "0 Hrs of yoÜ"
             self.scheduleTable.reloadData()
            self.updateConstraints()
             
        }
        
    }
    
    //vinay here-
    func updateConstraints()  {
        
        let width:CGFloat = 150.0;
        scheduletodayheightconstraint.constant = width * CGFloat(TodaySchedulesArray.count)
        viewheightconstraint.constant = 350.0 + scheduletodayheightconstraint.constant 
    }
    
       func getScheduleTime(UserSchedules:NSArray) {
            
        var SessionStr = ""
        if UserSchedules.count>0  {
            let SessionDict = UserSchedules[0] as? [String:Any]
            SessionStr = SessionDict?["Session"] as! String
            ScheduleTypeStr = SessionDict?["ScheduleType"] as! String
            if ScheduleTypeStr == "weekly" {
                let Dict = self.ScheduleDict["data"] as! [String: Any]
                if let weekday = getDayOfWeek(Dict["ScheduleStartTime"] as! String) {
                    print(self.Weekday(dayNumber: weekday))
                    weeklyScheduleLabel.text = self.Weekday(dayNumber: weekday)
                } else {
                    print("bad input")
                }
            }else{
                weeklyScheduleLabel.text = ""
            }
        }
        print(SessionStr)

        if SessionStr=="morning"  {
            self.morningDate = Date.FromString("06:30:00")
            updateUserBusyScheduleMorning(UserSchedules: UserSchedules)
        }else{
            self.morningDate = Date.FromString("18:00:00")
            updateUserBusyScheduleEvening(UserSchedules: UserSchedules)
        }
        }
     func updateUserBusyScheduleMorning(UserSchedules:NSArray) {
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
                                        AppScheduleTimeArray.append(myStringafd as NSString)
                        } else {
                            AppScheduleTimeArray.append(scheduleDate as NSString)
                        }
                        
                       
                        
                       // print(morningDate!)
                    }
           AppScheduleTimeArray = AppScheduleTimeArray.reversed()
            print(AppScheduleTimeArray)
        }
        
        func updateUserBusyScheduleEvening(UserSchedules:NSArray) {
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
                                        AppScheduleTimeArray.append(myStringafd as NSString)
                        } else {
                            AppScheduleTimeArray.append(scheduleDate as NSString)
                        }
                        
                        

                        
                       // print(morningDate!)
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
    
    func convertDateStr(_ date: String) -> String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MMM-yyyy HH:mm a"
        let date = dateFormatter.date(from: date)
        dateFormatter.dateFormat = "MMM dd, yyyy"
        return  dateFormatter.string(from: date!)

    }
    
    func convertDateHour(dateStr: String) -> String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "H:mm"
        let date = dateFormatter.date(from: dateStr)
        dateFormatter.dateFormat = "HH:mm:ss"
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        return  dateFormatter.string(from: date!)

    }
    
    func convertDateToStr(date:NSDate) -> String {
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        let myString = formatter.string(from: Date()) // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "MMM dd, yyyy"
        // again convert your date to string
        let myStringafd = formatter.string(from: yourDate!)

        return myStringafd
    }
    
  // var teacher = ["Dot","Keto","Vogue"]
    var suggestedname = ["Meditation","Cook","Fashion"]
    var viewlbl = ["Headspace","keto"," VogueFashion"]
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return TodaySchedulesArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
        cell.alarmfrontcolorview.clipsToBounds = true
        cell.alarmfrontcolorview.layer.cornerRadius = 30
        cell.alarmfrontcolorview.layer.maskedCorners = [.layerMinXMaxYCorner]
        
        cell.alarmimagebackview.translatesAutoresizingMaskIntoConstraints = false
        cell.alarmimagebackview.layoutIfNeeded()
        //cell.alarmimagebackview.layer.cornerRadius = cell.alarmimagebackview.frame.height * 0.1
        //vinay here-
        cell.alarmimagebackview.layer.cornerRadius = 15
        cell.alarmimagebackview.layer.masksToBounds = true
        
        cell.alarmeyebackview.translatesAutoresizingMaskIntoConstraints = false
        cell.alarmeyebackview.layoutIfNeeded()
        cell.alarmeyebackview.layer.cornerRadius = cell.alarmeyebackview.frame.height * 0.5
        cell.alarmeyebackview.layer.masksToBounds = true
        
        //cell.alarmimageview.image = UIImage(named:"Dot")
 
//        if indexPath.row%3==0 {
//             cell.alarmfrontcolorview.backgroundColor = abc[0]
//             cell.alarmbackcolorview.backgroundColor = bca[0]
//        }else if indexPath.row%2==0 {
//             cell.alarmfrontcolorview.backgroundColor = abc[2]
//             cell.alarmbackcolorview.backgroundColor = bca[2]
//        } else {
//            cell.alarmfrontcolorview.backgroundColor = abc[1]
//            cell.alarmbackcolorview.backgroundColor = bca[1]
//        }
        
        cell.alarmviewlbl.text = TodaySchedulesArray[indexPath.row]["AppName"] as? String
        cell.alarmimageview.image = UIImage(named: cell.alarmviewlbl.text!)
        cell.alarmimageview.layer.cornerRadius = 20
        cell.alarmimageview.layer.masksToBounds = true
        
        cell.alarmimagenamelbl.text = TodaySchedulesArray[indexPath.row]["CategoryName"] as? String
        cell.alarmfrontcolorview.backgroundColor = UIColor.init(named: cell.alarmimagenamelbl.text!)
        if indexPath.row == TodaySchedulesArray.count-1 {
            
            cell.alarmbackcolorview.backgroundColor = UIColor.white
        } else {
            let colorname = TodaySchedulesArray[indexPath.row + 1]["CategoryName"] as? String
            cell.alarmbackcolorview.backgroundColor = UIColor.init(named: colorname!)
        }
        
        let colorname = TodaySchedulesArray[0]["CategoryName"] as? String
        alarmsetBackview.backgroundColor = UIColor.init(named: colorname!)
        
        //vinay here-
        cell.dashboardnextbtn.tag = indexPath.row
        cell.dashboardnextbtn.addTarget(self, action: #selector(addToCartAct), for: .touchUpInside)
        cell.timelbl.text = convertTimeStr(self.AppScheduleTimeArray[indexPath.row] as String)
        
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150.0;//Choose your custom row height
    }

    func convertTimeStr(_ date: String) -> String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "H:mm"
        let date = dateFormatter.date(from: date)
        dateFormatter.dateFormat = "h:mm a"
        return  dateFormatter.string(from: date!)

    }
    @objc func addToCartAct(sender: UIButton) {
    
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Meditation") as! Meditation
        myView.ScheduleDict = TodaySchedulesArray[sender.tag] as! [String : Any]
        myView.timeStr = self.AppScheduleTimeArray[sender.tag] as String
        myView.isFromSetAlarm = true
        self.navigationController?.pushViewController(myView, animated: true)
    
    }
    
    @IBAction func switchbutton(_ sender: Any) {
        
        if self.AppScheduleTimeArray.count>0{
            
            DispatchQueue.main.async {
                              if self.switchbtn.isOn {
                                  
                                 
                                  let eventStore = EKEventStore()
                                  eventStore.requestAccess(
                                      to: EKEntityType.event, completion: {(granted, error) in
                                          if !granted {
                                              print("Access to store not granted")
                                              self.switchbtn.isOn = false
                                              print(error!.localizedDescription)
                                          } else {
                                              print("Access granted")
                                              self.createReminder(in: eventStore)
                                          }
                                  })
                              } else {
                                  
                              }
                           }
            
        }
        
    }
    
    func createReminder(in eventStore: EKEventStore) {

        let reminder = EKEvent(eventStore: eventStore)

        reminder.title =  "Reminder UTime"
        reminder.calendar =
            eventStore.defaultCalendarForNewEvents
        let ReminderTime = self.convertDateHour(dateStr: (self.AppScheduleTimeArray[0] as String?)!)
        let date = Date.FromString(ReminderTime)
//        let alarm = EKAlarm(absoluteDate: date!)
//        reminder.addAlarm(alarm)
//
//        let earlierDate = date!.addingTimeInterval(-60 * 60)
//        let earlierAlarm = EKAlarm(absoluteDate: earlierDate)
//        reminder.addAlarm(earlierAlarm)
//
//        reminder.startDate = date
//        reminder.endDate = date!.addingTimeInterval(30 * 60)
//
//        do {
//            try eventStore.save(reminder, span: .thisEvent, commit: true)
//        } catch let error  {
//            print("Reminder failed with error \(error.localizedDescription)")
//            return
//        }
        
        //For Reminder App
        let endDate = date!.timeIntervalSince1970
        self.create_Reminder(feedKey: "", endOn: endDate, FeedText: ScheduleDict["CategoryName"] as? String ?? "")

        // Create the actions
      // self.commonFunctions.ShowAlertWithoutTittle(message: "Reminder has been successfully created in your iPhone Reminders app", in: self)

    }
    
    @IBAction func addEventtoColendar(_ sender: UISwitch) {
        
        if self.AppScheduleTimeArray.count>0 {
            if switchcalenderbtn.isOn {
               // self.addEventToColendar()
              
                for scheduleDict in TodaySchedulesArray {
                   // let scheduleDict = TodaySchedulesArray[index]
                    //var scheduleStartTime = self.convertDateHour(dateStr: scheduleDict["EndTime"] as! String)
                    let scheduleStartTime = self.convertDateHour(dateStr: scheduleDict["ScheduleTime"] as! String)
                    let scheduleEndTime = self.convertDateHour(dateStr: scheduleDict["EndTime"] as! String)
                    
                    self.addSlotwithEvent(titleEvent: scheduleDict["CategoryName"] as! String, ScheduleType: scheduleDict["ScheduleType"] as! String, slotStartTime: scheduleStartTime, EndTime: scheduleEndTime)
                }
                
            } else {
               // self.removeEventFromColendar()
            }
        }
        
    }
    
    
    func addSlotwithEvent(titleEvent:String,ScheduleType:String,slotStartTime:String,EndTime:String) {
        
                let store = EKEventStore()
                store.requestAccess(to: .event) {(granted, error) in
                    if !granted { return }
                    let event = EKEvent(eventStore: store)
                    event.title = "UTime Schedule - \(titleEvent)"
        //            event.startDate = NSDate() as Date //today
        //            event.startDate = event.startDate.addingTimeInterval(7*60)
        //            //event.endDate = event.startDate.dateByAddingTimeInterval(60*60) //1 hour long meeting
        //            event.endDate = event.startDate.addingTimeInterval(30*60)
                    
                    //vinay here-
//                    event.startDate = Date.FromString((self.AppScheduleTimeArray[0] as String?)!)
                    event.startDate = Date.FromString(slotStartTime)
                    //event.endDate = Date.FromString((self.AppScheduleTimeArray[self.AppScheduleTimeArray.count-1] as String?)!)
                    //vinay here-
//                    let str2 = ScheduleTime.replacingOccurrences(of: " min", with: "")
//                    let TimeInMin = Int(str2)
//                    event.endDate = event.startDate?.addingTimeInterval(TimeInterval(TimeInMin!*60))
                    event.endDate = Date.FromStringDate(EndTime)
                    
                    let aInterval: TimeInterval = -5 * 60
                    let alaram = EKAlarm(relativeOffset: aInterval)
                    event.alarms = [alaram]
                    
                    
                    if ScheduleType == "daily"{
                        
                        let recurrenceRule = EKRecurrenceRule.init(
                                                       recurrenceWith: .daily,
                                                       interval: 1,
                                                       daysOfTheWeek: nil,
                                                       daysOfTheMonth: nil,
                                                       monthsOfTheYear: nil,
                                                       weeksOfTheYear: nil,
                                                       daysOfTheYear: nil,
                                                       setPositions: nil,
                                                       end: EKRecurrenceEnd.init(end:event.endDate)
                                                   )

                                    event.recurrenceRules = [recurrenceRule]
                                    
                                    print(event.startDate!,event.endDate!)
                                    event.calendar = store.defaultCalendarForNewEvents
                                    do {
                                        try store.save(event, span: .thisEvent, commit: true)
                                        self.savedEventId = event.eventIdentifier //save event id to access this particular event later
                        //                self.commonFunctions.ShowAlertWithoutTittle(message: "Event Created Successfully in Calendar", in: self)
                                        
                                    } catch {
                                        // Display error to user
                                    }
                        
                    }else{
                        
                        let recurrenceRule = EKRecurrenceRule.init(
                                                       recurrenceWith: .weekly,
                                                       interval: 1,
                                                       daysOfTheWeek: nil,
                                                       daysOfTheMonth: nil,
                                                       monthsOfTheYear: nil,
                                                       weeksOfTheYear: nil,
                                                       daysOfTheYear: nil,
                                                       setPositions: nil,
                                                       end: EKRecurrenceEnd.init(end:event.endDate)
                                                   )

                                    event.recurrenceRules = [recurrenceRule]
                                    
                                    print(event.startDate!,event.endDate!)
                                    event.calendar = store.defaultCalendarForNewEvents
                                    do {
                                        try store.save(event, span: .thisEvent, commit: true)
                                        self.savedEventId = event.eventIdentifier //save event id to access this particular event later
                        //                self.commonFunctions.ShowAlertWithoutTittle(message: "Event Created Successfully in Calendar", in: self)
                                        
                                    } catch {
                                        // Display error to user
                                    }
                        
                    }
                    
                    
                }
        
        
    }
   /*
    func addEventToColendar() {
        let store = EKEventStore()
        store.requestAccess(to: .event) {(granted, error) in
            if !granted { return }
            let event = EKEvent(eventStore: store)
            event.title = "Start UTime Schedule"
//            event.startDate = NSDate() as Date //today
//            event.startDate = event.startDate.addingTimeInterval(7*60)
//            //event.endDate = event.startDate.dateByAddingTimeInterval(60*60) //1 hour long meeting
//            event.endDate = event.startDate.addingTimeInterval(30*60)
            
            //vinay here-
            event.startDate = Date.FromString((self.AppScheduleTimeArray[0] as String?)!)
            event.endDate = Date.FromString((self.AppScheduleTimeArray[self.AppScheduleTimeArray.count-1] as String?)!)
            let aInterval: TimeInterval = -5 * 60
            let alaram = EKAlarm(relativeOffset: aInterval)
            event.alarms = [alaram]
            let recurrenceRule = EKRecurrenceRule.init(
                               recurrenceWith: .daily,
                               interval: 1,
                               daysOfTheWeek: nil,
                               daysOfTheMonth: nil,
                               monthsOfTheYear: nil,
                               weeksOfTheYear: nil,
                               daysOfTheYear: nil,
                               setPositions: nil,
                               end: EKRecurrenceEnd.init(end:event.endDate)
                           )

            event.recurrenceRules = [recurrenceRule]
            
            print(event.startDate!,event.endDate!)
            event.calendar = store.defaultCalendarForNewEvents
            do {
                try store.save(event, span: .thisEvent, commit: true)
                self.savedEventId = event.eventIdentifier //save event id to access this particular event later
//                self.commonFunctions.ShowAlertWithoutTittle(message: "Event Created Successfully in Calendar", in: self)
                
            } catch {
                // Display error to user
            }
        }
    }
    
    */
    
    func removeEventFromColendar(){
        let store = EKEventStore()
        store.requestAccess(to:.event) {(granted, error) in
            if !granted { return }
            let eventToRemove = store.event(withIdentifier: self.savedEventId)
            if eventToRemove != nil {
                do {
                    try store.remove(eventToRemove!, span: .thisEvent, commit: true)
                } catch {
                    // Display error to user
                }
            }
        }
    }
    
    @IBAction func alarmsetbutn(_ sender: Any) {
        UIView.animate(withDuration: 0.7,
                       delay: 0.4,
                       usingSpringWithDamping: 0.5,
                       initialSpringVelocity: 0.1,
                       options: .curveEaseInOut,
                       animations: { () -> Void in
                        self.alarmsetview.isHidden = false
                        self.view.layoutIfNeeded()

        },
                       completion: nil)
        alarmsethidebtn.isHidden = false
       
    }
    
    @IBAction func alarmhidebtn(_ sender: Any) {
        alarmsethidebtn.isHidden = true
        self.alarmsetview.isHidden = true
    }
    
    @IBAction func userbtn(_ sender: Any) {
        
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
    
    self.navigationController?.pushViewController(myView, animated: true)
        
        
    }
    @IBAction func backButton(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func endUBtnAction(_ sender: UIButton) {
        
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: Dashboard.self) {
                self.navigationController!.popToViewController(controller, animated: true)
                break
            }
        }
        
    }
}
//MARK: - UIScrollViewDelegate -
extension AlarmSet : UIScrollViewDelegate{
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

extension AlarmSet {
    //MARK: Add reminder
    func create_Reminder(feedKey: String, endOn: Double, FeedText:String) {
        eventStore.requestAccess(to: .reminder) { (granted, error) in
            if (granted) && (error == nil) {
                let reminder: EKReminder = EKReminder(eventStore: self.eventStore)
                reminder.title = "UTime"
                reminder.priority = 2
                reminder.notes = FeedText
                let alarmTime = Date(timeIntervalSince1970: endOn)
                let alarm = EKAlarm(absoluteDate: alarmTime)
                reminder.addAlarm(alarm)

                reminder.calendar = self.eventStore.defaultCalendarForNewReminders()

                do {
                    try self.eventStore.save(reminder, commit: true)
                    
                } catch let error as NSError {
                    DispatchQueue.main.async {
                        print("failed to save event with error : \(error)")
                    }

                }
                print("Saved Event")
            }
            else {
                DispatchQueue.main.async {
                print("failed to save event with error : \(String(describing: error)) or access not granted")
                    
                }
            }
        }
    }

}

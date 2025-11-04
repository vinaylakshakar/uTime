//
//  Meditation.swift
//  U-Time
//
//  Created by Silstone on 21/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import AuthenticationServices
import AudioToolbox
import iProgressHUD
import HealthKit
import HealthKitUI
import EventKit

class Meditation: UIViewController {
    @IBOutlet weak var editschedulebtn: UIButton!
    @IBOutlet weak var enterhorsbtn: UIButton!
    
    @IBOutlet weak var repeatview: UIView!
    @IBOutlet weak var hoursview: UIView!
    @IBOutlet weak var meditationview: UIView!
    //vinay here-
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var ScheduleDict = [String: Any]()
    var timeStr = ""
    @IBOutlet weak var categoryNameLable: UILabel!
    @IBOutlet weak var appNameLable: UILabel!
    @IBOutlet weak var timeLable: UILabel!
    @IBOutlet weak var categoryHoursLable: UILabel!
    @IBOutlet weak var appImageView: UIImageView!
    //For Healthkit
    let healthStore = HKHealthStore()
    @IBOutlet weak var roundView: UIView!
    @IBOutlet weak var timePickerView: UIView!
    @IBOutlet weak var selectTimePicker: UIDatePicker!
    var selectedDate = ""
    var isFromSetAlarm = false
    @IBOutlet weak var alarmsethidebtn: UIButton!
    @IBOutlet weak var alarmsetview: UIView!
    @IBOutlet weak var switchbtn: UISwitch!
    @IBOutlet weak var switchcalenderbtn: UISwitch!
    var savedEventId = ""
    let eventStore = EKEventStore()
    @IBOutlet weak var SpendCategoryHourslable: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("ScheduleDict-",ScheduleDict)
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        meditationview.clipsToBounds = true
        meditationview.layer.cornerRadius = 30
        meditationview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        hoursview.clipsToBounds = true
        hoursview.layer.cornerRadius = 30
        hoursview.layer.maskedCorners = [.layerMinXMaxYCorner]
        
        roundView.clipsToBounds = true
        roundView.layer.cornerRadius = 30
        roundView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        if let title = editschedulebtn.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            editschedulebtn.titleLabel?.attributedText = attributeString
        }
        
        if let title = enterhorsbtn.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            enterhorsbtn.titleLabel?.attributedText = attributeString
        }
        
        repeatview.translatesAutoresizingMaskIntoConstraints = false
        repeatview.layoutIfNeeded()
        repeatview.layer.cornerRadius = repeatview.frame.height * 0.2
        repeatview.layer.masksToBounds = true
        
        self.setLayout()
        getHealthinfo()
    }
    func getHealthinfo() {
        if HKHealthStore.isHealthDataAvailable() {
            // Add code to use HealthKit here.
            let allTypes = Set([HKObjectType.workoutType(),
                                HKObjectType.quantityType(forIdentifier: .activeEnergyBurned)!,
                                HKObjectType.quantityType(forIdentifier: .distanceCycling)!,
                                HKObjectType.quantityType(forIdentifier: .distanceWalkingRunning)!,
                                HKObjectType.quantityType(forIdentifier: .heartRate)!])

            healthStore.requestAuthorization(toShare: allTypes, read: allTypes) { (success, error) in
                if !success {
                    // Handle the error here.
                    self.commonFunctions.ShowAlert(title: "HealthKit", message: error.debugDescription, in: self)
                }else{
                    print(allTypes)
                }
            }
        }else{
            
            print("App is not installed")
        }
    }
    
    func setLayout() {
        appNameLable.text = ScheduleDict["AppName"] as? String
        appImageView.image = UIImage(named: appNameLable.text!)
        appImageView.layer.cornerRadius = 20
        appImageView.layer.masksToBounds = true
        
        categoryNameLable.text = ScheduleDict["CategoryName"] as? String
        timeLable.text = convertTimeStr(timeStr)
        categoryHoursLable.text = "\(String(describing: categoryNameLable.text!)) Hours"
        
        let myDouble = (ScheduleDict["SpendCategoryHours"] as! NSString).doubleValue
        let doubleStr = String(format: "%.2f", myDouble)
        SpendCategoryHourslable.text = doubleStr
        
        alarmsetview.translatesAutoresizingMaskIntoConstraints = false
        alarmsetview.layoutIfNeeded()
        alarmsetview.layer.cornerRadius = switchbtn.frame.height * 0.4
        alarmsetview.layer.masksToBounds = true
        alarmsetview.isHidden = true
        
        switchbtn.translatesAutoresizingMaskIntoConstraints = false
        switchbtn.layoutIfNeeded()
        switchbtn.layer.cornerRadius = switchbtn.frame.height * 0.45
        switchbtn.layer.masksToBounds = true
          
        switchcalenderbtn.translatesAutoresizingMaskIntoConstraints = false
        switchcalenderbtn.layoutIfNeeded()
        switchcalenderbtn.layer.cornerRadius = switchcalenderbtn.frame.height * 0.45
        switchcalenderbtn.layer.masksToBounds = true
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
    @IBAction func enterHoursAction(_ sender: UIButton) {
        
        let vc = storyboard?.instantiateViewController(withIdentifier: "EnterAppHoursVC") as! EnterAppHoursVC//change this to your class name
        vc.ScheduleDict = self.ScheduleDict
        self.present(vc, animated: true, completion: nil)
    }
    @IBAction func cancelBtnAction(_ sender: UIButton) {
        selectedDate = ""
        timePickerView.isHidden  = true
        print(selectedDate)
    }
    @IBAction func doneBtnAction(_ sender: UIButton) {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"
        let HourMinStr = dateFormatter.string(from: selectTimePicker.date)
        selectedDate = HourMinStr
        timePickerView.isHidden  = true
        print(selectedDate)
        EditSchedule()
    }
    @IBAction func editScheduleTime(_ sender: UIButton) {
        timePickerView.isHidden  = false
    }
    
    @IBAction func alarmhidebtn(_ sender: Any) {
        alarmsethidebtn.isHidden = true
        self.alarmsetview.isHidden = true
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
    
    @IBAction func switchbutton(_ sender: Any) {
        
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
    
    func createReminder(in eventStore: EKEventStore) {

        let reminder = EKEvent(eventStore: eventStore)

        reminder.title =  "Reminder UTime"
        reminder.calendar =
            eventStore.defaultCalendarForNewEvents
        let ReminderTime = convertHour(dateStr: self.timeStr)
        let date: Date? = Date.FromStringDate(ReminderTime)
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

    func convertHour(dateStr: String) -> String
       {
           let dateFormatter = DateFormatter()
           dateFormatter.dateFormat = "H:mm"
           let date = dateFormatter.date(from: dateStr)
           dateFormatter.dateFormat = "HH:mm:ss"
           dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
           return  dateFormatter.string(from: date!)

       }
    
    
    @IBAction func addEventtoColendar(_ sender: UISwitch) {
        
        if switchcalenderbtn.isOn {
           // self.addEventToColendar()
          
            let scheduleDict = ScheduleDict
            let scheduleStartTime = convertHour(dateStr: timeStr)
            let scheduleEndTime = convertHour(dateStr: scheduleDict["EndTime"] as! String)
           // scheduleStartTime = self.convertDateHour(dateStr: scheduleStartTime)
            self.addSlotwithEvent(titleEvent: scheduleDict["CategoryName"] as! String, ScheduleType: scheduleDict["ScheduleType"] as! String, slotStartTime: scheduleStartTime, EndTime: scheduleEndTime)
            
        } else {
           // self.removeEventFromColendar()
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
                        event.startDate = Date.FromStringDate(slotStartTime)
                        //event.endDate = Date.FromString((self.AppScheduleTimeArray[self.AppScheduleTimeArray.count-1] as String?)!)
                        //vinay here-
//                        let str2 = ScheduleTime.replacingOccurrences(of: " min", with: "")
//                        let TimeInMin = Int(str2)
//                        event.endDate = event.startDate?.addingTimeInterval(TimeInterval(TimeInMin!*60))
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
                                        
                            print("event slot timining-",event.startDate!,event.endDate!)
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
    //vinay here-
        func EditSchedule() {
            view.showProgress()
            let header: HTTPHeaders = [
                //            "Username": "sdsol",
                //            "Password": "sdsol99",
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
    //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
//            let userid = UserDefaults.standard.string(forKey: kUserID)!
//            let parameters: [String: Any] = ["scheduleId" : ScheduleDict["ScheduleId"]!, "scheduleTime":selectedDate, "appId" : ScheduleDict["AppId"]!]
            
            let param = "scheduleId=\(String(describing: ScheduleDict["ScheduleId"]!))&appId=\(String(describing: ScheduleDict["AppId"]!))&scheduleTime=\(selectedDate)"
            print(param)
            
            netwoking.callPostWithStr(apiFor: "EditSchedule", parameters: param) { (response) in
                print(param)
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    
                    
                    
                    print(response.result.value as Any)
                    
                    if let dic =  response.result.value as? [String : Any]{
                        
                        let status = (dic["status"]) as! String
                        let message = (dic["message"]) as! String
                        if (status == "1") {
                            if let responsedic =  dic["data"] as? [String : Any] {
                                print(responsedic)
                                
                                self.navigationController?.popViewController(animated: true)
                            }
                            
                            self.timeStr = self.selectedDate
                            self.timeLable.text = self.convertTimeStr(self.timeStr)
                            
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
    @IBAction func repeatBtnAction(_ sender: UIButton) {
        
        let actionsheet = UIAlertController(title: nil, message: "Would You like to repeat schedule as Yesterday?", preferredStyle: UIAlertController.Style.alert)
               
               actionsheet.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: { (action) -> Void in
                   self.PostYesterdayScheduleSingleApps()
                   
               }))
               actionsheet.addAction(UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel, handler: { (action) -> Void in
                   
                   
               }))
               
                self.present(actionsheet, animated: true, completion: nil)
        
    }
    @IBAction func doneOkAction(_ sender: UIButton) {
        
        if isFromSetAlarm {
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "isFromSetAlarm"), object: nil, userInfo: nil)
            self.navigationController?.popViewController(animated: false)
        }else{
            self.navigationController?.popViewController(animated: true)
        }
        
    }
    
        //vinay here-
            func PostYesterdayScheduleSingleApps() {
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
                            let scheduleIDStr = ScheduleDict["ScheduleId"]
                            let appIDStr = ScheduleDict["AppId"]
                            
                           // netwoking.callPostApi(headers: header, apiMethod: "PostYesterdayScheduleAllApp", params: parameters)
                let param = "scheduleId=\(String(describing: scheduleIDStr!))&appId=\(String(describing: appIDStr!))"
                            
                            netwoking.callPostWithStr(apiFor: "PostYesterdayScheduleSingleApps", parameters: param){ (response) in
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
                                            
                                            //self.GetSchedule()
                                            if let responsedic =  dic["data"] as? [String : Any] {
                                                print(responsedic)
                                                
                                            self.navigationController?.popViewController(animated: true)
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

    //MARK: Health kit integration
    
    
    
}
extension Date
{


    public static func FromStringDate(_ dateString: String) -> Date?
    {
        // Date detector.
        let detector = try! NSDataDetector(types: NSTextCheckingResult.CheckingType.date.rawValue)

        // Enumerate matches.
        var matchedDate: Date?
        var matchedTimeZone: TimeZone?
        detector.enumerateMatches(
            in: dateString,
            options: [],
            range: NSRange(location: 0, length: dateString.utf16.count),
            using:
            {
                (eachResult, _, _) in

                // Lookup matches.
                matchedDate = eachResult?.date
                matchedTimeZone = eachResult?.timeZone

                // Convert to GMT (!) if no timezone detected.
                if matchedTimeZone == nil, let detectedDate = matchedDate
                { matchedDate = Calendar.current.date(byAdding: .second, value: TimeZone.current.secondsFromGMT(), to: detectedDate)! }
        })

        // Result.
        return matchedDate
    }
}
extension Meditation {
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

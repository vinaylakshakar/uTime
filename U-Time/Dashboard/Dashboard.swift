//
//  Dashboard.swift
//  U-Time
//
//  Created by Silstone on 20/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import AuthenticationServices
import iProgressHUD
import HealthKit
import HealthKitUI
import SideMenu
@available(iOS 11.0, *)
class Dashboard: UIViewController,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var dashboardbackview: UIView!
    @IBOutlet weak var dashbordview: UIView!
    @IBOutlet weak var repeatallview: UIView!
    @IBOutlet weak var ulogoview: UIView!
    @IBOutlet weak var clockview: UIView!
    @IBOutlet weak var backroundedview: UIView!
    @IBOutlet weak var editschedule: UIButton!
    @IBOutlet weak var reddotview: UIView!
    
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var appScheduleArray = [NSDictionary]()
    var UserImpactFactorsTimeArray = [NSDictionary]()
    //vinay here-
    @IBOutlet weak var scheduleTable: UITableView!
    @IBOutlet weak var ScheduleStartTime: UILabel!
    @IBOutlet weak var WakeUPTime: UILabel!
    @IBOutlet weak var awardImage: UIImageView!
    @IBOutlet weak var durationlbl: UILabel!
    @IBOutlet weak var userLevel: UILabel!
    var morningDate: Date? = Date.FromString("05:00:00")
    var AppScheduleTimeArray = [NSString]()
    var ScheduleDict = [String: Any]()
    var ScheduleTypeStr = ""
    @IBOutlet weak var weeklyScheduleLabel: UILabel!
    @IBOutlet weak var scheduletodayheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var viewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var dashboardContentView: UIView!
    @IBOutlet weak var titleNavigationLable: UILabel!
    
    //For Healthkit
    let healthStore = HKHealthStore()
    
    @IBOutlet weak var scrollView: UIScrollView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        setLayout()
        setupSideMenu()
        getHealthinfo()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.GetDashboard()
    }
   
    //vinay here-
    func updateConstraints()  {
        
        let width:CGFloat = 150.0;
       // scheduletodayheightconstraint.constant = width * CGFloat(appScheduleArray.count)
        viewheightconstraint.constant = 550.0 + (width * CGFloat(appScheduleArray.count))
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
        dashboardbackview.backgroundColor = UIColor.init(red: 141.0/255.0, green: 220.0/255.0, blue: 228.0/255.0, alpha: 1.0)
        dashbordview.clipsToBounds = true
        dashbordview.layer.cornerRadius = 30
        dashbordview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        repeatallview.translatesAutoresizingMaskIntoConstraints = false
        repeatallview.layoutIfNeeded()
        repeatallview.layer.cornerRadius = repeatallview.frame.height * 0.2
        repeatallview.layer.masksToBounds = true
        
        ulogoview.translatesAutoresizingMaskIntoConstraints = false
        ulogoview.layoutIfNeeded()
        ulogoview.layer.cornerRadius = ulogoview.frame.height * 0.2
        ulogoview.layer.masksToBounds = true
        
        clockview.translatesAutoresizingMaskIntoConstraints = false
        clockview.layoutIfNeeded()
        clockview.layer.cornerRadius = clockview.frame.height * 0.2
        clockview.layer.masksToBounds = true
        
        if let title = editschedule.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            editschedule.titleLabel?.attributedText = attributeString
        }
        
        backroundedview.clipsToBounds = true
        backroundedview.layer.cornerRadius = 30
        backroundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        reddotview.translatesAutoresizingMaskIntoConstraints = false
        reddotview.layoutIfNeeded()
        reddotview.layer.cornerRadius = reddotview.frame.height * 0.5
        reddotview.layer.masksToBounds = true
        UserDefaults.standard.set(true, forKey: isOnboardingComplete)
    }
    
    //vinay here-
    func GetDashboard() {
                view.showProgress()
                AppScheduleTimeArray.removeAll()
                netwoking.GetDashboard(apiMethod: "", parameters: "") { (response) in
    
                    self.view.dismissProgress()
                    switch response.result {
                    case .success(_):
                        print(response.result.value as Any)
                        
                        if let dic = response.result.value as? [String:Any] {
                            
                            let Status = (dic["status"]) as! String
                            if (Status == "1") {
                                
                                let dataDict = dic["data"] as! [String:Any]
                                self.ScheduleDict = dic
                                self.appScheduleArray = dataDict["UserSchedules"] as! [NSDictionary]
                                 self.UserImpactFactorsTimeArray = dataDict["UserImpactFactors"] as! [NSDictionary]
                                
                                for Dict in self.appScheduleArray {
                                    let ScheduleTime = Dict["ScheduleTime"] as! String
                                    self.AppScheduleTimeArray.append(ScheduleTime as NSString)
                                }
//                                let sortedTime = self.getSortedTime(impactFactor: self.UserImpactFactorsTimeArray as NSArray)
//                                print(sortedTime)
                                
                                if self.appScheduleArray.count==0 {
                                    let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
                                        self.navigationController?.pushViewController(myView, animated: false)
                                } else {
                                    
                                    //vinay here-
                                    self.updateLayout(dict: dataDict as NSDictionary)
                                    
                                }
                                
                            }else{
                                let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
                                self.navigationController?.pushViewController(myView, animated: false)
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
    
    
//    func getSortedTime(impactFactor:NSArray) -> NSArray {
//
//        print(impactFactor)
//        var StartTimeArray = [Any]()
//
//        for dict in (impactFactor as? [[String:Any]])!  {
//            let TimeStr = "\(String(describing: dict["StartTime"]!))"
//            var morningDate: Date? = Date.FromString("05:00:00")
//            StartTimeArray.append(TimeStr)
//        }
//
//        dates.sort { (a, b) -> Bool in
//            a.earlierDate(b) == a
//        }
//
//    }
    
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
    func updateLayout(dict:NSDictionary)  {
        
        
       // self.getScheduleTime(UserSchedules: dict["UserSchedules"] as! NSArray)
         let Dict = self.ScheduleDict["data"] as! [String: Any]
        if ScheduleTypeStr == "weekly" {
            
            let FromTime = AppScheduleTimeArray[0] as String
            //let ToTime =  AppScheduleTimeArray[AppScheduleTimeArray.count-1] as String
            let ToTime =  self.appScheduleArray[self.appScheduleArray.count-1]["EndTime"] as! String
           
            let weekday = getDayOfWeek(Dict["ScheduleStartTime"] as! String)
            weeklyScheduleLabel.text = self.Weekday(dayNumber: weekday!)
            self.ScheduleStartTime.text = "\(String(describing: weeklyScheduleLabel.text!)), \(convertTimeStr(FromTime)) - \(convertTimeStr(ToTime))"
            
        } else {
            let FromTime = AppScheduleTimeArray[0] as String
            //let ToTime =  AppScheduleTimeArray[AppScheduleTimeArray.count-1] as String
            let ToTime =  self.appScheduleArray[self.appScheduleArray.count-1]["EndTime"] as! String
            
            let todayDate = self.convertDateToStr(date: NSDate())
            self.ScheduleStartTime.text = "\(todayDate) \(convertTimeStr(FromTime)) - \(convertTimeStr(ToTime))"
        }
//        let FromTime = AppScheduleTimeArray[0] as String
//        let ToTime =  AppScheduleTimeArray[AppScheduleTimeArray.count-1] as String
//
//        let todayDate = self.convertDateStr(dict["ScheduleStartTime"] as! String)
//        self.ScheduleStartTime.text = "\(todayDate) \(FromTime) - \(ToTime)"
        let myDouble = (Dict["Duration"] as! NSString).doubleValue
        let doubleStr = String(format: "%.2f", myDouble)
        self.durationlbl.text = "\(doubleStr) Hrs of you time"
        self.awardImage.image = UIImage(named: Dict["UserAward"] as! String)
        let replaced = (Dict["UserAward"] as! String).replacingOccurrences(of: "Level", with: "")
        self.userLevel.text = "Level \(replaced)"
        self.scheduleTable.reloadData()
        updateConstraints()
        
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
        //comment this
        //self.morningDate = Date.FromString("18:00:00")
        
        
        
        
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
    
    @IBAction func repeatAllAction(_ sender: UIButton) {
        
        let actionsheet = UIAlertController(title: nil, message: "Would You like to repeat schedule as Yesterday?", preferredStyle: UIAlertController.Style.alert)
        
        actionsheet.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: { (action) -> Void in
            self.PostYesterdayScheduleAllApp()
            
        }))
        actionsheet.addAction(UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel, handler: { (action) -> Void in
            
            
        }))
        
         self.present(actionsheet, animated: true, completion: nil)
    }
    
    
    //var teacher = ["Dot","Keto","Vogue"]
    var suggestedname = ["Meditation","Cook","Fashion"]
    var viewlbl = ["Headspace","keto"," VogueFashion"]
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return appScheduleArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
        cell.colorroundedview.clipsToBounds = true
        cell.colorroundedview.layer.cornerRadius = 30
        cell.colorroundedview.layer.maskedCorners = [.layerMinXMaxYCorner]
        
        cell.imgbaackview.translatesAutoresizingMaskIntoConstraints = false
        cell.imgbaackview.layoutIfNeeded()
//        cell.imgbaackview.layer.cornerRadius = cell.imgbaackview.frame.height * 0.05
        //vinay here-
        cell.imgbaackview.layer.cornerRadius = 15
        cell.imgbaackview.layer.masksToBounds = true
        
        cell.eyebackview.translatesAutoresizingMaskIntoConstraints = false
        cell.eyebackview.layoutIfNeeded()
        cell.eyebackview.layer.cornerRadius = cell.eyebackview.frame.height * 0.5
        cell.eyebackview.layer.masksToBounds = true
        
        //cell.imgview.image = UIImage(named: "Dot")
        
        print(morningDate!)
        
//        if indexPath.row%3==0 {
//             cell.colorroundedview.backgroundColor = abc[0]
//             cell.backviewcolor.backgroundColor = bca[0]
//        }else if indexPath.row%2==0 {
//             cell.colorroundedview.backgroundColor = abc[2]
//             cell.backviewcolor.backgroundColor = bca[2]
//        } else {
//            cell.colorroundedview.backgroundColor = abc[1]
//            cell.backviewcolor.backgroundColor = bca[1]
//        }
//
        cell.imgnamelbl.text = appScheduleArray[indexPath.row]["CategoryName"] as? String
        cell.colorroundedview.backgroundColor = UIColor.init(named: cell.imgnamelbl.text!)
        if indexPath.row == appScheduleArray.count-1 {
            
            cell.backviewcolor.backgroundColor = UIColor.white
        } else {
            let colorname = appScheduleArray[indexPath.row + 1]["CategoryName"] as? String
            cell.backviewcolor.backgroundColor = UIColor.init(named: colorname!)
        }
        
        let colorname = appScheduleArray[0]["CategoryName"] as? String
        dashboardbackview.backgroundColor = UIColor.init(named: colorname!)
//        cell.colorroundedview.backgroundColor = abc[indexPath.row]
//        cell.backviewcolor.backgroundColor = bca[indexPath.row]
       
        cell.viewlbl.text = appScheduleArray[indexPath.row]["AppName"] as? String
        cell.imgview.image = UIImage(named: cell.viewlbl.text!)
//        let imgUrl = URL(string:"https://is3-ssl.mzstatic.com/image/thumb/Purple113/v4/4f/0e/bc/4f0ebcf8-b200-03d3-5782-4793c2e445f0/AppIcon-0-0-1x_U007emarketing-0-0-0-6-0-0-85-220.png/1200x630wa.png" )
//        cell.imgview.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: "user"))
        cell.imgview.layer.cornerRadius = 20
        cell.imgview.layer.masksToBounds = true
        
//        cell.imgnamelbl.text = appScheduleArray[indexPath.row]["CategoryName"] as? String
        cell.timelbl.text = convertTimeStr(self.AppScheduleTimeArray[indexPath.row] as String)
        //vinay here-
        cell.dashboardnextbtn.tag = indexPath.row
        cell.dashboardnextbtn.addTarget(self, action: #selector(addToCartAct), for: .touchUpInside)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat{
        return 150.0;//Choose your custom row height
    }
    @objc func addToCartAct(sender: UIButton) {
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Meditation") as! Meditation
        myView.ScheduleDict = appScheduleArray[sender.tag] as! [String : Any]
        myView.timeStr = self.AppScheduleTimeArray[sender.tag] as String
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
    
    @IBAction func notificationbtn(_ sender: Any) {
//        let myView = self.storyboard?.instantiateViewController(withIdentifier: "ScheduleTiming") as! ScheduleTiming
//        self.navigationController?.pushViewController(myView, animated: true)
        //vinay here-
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "AlarmSet") as! AlarmSet
        myView.settingActive = true
        myView.isFromDashboard = true
        myView.ScheduleDict = self.ScheduleDict
        self.navigationController?.pushViewController(myView, animated: false)
    }
    
    @IBAction func userbtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
    @IBAction func editschedulebtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "EditSchedule") as! EditSchedule
        self.navigationController?.pushViewController(myView, animated: true)
        //vinay here-
//        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Meditation") as! Meditation
//        self.present(myView, animated: true, completion: nil)
    }
    
    private func setupSideMenu() {
    // Define the menus
    SideMenuManager.default.leftMenuNavigationController = storyboard?.instantiateViewController(withIdentifier:
        "LeftMenuNavigationController") as? SideMenuNavigationController
    }
    
        //vinay here-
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
                                
                                self.GetDashboard()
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
}

//MARK: - UIScrollViewDelegate -
extension Dashboard : UIScrollViewDelegate{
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
    
    /*
    func setTableViewWithScroll(_ scrollView: UIScrollView) {
        var heightFromTop = CGFloat(170)
        let collectionOffset = dashboardContentView.frame.origin.y
        heightFromTop = heightFromTop - collectionOffset
        if heightFromTop > 16 {
            //tableDistanceFromTop.constant = CGFloat(heightFromTop)
        }
    }
 */
}

extension Date
{


    public static func FromString(_ dateString: String) -> Date?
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

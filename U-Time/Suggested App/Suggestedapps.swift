//
//  Suggestedapps.swift
//  U-Time
//
//  Created by Silstone on 15/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import AuthenticationServices
import iProgressHUD

class Suggestedapps: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var searchicon: UIImageView!
    @IBOutlet weak var addbtn: UIButton!
    @IBOutlet weak var searchtextfield: UITextField!
    
  
    @IBOutlet weak var viewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var heightconstraint: NSLayoutConstraint!
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var crossbtn: UIButton!
    @IBOutlet var titleLable: UILabel!
    
   // var teacher = ["app1","app2","app3","app4"]
    //var CategoryName = ["Cook","Meditation","Fashion","Cook","Cook","Meditation","Fashion","Cook"]
    var CategoryNameArray = [String]()
   // var teachername = ["Carb Manager","Senza","Headspace","Glo"]
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var suggestedapp = [NSDictionary]()
    var hideshow = [Bool]()
    var appid = [String]()
    var AppID = [String:String]()
    var AppIDssss = [String:String]()
    var arrayappid = [String]()
    //vinay here-
    var filtered = [NSDictionary]()
    var searchActive : Bool = false
    var SearchArr = [NSDictionary]()
    @IBOutlet var textheight: NSLayoutConstraint!
    var postScheduleTime = false
    var CategoryWithTimeArray = [[String: String]]()
    @IBOutlet weak var titleNavigationLable: UILabel!
    @IBOutlet weak var scrollview: UIScrollView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        //        heightconstraint.constant = 110.0 * CGFloat(teachername.count)
        //
        //        viewheightconstraint.constant = heightconstraint.constant;
        //vinay here-
               searchtextfield.addTarget(self, action: #selector(Suggestedapps.textFieldDidChange(_:)),
               for: UIControl.Event.editingChanged)
        // Register to receive notification in your class
          NotificationCenter.default.addObserver(self, selector: #selector(self.SelectedAppid(notification:)), name: Notification.Name("SelectedAppid"), object: nil)
        //vinay here-
        if postScheduleTime==true {
            self.textheight.constant = 0
            GetFilteredApplication()
            print(CategoryWithTimeArray)
//            self.titleLable.text = "Selected Apps"
//            let decoded  = UserDefaults.standard.object(forKey: kuserSelectedApps)
//            if decoded != nil {
//                    self.arrayappid = NSKeyedUnarchiver.unarchiveObject(with: decoded as! Data) as! [String]
//                    print("self.arrayappid-",self.arrayappid)
//                }
        }else{
            GetAllApplication()
        }
        
        
        
        self.setLayout()
        
    }
    
    // handle notification
    @objc func SelectedAppid(notification: NSNotification) {
     if let appidStr = notification.userInfo?["appid"] as? String {
     // do something with your image
        if !arrayappid.contains(appidStr) {
            arrayappid.append(appidStr)
        }else{
            
            if let index = self.arrayappid.firstIndex(of: appidStr)
            {
                self.arrayappid.remove(at: index)
            }
        }
        print("arrayappid-",arrayappid)
        //vinay here
        let encodedData = NSKeyedArchiver.archivedData(withRootObject: self.arrayappid)
        let userDefaults = UserDefaults.standard
        userDefaults.set(encodedData, forKey: kuserSelectedApps)
     }
    }
    //vinay here-
    @objc func textFieldDidChange(_ textField: UITextField) {

     // filter tableViewData with textField.text
       print("self.suggestedapp",self.suggestedapp)

        let searchText  = textField.text
        filtered = self.SearchArr.filter({
        let string = $0["AppName"] as! String

        return string.hasPrefix(searchText ?? "")
        })
        if(filtered.count == 0 && !(searchText != "")){
            searchActive = false;
            self.suggestedapp = self.SearchArr
        } else {
            searchActive = true;
            self.suggestedapp = filtered
        }
        
        self.CategoryNameArray.removeAll()
        
        for Dict in self.suggestedapp {
        
            let Appid = Dict["AppId"] as! String
            self.appid.append(Appid)
            //vinay here-
            let CategoryName = Dict["CategoryName"] as! String
            if !self.CategoryNameArray.contains(CategoryName) {
                self.CategoryNameArray.append(CategoryName)
            }
           
        }
        
        print(self.suggestedapp)
        self.tableview.reloadData()
       

    }
    //vinay here-
    func setLayout() {
               addbtn.translatesAutoresizingMaskIntoConstraints = false
               addbtn.layoutIfNeeded()
               addbtn.layer.cornerRadius = addbtn.frame.height * 0.5
               addbtn.layer.masksToBounds = true
               
               let myColor = UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0)
               searchtextfield.layer.borderColor = myColor.cgColor
               searchtextfield.layer.borderWidth = 1.0
               searchtextfield.isHidden = true
               searchtextfield.translatesAutoresizingMaskIntoConstraints = false
               searchtextfield.layoutIfNeeded()
               searchtextfield.layer.cornerRadius = searchtextfield.frame.height * 0.5
               searchtextfield.layer.masksToBounds = true
               
               roundedview.clipsToBounds = true
               roundedview.layer.cornerRadius = 30
               roundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
               
               crossbtn.isHidden = true
               
               searchicon.isHidden = true
    }
    
    
    func GetAllApplication() {
        view.showProgress()
        netwoking.suggestedappGetApi(apiMethod: kSessions, parameters: "") { (response) in
            
            self.view.dismissProgress()
            switch response.result {
            case .success(_):
                print(response.result.value as Any)
                if let dic = response.result.value as? [String:Any] {
                    self.suggestedapp = dic["data"] as! [NSDictionary]
                    print(self.suggestedapp)
                    
                    for Dict in self.suggestedapp {
                    
                        let Appid = Dict["AppId"] as! String
                        self.appid.append(Appid)
                        //vinay here-
                        let CategoryName = Dict["CategoryName"] as! String
                        if !self.CategoryNameArray.contains(CategoryName) {
                            self.CategoryNameArray.append(CategoryName)
                        }
                       
                    }
                    self.SearchArr = self.suggestedapp
                   
                    print(self.AppID)
                    self.tableview.reloadData()
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    let cell = self.tableview.cellForRow(at: indexPath) as! TableViewCell
//                    cell.collectionviewoutlet.reloadData()
                    self.getCollectionViewContentHeight()
                }
                
            case .failure(let error):
                print(error)
                
                break
            }
        }
    }
    //vinay here-
    
        func GetFilteredApplication() {
            view.showProgress()
            netwoking.suggestedappGetApi(apiMethod: kSessions, parameters: "") { (response) in
                
                self.view.dismissProgress()
                switch response.result {
                case .success(_):
                    print(response.result.value as Any)
                    if let dic = response.result.value as? [String:Any] {
                        let tempArray = dic["data"] as! [NSDictionary]
                        
                        
                        for Dict in tempArray{
                            let AppidStr = "\(String(describing: Dict["CategoryId"]!))"
                            
                            for Dict2 in self.CategoryWithTimeArray {
                                let Appid2Str = Dict2["CategoryId"]!
                                if Appid2Str == AppidStr {
                                    self.suggestedapp.append(Dict)
                                }
                            }

                        }

                        print(self.suggestedapp)
                        
                        
                        for Dict in self.suggestedapp {
                        
                            let Appid = Dict["AppId"] as! String
                            self.appid.append(Appid)
                            //vinay here-
                            let CategoryName = Dict["CategoryName"] as! String
                            if !self.CategoryNameArray.contains(CategoryName) {
                                self.CategoryNameArray.append(CategoryName)
                            }
                           
                        }
                        self.SearchArr = self.suggestedapp
                       
                        print(self.AppID)
                        self.tableview.reloadData()
    //                    let indexPath = IndexPath(row: 0, section: 0)
    //                    let cell = self.tableview.cellForRow(at: indexPath) as! TableViewCell
    //                    cell.collectionviewoutlet.reloadData()
                        self.getCollectionViewContentHeight()
                    }
                    
                case .failure(let error):
                    print(error)
                    
                    break
                }
            }
        }
    
    func getCollectionViewContentHeight() {
        let contentSize : CGSize = self.tableview.contentSize
        let width = self.tableview.contentSize.width
        let height = self.tableview.contentSize.height
        print(height)
        for i in 0...CategoryNameArray.count - 1 {
            self.hideshow.append(true)
        }
        heightconstraint.constant = height
        let widths:CGFloat = 230.0;
        heightconstraint.constant = widths * CGFloat(CategoryNameArray.count)
        
        viewheightconstraint.constant = heightconstraint.constant + 230.0
        
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return CategoryNameArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
        
        cell.suggestedappArray = getCategoryArray(allCategoryArray: suggestedapp as NSArray, categoryName: CategoryNameArray[indexPath.row]) as! [NSDictionary]
        cell.postScheduleTime = postScheduleTime
        cell.collectionviewoutlet.reloadData()
        cell.outuyf.text = CategoryNameArray[indexPath.row]
        cell.viewallbtn.tag = indexPath.row
        cell.viewallbtn.addTarget(self, action: #selector(self.viewallbtn(_:)), for: .touchUpInside)
        
        if let title = cell.viewallbtn.titleLabel?.text, title != "" {
            
            let attributeString = NSMutableAttributedString(string: title)
            
            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))
            
            cell.viewallbtn.titleLabel?.attributedText = attributeString
        }
        cell.selectionStyle = .none
        
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 220.0;//Choose your custom row height
    }

    //vinay here-
    func getCategoryArray(allCategoryArray: NSArray,categoryName: String) -> NSArray {
        
        var CategoryArray = [NSDictionary]()
        
        for item in allCategoryArray as! [NSDictionary] {
            let CatName = item["CategoryName"] as! String
            if CatName==categoryName {
                CategoryArray.append(item)
            }
            
        }
        return CategoryArray as NSArray
    }
    
    //The target function
    @objc func viewallbtn(_ sender: UIButton){ //<- needs `@objc`
        print("\(sender)")
        if #available(iOS 13.0, *) {
            let VC = self.storyboard?.instantiateViewController(identifier: "Applibrary") as! Applibrary
            VC.suggestedappArray = getCategoryArray(allCategoryArray: suggestedapp as NSArray, categoryName: CategoryNameArray[sender.tag]) as! [NSDictionary]
            self.navigationController?.pushViewController(VC, animated: true)
        } else {
            // Fallback on earlier versions
            let VC = self.storyboard?.instantiateViewController(withIdentifier: "Applibrary") as! Applibrary
            VC.suggestedappArray = getCategoryArray(allCategoryArray: suggestedapp as NSArray, categoryName: CategoryNameArray[sender.tag]) as! [NSDictionary]
            self.navigationController?.pushViewController(VC, animated: true)
        }
        
       
    }
    @IBAction func searchbtn(_ sender: Any) {
        searchtextfield.isHidden = false
        crossbtn.isHidden = false
        addbtn.isHidden = true
        searchicon.isHidden = false
    }
    
    
    @IBAction func crossbtnaction(_ sender: Any) {
        searchtextfield.isHidden = true
        crossbtn.isHidden = true
        addbtn.isHidden = false
        searchicon.isHidden = true
        //vinay here-
        searchtextfield.text = ""
        self.textFieldDidChange(searchtextfield)
    }
    
    @IBAction func nextbtn(_ sender: Any) {
        
//        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Dashboard") as! Dashboard
//        self.navigationController?.pushViewController(myView, animated: true)
        //vinay here-
//        let appDelegate = UIApplication.shared.delegate as! AppDelegate
//let myView = self.storyboard?.instantiateViewController(withIdentifier: "Dashboard") as! Dashboard
//        appDelegate.window!.rootViewController = myView
        if arrayappid.count==0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Please Select Apps based on your Interest.", in: self)
        }else if postScheduleTime==true {
            //vinay here-
            self.PostScheduleTime()
        }else{
           //self.PostApplication()
            self.editCategoryApps()
        }
        
    }
    
    //vinay here-
        func PostApplication() {
            view.showProgress()
            let header: HTTPHeaders = [
                //            "Username": "sdsol",
                //            "Password": "sdsol99",
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
    //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
            //vinay here-
            let SelectedAppsArray = arrayappid
            let jsonData = try! JSONSerialization.data(withJSONObject: SelectedAppsArray, options: [])
           var selectedApplications = String(data: jsonData, encoding: .utf8)!
                   print(selectedApplications)
            selectedApplications = selectedApplications.replacingOccurrences(of: "\"", with: "")
            let userid = UserDefaults.standard.string(forKey: kUserID)!
            let parameters: [String: Any] = ["userid" : userid,"selectedApplications" : selectedApplications]
            
            
            netwoking.callPostApi(headers: header, apiMethod: "PostApplication", params: parameters) { (response) in
                print(kLogin)
                print(parameters)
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
                                
                            }
                            
                            if self.postScheduleTime == true {
                                 let myView = self.storyboard?.instantiateViewController(withIdentifier: "ScheduleTiming") as! ScheduleTiming
                                self.navigationController?.pushViewController(myView, animated: true)
                            }else{
                                
                                let myView = self.storyboard?.instantiateViewController(withIdentifier: "Dashboard") as! Dashboard
                                       self.navigationController?.pushViewController(myView, animated: true)
                            }
                            
                            
       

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
    
        func editCategoryApps() {
            view.showProgress()
            let header: HTTPHeaders = [
                //            "Username": "sdsol",
                //            "Password": "sdsol99",
                "Authorization" : "application/json",
                "Content-Type" : "application/json; charset=utf-8"
               // "Content-Type" : "text/plain"
            ]
    //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
            //vinay here-
           // let SelectedAppsArray = arrayappid
            
            var SelectedAppsArray = [[String: String]]()
                for Str in self.arrayappid {
                           var emptyDictionary = [String:String]()
                               emptyDictionary["AppId"] = Str
                               SelectedAppsArray.append(emptyDictionary)
                           
                       }
            
//            let jsonData = try! JSONSerialization.data(withJSONObject: SelectedAppsArray, options: [])
//           var selectedApplications = String(data: jsonData, encoding: .utf8)!
//                   print(selectedApplications)
//            selectedApplications = selectedApplications.replacingOccurrences(of: "\"", with: "")
            let userid = UserDefaults.standard.string(forKey: kUserID)!
            let parameters: [String: Any] = ["UserId" : userid,"AppId" : SelectedAppsArray,"CategoryId":"0"]
            
            
            netwoking.callPostNewApi(headers: header, apiMethod: "editCategoryApps", params: parameters) { (response) in
                print("editCategoryApps")
                print(parameters)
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
                                
                            }
                            
                        
                            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Dashboard") as! Dashboard
                            self.navigationController?.pushViewController(myView, animated: true)
                      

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
    
    //vinay here-
            func PostScheduleTime() {
                self.view.showProgress()
                let header: HTTPHeaders = [
                    //            "Username": "sdsol",
                    //            "Password": "sdsol99",
                    "Authorization" : "application/json",
                    "Content-Type" : "application/json; charset=utf-8"
                ]
        //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
                //vinay here-
                //let SelectedAppsArray = [["AppId": 1],["AppId": 1],["AppId": 1]]
                var SelectedAppsArray = [[String: String]]()
                for Str in self.arrayappid {
                    var emptyDictionary = [String:String]()
                        emptyDictionary["AppId"] = Str
                        SelectedAppsArray.append(emptyDictionary)
                    
                }
                
                
                //let CategoryWithTimeArray = [["CategoryId": 1,"Time": "30 min"],["CategoryId": 1,"Time": "30 min"],["CategoryId": 1,"Time": "30 min"]]
                
                //---------
                var CategoryWithTimeArray = [[String: String]]()
                //for Category Time-
                        let decodedCategoryWithTime  = UserDefaults.standard.object(forKey: kCategoryWithTime)
                        
                            if decodedCategoryWithTime != nil {
                                let TimeArray  = (NSKeyedUnarchiver.unarchiveObject(with: decodedCategoryWithTime as! Data) as? [[String: String]])!
                               
                                for Dict in TimeArray {
                                    var TimeDict = Dict
                                    var time = 0
                                    time = Int(TimeDict["Time"]!)!
                                    
                                    if time < 60  {
                                        TimeDict["Time"] =  "00:\(time)"
                                    }else{
                                        let hour = time/60
                                        TimeDict["Time"] =  "\(hour):\(time-60*hour)"
                                    }
                                    
                                    CategoryWithTimeArray.append(TimeDict)
                                }
                
                            }
                
                //---------
                
    //            let jsonData = try! JSONSerialization.data(withJSONObject: SelectedAppsArray, options: [])
    //           var selectedApplications = String(data: jsonData, encoding: .utf8)!
    //                   print(selectedApplications)
    //            selectedApplications = selectedApplications.replacingOccurrences(of: "\"", with: "")
                let userid = UserDefaults.standard.string(forKey: kUserID)!
                
                //for date-
                let formatter = DateFormatter()
                // initially set the format based on your datepicker date / server String
                formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

                let myString = formatter.string(from: Date()) // string purpose I add here
                // convert your string to date
                let yourDate = formatter.date(from: myString)
                //then again set the date format whhich type of output you need
                formatter.dateFormat = "dd-MMM-yyyy HH:mm a"
                // again convert your date to string
                let myStringafd = formatter.string(from: yourDate!)

                print(myStringafd)
                
                //For Session
                let decodedSession  = UserDefaults.standard.object(forKey: kUserSession)
                
                   var session = ""
                   var DTime = ""
                   var ScheduleId = ""
                    if decodedSession != nil {
                        let userSessionDict = NSKeyedUnarchiver.unarchiveObject(with: decodedSession as! Data) as! [String:String]
                        session = userSessionDict["Session"]!
                        DTime = userSessionDict["DTime"]!
                        ScheduleId = userSessionDict["ScheduleId"]!
        
                    }
                let parameters: [String: Any] = ["ScheduleId" : ScheduleId,"UserId" : userid,"DTime" : DTime,"ScheduleDate" : myStringafd,"Session" : session ,"CategoryWithTime" : CategoryWithTimeArray,"SelectedApps" : SelectedAppsArray]
                print(parameters)
                
                netwoking.callPostNewApi(headers: header, apiMethod: "PostScheduleTime", params: parameters) { (response) in
                    print(kLogin)
                    print(parameters)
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
                                    
                                   
                                }
          //vinay here-
          let myView = self.storyboard?.instantiateViewController(withIdentifier: "ScheduleTiming") as! ScheduleTiming
         self.navigationController?.pushViewController(myView, animated: true)

                                
    //                 let myView = self.storyboard?.instantiateViewController(withIdentifier: "AlarmSet") as! AlarmSet
    //                 self.navigationController?.pushViewController(myView, animated: true)
    //                 self.commonFunctions.ShowAlertWithoutTittle(message: message, in: self)
     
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
    
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}

//MARK: - UIScrollViewDelegate -
extension Suggestedapps : UIScrollViewDelegate{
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


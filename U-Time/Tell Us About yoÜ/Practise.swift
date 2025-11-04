//
//  Practise.swift
//  U-Time
//
//  Created by Silstone on 15/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import AuthenticationServices
import AudioToolbox
import iProgressHUD

class Practise: UIViewController,UITableViewDelegate,UITableViewDataSource,UITextFieldDelegate {

    @IBOutlet weak var tableHeight: NSLayoutConstraint!
    @IBOutlet weak var viewHeight: NSLayoutConstraint!
    @IBOutlet weak var fashionview: UIView!
    @IBOutlet weak var cookview: UIView!
    @IBOutlet weak var meditationview: UIView!
    @IBOutlet weak var fashionlbl: UILabel!
    @IBOutlet weak var cooklbl: UILabel!
    @IBOutlet weak var meditationlbl: UILabel!
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var scrollvieww: UIScrollView!
    @IBOutlet weak var roundedview: UIView!
   
    @IBOutlet var dailyHourField: UITextField!
    @IBOutlet var weeklyDaysField: UITextField!
    var category = [NSDictionary]()
    var CategoryWithDays = [String:String]()
    var commuteStartTime:String = ""
    var selectedcategory = [[String: String]]()
    var select = Int()
    //vinay here-
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    @IBOutlet weak var navigationTitleVIew: UIView!
     var SetGoalDuringWeekArray = [NSDictionary]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

       fashionview.layer.cornerRadius = 15; // this value vary as per your desire
       fashionview.clipsToBounds = true;
        
       cookview.layer.cornerRadius = 15; // this value vary as per your desire
       cookview.clipsToBounds = true;
        
       meditationview.layer.cornerRadius = 15; // this value vary as per your desire
       meditationview.clipsToBounds = true;
        
       scrollvieww.layer.cornerRadius = 30; // this value vary as per your desire
       scrollvieww.clipsToBounds = true;
       
       //category = UserDefaults.standard.value(forKey: kcategory) as! [NSDictionary]
//       print(cat.allKeys)
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        
        
    }

    override func viewDidAppear(_ animated: Bool) {
//        self.setlayout()
       
    }
    override func viewWillAppear(_ animated: Bool) {
         //vinay here-
        self.GetSelectedActivities()
    }
    
    func setlayout()  {
        let height = self.tableview.contentSize.height
        tableHeight.constant = height + 170
        viewHeight.constant = 670 + height
        GetUserProfile()
    }
    //MARK: API METHODS-
    //vinay here-
        func GetUserProfile() {
          
            view.showProgress()
            let header: HTTPHeaders = [
                
               "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
            netwoking.callGetApi(apiMethod: kSessions, parameters: "", headers: header) { (response) in
                self.view.dismissProgress()
                switch response.result {
                        
                            case .success(_):
                        print(response.result.value as Any )
                
                        if let dic =  response.result.value as? [String : Any]{
                            

                            if let responsedic = dic["data"] as? [String : Any]{
                                if responsedic["SetGoalDuringWeek"] is NSNull{
                                   
                                } else if  responsedic["SetGoalDuringWeek"] != nil{
                                    
                                    //vinay here-
                                    if let SetGoaldic = responsedic["SetGoalDuringWeek"] as? [String : Any]{
                                        self.dailyHourField.text = "\(String(describing: SetGoaldic["Daily"]!))"
                                        self.SetGoalDuringWeekArray = SetGoaldic["CategoryWithDaysList"] as! [NSDictionary]
                                        self.tableview.reloadData()
                                    }
                                    
                                    
                                }
                            }
                       
                        
                       
                    }  else {
                            
                                    
                            }
                    
                    
                    case .failure(let error):
                    print(error)
                                
                    break
                }
            }
        }
    
    
    func GetSelectedActivities() {
                view.showProgress()
                netwoking.GetSelectedActivities(apiMethod: "", parameters: "") { (response) in
    
                    self.view.dismissProgress()
                    switch response.result {
                    case .success(_):
                        print(response.result.value as Any)
                        if let dic = response.result.value as? [String:Any] {
                            self.category = dic["data"] as! [NSDictionary]
                            print(self.category)
                            self.tableview.reloadData()
                            self.setlayout()
                        }
    
                    case .failure(let error):
                        print(error)
    
                        break
                    }
                }
            }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return category.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cells", for: indexPath) as! TableViewCell
        
        let dataDict = self.category[indexPath.row]
       // cell.practisecatlbl.text = String(indexPath.row)
        commuteStartTime = cell.practisecatlbl.text!
        cell.practisecatview.layer.cornerRadius = 15;
        cell.practisecatview.clipsToBounds = true
        select = indexPath.row
        let txt = dataDict["CategoryName"] as? String
        cell.practisecatlbl.text = "    \(txt ?? "")"
        CategoryWithDays.updateValue("\(indexPath.row)", forKey: txt ?? "")
        
        //vinay here-
        for Dict in SetGoalDuringWeekArray {
            let categoryname = Dict["CategoryName"] as! String
            
            if categoryname == txt {
                cell.practisecattxtfield.text = "\(String(describing: Dict["NoOfDays"]!))"
            }
            
        }
        
        cell.selectionStyle = .none
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat{
        return 65.0;//Choose your custom row height
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print(indexPath.row)
    }
    
    private func tableView(tableView: UITableView, willDisplayCell cell: UITableViewCell, forRowAtIndexPath indexPath: NSIndexPath) {
        if indexPath.row == (tableView.indexPathsForVisibleRows!.last! as NSIndexPath).row {
            // End of loading
//            let contentSize : CGSize = self.tableview.contentSize
//            let width = self.tableview.contentSize.width
            let height = self.tableview.contentSize.height
            tableHeight.constant = height
            viewHeight.constant = viewHeight.constant + height
        }
    }
   
    @IBAction func nextbtn(_ sender: Any) {
        print(CategoryWithDays)
        
//        if weeklyDaysField.text!.count == 0 {
//            self.commonFunctions.ShowAlertWithoutTittle(message: "Please Enter Weekly Days", in: self)
//        } else
        if dailyHourField.text!.count == 0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Please Enter Daily Hours", in: self)
        } else {

            self.categoryWithdays()
        }
        
     // self.categoryWithdays()
//        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Suggestedapps") as! Suggestedapps
//        self.navigationController?.pushViewController(myView, animated: true)
//
    }
    
    func categoryWithdays() {
               //vinay here-
              var isCategoryHours = true
              var indexVal = 0
                for i in self.category{
                    print(i)
                    let index = IndexPath.init(row: indexVal , section: 0)
        
                    let cell = tableview.cellForRow(at: index) as! TableViewCell
        
                    let dataDict = self.category[indexVal]
        
        
                    let CategoryWithDaysss = cell.practisecattxtfield.text!
                    if cell.practisecattxtfield.text!.count == 0 {
                        isCategoryHours = false
                        break
                    }
        
                    CategoryWithDays.updateValue("\(dataDict["CategoryId"]!)", forKey: "CategoryId")
                    CategoryWithDays.updateValue(CategoryWithDaysss, forKey: "NoOfDays")
                    print(CategoryWithDays)
        
                    
                    for dataDict1 in self.category {
                        let txt = dataDict1["CategoryName"] as? String ?? ""
                         CategoryWithDays.removeValue(forKey: txt)
                    }
        
        
                    selectedcategory.append((CategoryWithDays as NSDictionary) as! [String : String])
                    indexVal = indexVal + 1
               }
        
        print(selectedcategory)
        
        if isCategoryHours == false {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Please Enter no. of Days for Selected Category", in: self)
        }else{
            self.SetGoalsDuringWeek()
        }
        
        
    }
    //vinay here-
        func SetGoalsDuringWeek() {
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
//            let jsonData = try! JSONSerialization.data(withJSONObject: selectedcategory, options: [])
//           var CategoryWithDays = String(data: jsonData, encoding: .utf8)!
//                   print(CategoryWithDays)
//            CategoryWithDays = CategoryWithDays.replacingOccurrences(of: "\"", with: "")
            let userid = UserDefaults.standard.string(forKey: kUserID)!
            let parameters: [String: Any] = ["userid" : userid, "weekly":weeklyDaysField.text!, "daily" : dailyHourField.text!,"CategoryWithDays" : selectedcategory]
            
            
            netwoking.callPostNewApi(headers: header, apiMethod: "setGoalsDuringWeek", params: parameters) { (response) in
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
                            
                            
                            
           let myView = self.storyboard?.instantiateViewController(withIdentifier: "Suggestedapps") as! Suggestedapps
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
    
    
    @IBAction func addCategoryBtn(_ sender: UIButton) {
        var isDashboardVC = false
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: Dashboard.self) {
                isDashboardVC = true
                break
            }
        }
        if isDashboardVC {
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "ChangePassword") as! ChangePassword
            self.navigationController?.pushViewController(myView, animated: true)
        }else{
          self.navigationController?.popToRootViewController(animated: false)
        }
        
    }
    
    @IBAction func backbtn(_ sender: Any) {
         self.navigationController?.popViewController(animated: true)
        
    }
    
}

//MARK: - UIScrollViewDelegate -
extension Practise : UIScrollViewDelegate{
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

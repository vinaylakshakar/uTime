//
//  EnterAppHoursVC.swift
//  
//
//  Created by Silstone on 18/06/20.
//

import UIKit
import Alamofire
import SDWebImage
import iProgressHUD

class EnterAppHoursVC: UIViewController,UIPickerViewDelegate,UIPickerViewDataSource {

    @IBOutlet weak var hoursView: UIView!
    @IBOutlet weak var roundView: UIView!
    @IBOutlet weak var hoursSubView: UIView!
    @IBOutlet weak var AppHourLable: UILabel!
    var spendTime = 30
    @IBOutlet weak var ViewForDatePicker: UIView!
    @IBOutlet weak var pickerView: UIPickerView!
    var myPickerData = [String]()
    @IBOutlet weak var selectDateBtn: UIButton!
    
    @IBOutlet weak var appHourDateLable: UILabel!
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var ScheduleDict = [String: Any]()
    @IBOutlet weak var appNameLable: UILabel!
    @IBOutlet weak var appImageView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        myPickerData = ["April 8, 2020","April 7, 2020","April 6, 2020","Today, April 5, 2020","Today, April 4, 2020","Today, April 3, 2020"]
        print("ScheduleDict-",ScheduleDict)
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        AppHourLable.text = "00:\(spendTime)"
        roundView.clipsToBounds = true
        roundView.layer.cornerRadius = 30
        roundView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        hoursView.clipsToBounds = true
        hoursView.layer.cornerRadius = 30
        hoursView.layer.maskedCorners = [.layerMaxXMaxYCorner,.layerMinXMaxYCorner]
        
        hoursSubView.clipsToBounds = true
        hoursSubView.layer.cornerRadius = 30
        hoursSubView.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMinXMaxYCorner]
        // Do any additional setup after loading the view.
        setLayout()
        GetEmptyHoursDateForApp()
    }
    
    func setLayout() {
        appNameLable.text = ScheduleDict["AppName"] as? String
        appImageView.image = UIImage(named: appNameLable.text!)
        appImageView.layer.cornerRadius = 20
        appImageView.layer.masksToBounds = true
    }
    
    
    @IBAction func cancelBtnAction(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
    // MARK: UIPickerView Delegation

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView( _ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return myPickerData.count
    }

    func pickerView( _ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
     return convertDateStr(myPickerData[row])
    }

    func pickerView( _ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        appHourDateLable.text = convertDateStr(myPickerData[row])
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    
    func convertDateStr(_ date: String) -> String
    {
        let dateFormatter = DateFormatter()
        //dateFormatter.dateFormat = "dd-MMM-yyyy HH:mm a"
        dateFormatter.dateFormat = "dd MMM, yyyy"
        let date = dateFormatter.date(from: date)
        dateFormatter.dateFormat = "MMM dd, yyyy"
        return  dateFormatter.string(from: date!)

    }
    @IBAction func IncreaseAppTimeAction(_ sender: UIButton) {
        
        if spendTime < 59  {
            spendTime += 1
            AppHourLable.text = "00:\(spendTime)"
        }else{
            spendTime += 1
            let hour = spendTime/60
            AppHourLable.text = "\(hour):\(spendTime-60*hour)"
        }
//        else if spendTime < 119{
//            spendTime += 1
//            //spendTime = spendTime - 60
//            AppHourLable.text = "01:\(spendTime-60)"
//        }else if spendTime < 179{
//            spendTime += 1
//            //spendTime = spendTime - 60
//            AppHourLable.text = "02:\(spendTime-120)"
//        }
        
       // AppHourLable.text = "00:\(spendTime)"
    }
    @IBAction func decreaseAppTimeAction(_ sender: UIButton) {
        
        if spendTime > 0 {
            
            if spendTime > 59{
                spendTime -= 1
                let hour = spendTime/60
                AppHourLable.text = "\(hour):\(spendTime-60*hour)"
            }else{
                spendTime -= 1
                AppHourLable.text = "00:\(spendTime)"
            }

        }

        
    }
    
    @IBAction func cancelPickerBtn(_ sender: UIButton) {
        ViewForDatePicker.isHidden = true
    }
    
    @IBAction func DonePickerBtn(_ sender: UIButton) {
        ViewForDatePicker.isHidden = true
    }
    @IBAction func selectDateAction(_ sender: UIButton) {
        if myPickerData.count == 0 {
            commonFunctions.ShowAlertWithoutTittle(message: "All hours is Entered till today", in: self)
        }else{
           ViewForDatePicker.isHidden = false
        }
        
    }
    
    @IBAction func doneBtnAction(_ sender: UIButton) {
        
        if myPickerData.count == 0 {
            self.dismiss(animated: true, completion: nil)
            
        }else if appHourDateLable.text == "Select Date" {
            
            commonFunctions.ShowAlertWithoutTittle(message: "Please Select Date for Hours.", in: self)
        }else if spendTime<10 {
            commonFunctions.ShowAlertWithoutTittle(message: "Please Enter Atleast 10 Minute.", in: self)
        }else{
            EnterAppHourForDate()
        }
    }
    
    //MARK: API METHODS-
    func GetEmptyHoursDateForApp() {
            view.showProgress()
            let header: HTTPHeaders = [
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
            let userid = UserDefaults.standard.string(forKey: kUserID)
        let param = "userId=\(userid!)&categoryId=\(String(describing: ScheduleDict["CategoryId"]!))&appId=\(String(describing: ScheduleDict["AppId"]!))"
            
        print(param)
        
            netwoking.GetEmptyHoursDateForApp(apiMethod: kSessions, parameters: param, headers: header) { (response) in
                
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    print(response.result.value as Any)
                    
                    if let dic =  response.result.value as? [String : Any]{
                        
                        print(dic)
                        
                        let Status = (dic["status"]) as! String
                        if (Status == "1") {
                             
                            let dataDict = dic["data"] as! [String:Any]
                            self.myPickerData = dataDict["EmptyDateArray"] as! [String]
                            self.pickerView.reloadAllComponents()
                        }else{
                                                        
                        }
                                                    
    //                    self.getCollectionViewContentHeight()
                    }  else {
                        
                        
                    }
                    
                    
                case .failure(let error):
                    print(error)
                    
                    break
                }
            }
        }
    
        func EnterAppHourForDate() {
                    view.showProgress()
                    let header: HTTPHeaders = [
                        //            "Username": "sdsol",
                        //            "Password": "sdsol99",
                        "Authorization" : "application/json",
                        "Content-Type" : "application/json; charset=utf-8"
                       // "Content-Type" : "text/plain"
                    ]
            //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
            
                    let userid = UserDefaults.standard.string(forKey: kUserID)!
            let parameters: [String: Any] = ["AppId" : ScheduleDict["AppId"]!, "UserId":userid, "Date" : appHourDateLable.text ?? "","SpendTime" : AppHourLable.text ?? "","CategoryId" : ScheduleDict["CategoryId"]!,]
                    
            print(parameters)
            
                    netwoking.callPostNewApi(headers: header, apiMethod: "EnterAppsHourForDate", params: parameters) { (response) in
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
                                    
                                    let actionsheet = UIAlertController(title: nil, message: message, preferredStyle: UIAlertController.Style.alert)
                                           
                                           actionsheet.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: { (action) -> Void in
                                            self.dismiss(animated: true, completion: nil)
                                               
                                           }))
                                           
                                           
                                            self.present(actionsheet, animated: true, completion: nil)
                                    
      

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

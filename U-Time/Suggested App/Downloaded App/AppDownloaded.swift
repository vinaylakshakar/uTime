//
//  AppDownloaded.swift
//  U-Time
//
//  Created by Silstone on 22/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import SDWebImage
import iProgressHUD

class AppDownloaded: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var CategoryAppsArray = [NSDictionary]()
    var UserAppsArray = [NSDictionary]()
    var categoryIdStr = ""
    var categoryNameStr = ""
    @IBOutlet var CategoryAppCollection: UICollectionView!
    @IBOutlet var categoryNamelbl: UILabel!
    @IBOutlet weak var roundView: UIView!
//    var teacher = ["app1","Keto","Vogue","app1","Keto","Vogue"]
//       var teachername = ["Carb Manager","Carb Manager","Keto","Carb Manager","Senza","Keto"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
       iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        // Do any additional setup after loading the view.
        roundView.clipsToBounds = true
        roundView.layer.cornerRadius = 30
        roundView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        self.categoryNamelbl.text = categoryNameStr
        self.GetCategoryApps()
    }

    //MARK: API METHODS
    
    func GetCategoryApps() {
        view.showProgress()
        let header: HTTPHeaders = [
            "Authorization" : "application/json",
            "Content-Type" : "application/x-www-form-urlencoded"
        ]
        
       // let param = "categoryId=\(categoryIdStr)"
        let userid = UserDefaults.standard.string(forKey: kUserID)
        let param = "userId=\(userid!)&categoryId=\(categoryIdStr)"
        
        netwoking.GetCategoryAppsUser(apiMethod: kSessions, parameters: param, headers: header) { (response) in
            
            self.view.dismissProgress()
            switch response.result {
                
            case .success(_):
                print(response.result.value as Any)
                
                if let dic =  response.result.value as? [String : Any]{
                    
                    print(dic)
                    let userDataDict = dic["data"] as! [String : Any]
                    self.UserAppsArray = userDataDict["UserApps"] as! [NSDictionary]
                    self.CategoryAppsArray = userDataDict["CategoryApps"] as! [NSDictionary]

                    self.CategoryAppCollection.reloadData()
//                    self.getCollectionViewContentHeight()
                }  else {
                    
                    
                }
                
                
            case .failure(let error):
                print(error)
                
                break
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return CategoryAppsArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
//        cell.editbtn.translatesAutoresizingMaskIntoConstraints = false
//        cell.editbtn.layoutIfNeeded()
//        cell.editbtn.layer.cornerRadius = cell.editbtn.frame.height * 0.5
//        cell.editbtn.layer.masksToBounds = true
        //cell.downloadappimg.image = UIImage(named: "app1")
        cell.downloadedappname.text = CategoryAppsArray[indexPath.row]["AppName"] as? String
        cell.downloadappimg.image = UIImage(named: cell.downloadedappname.text!)
        cell.downloadappimg.layer.cornerRadius = 20
        cell.downloadappimg.layer.masksToBounds = true
        
        if UserAppsArray.contains(CategoryAppsArray[indexPath.row]){
            //Opens the application
            cell.suggestedappaddbtn.isSelected = true
            cell.suggestedappaddbtn.backgroundColor = UIColor.init(named: "scheduletimeColor")
        } else {
            cell.suggestedappaddbtn.isSelected = false
            cell.suggestedappaddbtn.backgroundColor = .white

        }
        
        cell.suggestedappaddbtn.tag = indexPath.row
        cell.suggestedappaddbtn.addTarget(self, action: #selector(self.setSelected(_:)), for: .touchUpInside)
        
        cell.suggestedappaddbtn.translatesAutoresizingMaskIntoConstraints = false
        cell.suggestedappaddbtn.layoutIfNeeded()
        //            cell.selectedbtn.layer.cornerRadius = cell.selectedbtn.frame.height * 0.25
        cell.suggestedappaddbtn.layer.cornerRadius = cell.suggestedappaddbtn.frame.height/2
        cell.suggestedappaddbtn.layer.masksToBounds = true
        
        return(cell)
    }
    
    @objc func setSelected(_ sender: UIButton){
        
        if !sender.isSelected {
            UserAppsArray.append(CategoryAppsArray[sender.tag])
        }else{
            if UserAppsArray.contains(CategoryAppsArray[sender.tag]){
                let index = UserAppsArray.firstIndex(of: CategoryAppsArray[sender.tag])
                UserAppsArray.remove(at: index!)
            }
        }
        
        CategoryAppCollection.reloadData()
    }
        
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let width:CGFloat = UIScreen.main.bounds.width / 3.5
        print(width)
        return CGSize(width: width, height: 138.0)
    }

    @IBAction func appdownloaded(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editCategoryAppAction(_ sender: UIButton) {
        if UserAppsArray.count==0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Please Select Apps based on your Interest.", in: self)
        }else{
            self.editCategoryApps()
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
                    for Dict in self.UserAppsArray {
                               var emptyDictionary = [String:String]()
                        let Str = "\(String(describing: Dict["Id"]!))"
                        emptyDictionary["AppId"] = Str
                                   SelectedAppsArray.append(emptyDictionary)

                           }
                
    //            let jsonData = try! JSONSerialization.data(withJSONObject: SelectedAppsArray, options: [])
    //           var selectedApplications = String(data: jsonData, encoding: .utf8)!
    //                   print(selectedApplications)
    //            selectedApplications = selectedApplications.replacingOccurrences(of: "\"", with: "")
                let userid = UserDefaults.standard.string(forKey: kUserID)!
        let parameters: [String: Any] = ["UserId" : userid,"AppId" : SelectedAppsArray,"CategoryId":self.categoryIdStr]
                
                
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
                                
                            
                            
                                self.navigationController?.popViewController(animated: true)
                          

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

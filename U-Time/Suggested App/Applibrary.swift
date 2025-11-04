//
//  SuggestedApp.swift
//  U-Time
//
//  Created by Silstone on 05/12/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import SDWebImage
import iProgressHUD

class Applibrary: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    
     var teacher = ["app1","Keto","Vogue","app1","Keto"]
    // var teachername = ["Carb Manager","Carb Manager","Keto","Carb Manager","Senza"]
    var suggestedappArray = [NSDictionary]()
    var categoryIdStr = ""
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    @IBOutlet var CategoryAppCollection: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
         iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        // Do any additional setup after loading the view.
        if suggestedappArray.count==0{
           GetAllApplication()
        }
        //self.GetCategoryApps()
    }
    
        //MARK: API METHODS
        
        func GetAllApplication() {
            view.showProgress()
//            let header: HTTPHeaders = [
//                "Authorization" : "application/json",
//                "Content-Type" : "application/x-www-form-urlencoded"
//            ]
//            let userid = UserDefaults.standard.string(forKey: kUserID)
//            let param = "userId=\(userid!)&categoryId=\(categoryIdStr)"
            
            netwoking.suggestedappGetApi(apiMethod: kSessions, parameters: "") { (response) in
                
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    print(response.result.value as Any)
                    
                    if let dic =  response.result.value as? [String : Any]{
                        
                        print(dic)
                        self.suggestedappArray = dic["data"] as! [NSDictionary]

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
 
        func GetCategoryApps() {
            view.showProgress()
            let header: HTTPHeaders = [
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
            
           // let param = "categoryId=\(categoryIdStr)"
            let userid = UserDefaults.standard.string(forKey: kUserID)
            let param = "categoryId=\(categoryIdStr)"
            
            netwoking.GetCategoryApps(apiMethod: kSessions, parameters: param, headers: header) { (response) in
                
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    print(response.result.value as Any)
                    
                     if let dic =  response.result.value as? [String : Any]{
                                           
                                           print(dic)
                                           self.suggestedappArray = dic["data"] as! [NSDictionary]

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
        return suggestedappArray.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
        cell.suggestedappimagebackview.translatesAutoresizingMaskIntoConstraints = false
        cell.suggestedappimagebackview.layoutIfNeeded()
        cell.suggestedappimagebackview.layer.cornerRadius = cell.suggestedappimagebackview.frame.height * 0.2
        cell.suggestedappimagebackview.layer.masksToBounds = true
        
       // cell.suggestedimages.image = UIImage(named: "app1")
        cell.suggestedappnamelbl.text = suggestedappArray[indexPath.row]["AppName"] as? String
        
        print(cell.suggestedappnamelbl.text!)
        if commonFunctions.isMyAppInstalled(appName: cell.suggestedappnamelbl.text! as NSString) {
            //Opens the application
            cell.suggestedappaddbtn.isSelected = true
            cell.suggestedappaddbtn.backgroundColor = UIColor.init(named: "scheduletimeColor")
        } else {
            cell.suggestedappaddbtn.isSelected = false
            cell.suggestedappaddbtn.backgroundColor = .white
            
        }
        
        cell.suggestedappaddbtn.translatesAutoresizingMaskIntoConstraints = false
                    cell.suggestedappaddbtn.layoutIfNeeded()
        //            cell.selectedbtn.layer.cornerRadius = cell.selectedbtn.frame.height * 0.25
                    cell.suggestedappaddbtn.layer.cornerRadius = cell.suggestedappaddbtn.frame.height/2
                    cell.suggestedappaddbtn.layer.masksToBounds = true
        
        cell.suggestedimages.image = UIImage(named: cell.suggestedappnamelbl.text!)
        cell.suggestedimages.layer.cornerRadius = 20
        cell.suggestedimages.layer.masksToBounds = true
        
        return(cell)
    }
        
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let width:CGFloat = UIScreen.main.bounds.width / 3.5
        print(width)
        return CGSize(width: width, height: 138.0)
    }
    
    func isMyAppInstalled() -> Bool {
        if let url = URL(string: "Calm:") {
            return UIApplication.shared.canOpenURL(url)
        }
        return false
    }
    
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func profileBtnAction(_ sender: UIButton) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
}

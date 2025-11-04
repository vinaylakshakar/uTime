//
//  SliderViewController.swift
//  U-Time
//
//  Created by Silstone on 29/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import AuthenticationServices
import AudioToolbox
import iProgressHUD

class SliderViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var scrollview: UIScrollView!
    
    @IBOutlet weak var viewheight: NSLayoutConstraint!
    @IBOutlet weak var tableview: UITableView!
    var commonfunctions = CommonFunctions()
    @IBOutlet weak var profileImage: UIImageView!
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var DeviceID = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
    iProgressHUD.sharedInstance().attachProgress(toView: self.view)
     tableview.allowsSelection = true
    
     if #available(iOS 11.0, *) {
            scrollview.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        
        let imgurl = UserDefaults.standard.string(forKey: kimgUrl)
        print(imgurl as Any)
        if imgurl != nil{
            
            let imgUrl = URL(string: imgurl! )
            self.profileImage.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: "profileimg"))
        }else{
            let imgUrl = URL(string:"" )
            self.profileImage.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: "profileimg"))
        }
        
        self.profileImage.layer.cornerRadius = 20
        self.profileImage.clipsToBounds = true
    }
    
    var teacher = ["Dashboard-icon","Profile-icon","App-library-icon","Schedule-icon","Statistics-icon","comment-rating-icon",""]

    var viewlbl = ["Dashboard"," Profile","App Library","Schedule","Statistics","Comment / Rating","Log Out"]
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return teacher.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell

        cell.sliderimage.image = UIImage(named: teacher[indexPath.row])
        cell.sliderlabel.text = viewlbl[indexPath.row]
        if indexPath.row == teacher.count - 1{
            cell.sliderlabel.textColor = commonfunctions.hexStringToUIColor(hex: "#92DCE5")
            cell.sliderlabel.font = UIFont(name: "Roboto-Medium",
            size: 16.0)
            if let title = cell.sliderlabel.text, title != "" {

                let attributeString = NSMutableAttributedString(string: title)

                attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

                cell.sliderlabel.attributedText = attributeString
            }
        }else{
            cell.sliderlabel.textColor = commonfunctions.hexStringToUIColor(hex: "#FFFFFF")
            
        }

        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 65.0;//Choose your custom row height
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0{
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Dashboard") as! Dashboard
            self.navigationController?.pushViewController(myView, animated: true)
        }
        if indexPath.row == 1{
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
            self.navigationController?.pushViewController(myView, animated: true)
        }
        if indexPath.row == 2{
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Applibrary") as! Applibrary
            self.navigationController?.pushViewController(myView, animated: true)
        }
        if indexPath.row == 3{
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Schedule") as! Schedule
            self.navigationController?.pushViewController(myView, animated: true)
        }
        if indexPath.row == 4{
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "ChartScreen") as! ChartScreen
            self.navigationController?.pushViewController(myView, animated: true)
        }
        if indexPath.row == 5{
//            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Schedule") as! Schedule
//            self.navigationController?.pushViewController(myView, animated: true)
            
            guard let url = URL(string: AppUseUrls.rateAndReview.rawValue) else { return }
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        }
        if indexPath.row == 6{
            commonfunctions.showAlertWithMutipleActions(message: "Are you sure to Log Out ?", title: kAppName, controller: self, firstBtnTitle: "Yes", secondBtnTitle: "No") { (optionIndex) in
                if (optionIndex == 1) {
//                  self.logoutUser()
                    self.logOut()
                }
            }
        }
    }
    func logoutUser()  {
        UserDefaults.standard.removePersistentDomain(forName: Bundle.main.bundleIdentifier!)
        UserDefaults.standard.synchronize()
        UserDefaults.standard.set(DeviceID, forKey: kDeviceId)
        UserDefaults.standard.synchronize()
        let mainStoryBoard = UIStoryboard(name: "Main", bundle: nil)
        let ViewController = mainStoryBoard.instantiateViewController(withIdentifier: "signinNav")
        UIApplication.shared.windows.first?.rootViewController = ViewController
        UIApplication.shared.windows.first?.makeKeyAndVisible()
    }
    
        func logOut() {
            view.showProgress()
            let header: HTTPHeaders = [
                //            "Username": "sdsol",
                //            "Password": "sdsol99",
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
    //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
            //vinay here-
            if UserDefaults.standard.value(forKey: kDeviceId) != nil{
                DeviceID =  (UserDefaults.standard.value(forKey: kDeviceId) as! String)
            }else{
                DeviceID = "noDeviceIdRegisteredForNotification"
            }
            let userid = UserDefaults.standard.string(forKey: kUserID)
            
            let parameters = "userId=\(String(describing: userid!))&DeviceId=\(DeviceID)"
            print(parameters)
            
            netwoking.callPostWithStr(apiFor: "UserLogout", parameters: parameters) { (response) in
                print(parameters)
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    
                    
                    
                    print(response.result.value as Any)
                    
                    if let dic =  response.result.value as? [String : Any]{
                        
                        let Status = (dic["status"]) as! String
                                               if (Status == "1") {
                                                    
                                                   self.logoutUser()
                                               }else{
                                                   let Message = (dic["message"]) as! String
                                                   self.commonFunctions.ShowAlertWithoutTittle(message: Message, in: self)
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

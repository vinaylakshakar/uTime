//
//  Profile.swift
//  U-Time
//
//  Created by Silstone on 22/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import SDWebImage
import CoreLocation
import iProgressHUD
class Profile: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var menubarbtn: UIButton!
    @IBOutlet weak var beginnerview: UIView!
    @IBOutlet weak var profileimg: UIImageView!
    @IBOutlet weak var daysview: UIView!
    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var editbtnheader: UIButton!
    @IBOutlet weak var profilename: UILabel!
    //vinay here-
    var CategoriesArray = [NSDictionary]()
    @IBOutlet var categoryCollection: UICollectionView!
    @IBOutlet var NoOfDaysUsingAppLbl: UILabel!
    @IBOutlet var LevelLbl: UILabel!
    @IBOutlet weak var navigationTitleVIew: UIView!
    @IBOutlet weak var locationlbl: UILabel!
    
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    override func viewDidLoad() {
        super.viewDidLoad()
        
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        
        self.setLayout()
        //GetUserProfile()
        
    }
    //vinay here-
    override func viewWillAppear(_ animated: Bool) {
      GetUserProfile()
    }
    //vinay here-
    func setLayout() {
        beginnerview.translatesAutoresizingMaskIntoConstraints = false
        beginnerview.layoutIfNeeded()
        beginnerview.layer.cornerRadius = beginnerview.frame.height * 0.2
        beginnerview.layer.masksToBounds = true
        
        daysview.translatesAutoresizingMaskIntoConstraints = false
        daysview.layoutIfNeeded()
        daysview.layer.cornerRadius = daysview.frame.height * 0.2
        daysview.layer.masksToBounds = true
        
        roundedview.clipsToBounds = true
        roundedview.layer.cornerRadius = 30
        roundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        if #available(iOS 11.0, *) {
            scrollview.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        
        profileimg.clipsToBounds = true
        profileimg.layer.cornerRadius = 30
        profileimg.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        editbtnheader.translatesAutoresizingMaskIntoConstraints = false
        editbtnheader.layoutIfNeeded()
        editbtnheader.layer.cornerRadius = editbtnheader.frame.height * 0.5
        editbtnheader.layer.masksToBounds = true
    }
    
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
                        
                   let decoded  = UserDefaults.standard.object(forKey: kUserdata)
                   let decodedTeams = NSKeyedUnarchiver.unarchiveObject(with: decoded as! Data)
//                   print("kuserdata-",decodedTeams as! NSDictionary)
//                                print("userprofile",dic)
                        if let responsedic = dic["data"] as? [String : Any]{
                            if responsedic["ProfileImage"] is NSNull{
                               
                            } else if  responsedic["ProfileImage"] != nil{
                                UserDefaults.standard.set(responsedic["ProfileImage"]!, forKey: kimgUrl)
                                 
                                let imgUrl = URL(string:("\(responsedic["ProfileImage"] ?? "")"))!
                                 
                                 print(imgUrl)
                                self.profileimg.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: "profileimg"))
                                 self.profilename.text = (responsedic["Name"]) as? String
                                let latitude = Double("\(String(describing: responsedic["Latitude"]!))")
                                let longitude = Double("\(String(describing: responsedic["Longitude"]!))")
                                self.convertLatLongToAddress(latitude: latitude ?? 0.0, longitude: longitude ?? 0.0)
                                self.NoOfDaysUsingAppLbl.text =  "\(responsedic["NoOfDaysUsingApp"] ?? "0") " + "days of you time"
                                //self.LevelLbl.text =  "\(responsedic["Level"] ?? "Beginner")"
                                //vinay here-
                                self.CategoriesArray = responsedic["Categories"] as! [NSDictionary]
                                self.categoryCollection.reloadData()
                                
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
//    var teacher = ["homecook","Layer 4","homecook","Layer 4","Layer 4","Layer 4","Layer 4","homecook","Layer 4","homecook","Layer 4","homecook","Layer 4","homecook","Layer 4","homecook","Layer 4","Layer 4","homecook","Layer 4","homecook","Layer 4"]
//       var teachername = ["Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation"]
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return CategoriesArray.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cells", for: indexPath) as! CollectionViewCell
        cell.editbtn.translatesAutoresizingMaskIntoConstraints = false
        cell.editbtn.layoutIfNeeded()
        cell.editbtn.layer.cornerRadius = cell.editbtn.frame.height * 0.5
        cell.editbtn.layer.masksToBounds = true
        cell.editbtn.tag = indexPath.row
        cell.editbtn.addTarget(self, action: #selector(addToCartAct), for: .touchUpInside)
        cell.suggestedappbtn.tag = indexPath.row
        cell.suggestedappbtn.addTarget(self, action: #selector(suggestedapp), for: .touchUpInside)
        cell.lblprofile.text = CategoriesArray[indexPath.row]["CategoryName"] as? String
        cell.profileimgcollection.image = UIImage(named: cell.lblprofile.text!)
        return(cell)
    }
        
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if UIScreen.main.nativeBounds.height == 2688{
            
            let width:CGFloat = UIScreen.main.bounds.width / 2.36
            print(width)
            return CGSize(width: width+3, height: width+135)
        }
        let width:CGFloat = UIScreen.main.bounds.width / 2.1
        return CGSize(width: width, height: width+125)
    }
    
    //MARK: FOR EDIT CATEGORY APPS(GetCategoryApps API)
    @objc func addToCartAct(sender: UIButton)
    {
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "AppDownloaded") as! AppDownloaded
        myView.categoryIdStr =  "\(self.CategoriesArray[sender.tag]["CategoryId"]!)"
        myView.categoryNameStr = "\(self.CategoriesArray[sender.tag]["CategoryName"]!)"
        self.navigationController?.pushViewController(myView, animated: true)
        
    }
    
    //MARK: FOR SHOW SELECTED CATEGORY APPS(GetCategoryAppsUser API)
    @objc func suggestedapp(sender: UIButton)
    {
        
//        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Applibrary") as! Applibrary
//        myView.categoryIdStr =  "\(self.CategoriesArray[sender.tag]["CategoryId"]!)"
//        self.navigationController?.pushViewController(myView, animated: true)
        
    }
    
    
    @IBAction func editprofilebtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "ChangePassword") as! ChangePassword
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
    @IBAction func begineerbtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "GoalViewController") as! GoalViewController
        self.navigationController?.pushViewController(myView, animated: true)
    }
    @IBAction func daysbtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "GoalViewController") as! GoalViewController
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
    @IBAction func startschedulingtime(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "EditSchedule") as! EditSchedule
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
    func convertLatLongToAddress(latitude:Double,longitude:Double){

        let geoCoder = CLGeocoder()
        let location = CLLocation(latitude: latitude, longitude: longitude)
        geoCoder.reverseGeocodeLocation(location, completionHandler: { (placemarks, error) -> Void in

            // Place details
            var placeMark: CLPlacemark!
            placeMark = placemarks?[0]

            // Location name
            if let locationName = placeMark.location {
                print(locationName)
            }
            // Street address
            if let street = placeMark.thoroughfare {
                print(street)
            }
            // City
            if let city = placeMark.subAdministrativeArea {
                print(city)
            }
            // Zip code
            if let zip = placeMark.isoCountryCode {
                print(zip)
            }
            // Country
            if let country = placeMark.country {
                print(country)
                self.locationlbl.text = "(\(country))"
            }
        })

    }
   
}
//MARK: - UIScrollViewDelegate -
extension Profile : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        

        let isScrolling: Bool = categoryCollection.isDragging || categoryCollection.isDecelerating
        if isScrolling {
            return
        }
        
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

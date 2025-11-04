//
//  Timespent.swift
//  U-Time
//
//  Created by Silstone on 27/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import iProgressHUD

class Timespent: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout  {

    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var timespentbtns: UIButton!
    @IBOutlet weak var musthavebtns: UIButton!
    var ActivitiesNameArray = [NSDictionary]()
    var selectedActivityArray = [NSDictionary]()
    @IBOutlet var collectionView: UICollectionView!
    
    //vinay here-
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    
    override func viewDidLoad() {
        super.viewDidLoad()
       iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        
        scrollview.layer.cornerRadius = 30; // this value vary as per your desire
        scrollview.clipsToBounds = true;
        
        timespentbtns.setTitleColor(UIColor.init(red: 141.0/255.0, green: 220.0/255.0, blue: 228.0/255.0, alpha: 1.0), for: UIControl.State.normal)
        musthavebtns.setTitleColor(UIColor.black, for: UIControl.State.normal)
        self.GetSelectedActivities()
        
    }
    
    
        //vinay here-
    func GetSelectedActivities() {
                view.showProgress()
                netwoking.GetSelectedActivities(apiMethod: "", parameters: "") { (response) in
    
                    self.view.dismissProgress()
                    switch response.result {
                    case .success(_):
                        print(response.result.value as Any)
                        if let dic = response.result.value as? [String:Any] {
                            self.ActivitiesNameArray = dic["data"] as! [NSDictionary]
                            print(self.ActivitiesNameArray)
                            self.collectionView.reloadData()
                            
                        }
    
                    case .failure(let error):
                        print(error)
    
                        break
                    }
                }
            }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ActivitiesNameArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cells", for: indexPath) as! CollectionViewCell
        
//        if indexPath.row%2 == 0 {
//            cell.timespentimgview.image = UIImage(named: "Layer 4")
//        }else{
//            cell.timespentimgview.image = UIImage(named: "homecook")
//        }
        
        cell.timespentlbl.text = ActivitiesNameArray[indexPath.row]["CategoryName"] as? String
        cell.timespentimgview.image = UIImage(named: cell.timespentlbl.text!)
        //vinay here-
        let Dict = ActivitiesNameArray[indexPath.row]
        if selectedActivityArray.contains(Dict) {
            cell.timespentaddbtn.isSelected = true
            cell.timespentaddbtn.backgroundColor = UIColor(red: 0.06, green: 0.20, blue: 0.29, alpha: 1.00)
        }else{
            cell.timespentaddbtn.isSelected = false
            cell.timespentaddbtn.backgroundColor = UIColor.clear
        }
        
        cell.timespentaddbtn.layer.cornerRadius = cell.timespentaddbtn.frame.height/2
        cell.timespentaddbtn.layer.masksToBounds = true
        cell.timespentaddbtn.tag = indexPath.row
        cell.timespentaddbtn.addTarget(self, action: #selector(addToCartAct), for: .touchUpInside)
        return(cell)
    }
    
    @objc func addToCartAct(sender: UIButton)
    {
        
//        let myView = self.storyboard?.instantiateViewController(withIdentifier: "MusthaveViewController") as! MusthaveViewController
//        myView.ActivitiesNameArray = ActivitiesNameArray
//        self.navigationController?.pushViewController(myView, animated: true)
        let Dict = ActivitiesNameArray[sender.tag]
        if !sender.isSelected {
            sender.isSelected = true
            sender.backgroundColor = UIColor(red: 0.06, green: 0.20, blue: 0.29, alpha: 1.00)
            selectedActivityArray.append(Dict)
        }else{
            sender.isSelected = false
            sender.backgroundColor = UIColor.clear
            
            let index = selectedActivityArray.firstIndex(of: Dict)
            selectedActivityArray.remove(at: index!)
        }
        
        print(selectedActivityArray)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
//        let width:CGFloat = UIScreen.main.bounds.width / 2.1
//        return CGSize(width: width, height: width+125)
        return CGSize(width:158,height: 327)
    }
    
    @IBAction func nextbtn(_ sender: Any) {
        
        if selectedActivityArray.count==0 {
            commonFunctions.ShowAlertWithoutTittle(message: "Please Select at Least One Category", in: self)
        }else{
            
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "MusthaveViewController") as! MusthaveViewController
            myView.ActivitiesNameArray = selectedActivityArray
            self.navigationController?.pushViewController(myView, animated: true)
        }
        
    }
    
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }

    @IBAction func timespentbtn(_ sender: Any) {

       let myView = self.storyboard?.instantiateViewController(withIdentifier: "MusthaveViewController") as! MusthaveViewController
        myView.ActivitiesNameArray = ActivitiesNameArray
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
    @IBAction func userbtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
        
        self.navigationController?.pushViewController(myView, animated: true)
    }
    
}

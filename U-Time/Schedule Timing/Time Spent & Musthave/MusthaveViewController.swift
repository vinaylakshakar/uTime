//
//  MusthaveViewController.swift
//  U-Time
//
//  Created by Silstone on 27/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit

class MusthaveViewController: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UIPickerViewDataSource, UIPickerViewDelegate,UITextFieldDelegate {

    @IBOutlet var collectionview: UICollectionView!
    @IBOutlet weak var scrollview: UIScrollView!
       
    @IBOutlet weak var timespentbtn: UIButton!
    @IBOutlet weak var musthavebtn: UIButton!
    @IBOutlet weak var pickerviewmintues: UIView!
    @IBOutlet weak var pickerview: UIPickerView!
    var ActivitiesNameArray = [NSDictionary]()
    var CategoryWithTimeArray = [[String: String]]()
    
    var selectedImage = Int()
    var hideshow = [Bool]()
    @IBOutlet weak var titleNavigationLable: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    
        override func viewDidLoad() {
            super.viewDidLoad()
            for i in 0...ActivitiesNameArray.count - 1{
                self.hideshow.append(true)
                //vinay here-
                var emptyDictionary = [String:String]()
                emptyDictionary["Time"] = "30"
                emptyDictionary["CategoryId"] = "\(String(describing: ActivitiesNameArray[i]["CategoryId"]!))"
                CategoryWithTimeArray.append(emptyDictionary)
            }
            
            print("CategoryWithTimeArray-",CategoryWithTimeArray)
            
            scrollview.layer.cornerRadius = 30; // this value vary as per your desire
            scrollview.clipsToBounds = true;
            
            self.pickerviewmintues.isHidden = true
            
            musthavebtn.setTitleColor(UIColor.init(red: 141.0/255.0, green: 220.0/255.0, blue: 228.0/255.0, alpha: 1.0), for: UIControl.State.normal)
            timespentbtn.setTitleColor(UIColor.black, for: UIControl.State.normal)
            //vinay here-
//            collectionview.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cells")
            collectionview.scrollsToTop = false
        }
        
    let foods = ["5 minutes", "10 minutes", "15 minutes", "20 minutes", "25 minutes", "30 minutes", "35 minutes", "40 minutes"]
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int
    {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String?
    {
        return foods[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int
    {
        return foods.count
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int)
    {
        selectedprojdn = foods[row]
        //label.text = foods[row]
    }

    var selectedprojdn = String()
        func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            return ActivitiesNameArray.count
        }
        
        func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cells", for: indexPath) as! CollectionViewCell
          
            //vinay here-
            cell.musthavetextfield.tag = indexPath.row
            cell.musthavetextfield.isHidden = hideshow[indexPath.row]
            cell.musthavetextfield.text = CategoryWithTimeArray[indexPath.row]["Time"] as? String
            
            cell.musthavetextfield.attributedPlaceholder = NSAttributedString(string: "min",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.white])
            
            cell.musthavetimingbutton.isHidden = hideshow[indexPath.row]
            cell.musthavetimingbutton.translatesAutoresizingMaskIntoConstraints = false
            cell.musthavetimingbutton.layoutIfNeeded()
            cell.musthavetimingbutton.layer.cornerRadius = cell.musthavetimingbutton.frame.height * 0.5
            cell.musthavetimingbutton.layer.masksToBounds = true
            
            cell.musthaveaddbtn.translatesAutoresizingMaskIntoConstraints = false
            cell.musthaveaddbtn.layoutIfNeeded()
            cell.musthaveaddbtn.layer.cornerRadius = cell.musthaveaddbtn.frame.height * 0.5
            cell.musthaveaddbtn.layer.masksToBounds = true
            
//            if indexPath.row%2 == 0 {
//                cell.musthaveimgview.image = UIImage(named: "Layer 4")
//            }else{
//                cell.musthaveimgview.image = UIImage(named: "homecook")
//            }
           // cell.musthaveimgview.image = UIImage(named: teacher[indexPath.row])
            cell.musthavelbl.text = ActivitiesNameArray[indexPath.row]["CategoryName"] as? String
            cell.musthaveimgview.image = UIImage(named: cell.musthavelbl.text!)
            cell.musthaveaddbtn.tag = indexPath.item
            cell.musthaveaddbtn.addTarget(self, action: #selector(addToCartAct), for: .touchUpInside)
            
            return(cell)
        }
        
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if hideshow[indexPath.row] == true {
            hideshow[indexPath.row] = false
        }else{
            hideshow[indexPath.row] = true
        }
        self.collectionview.reloadData()
    }
        
        func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
            
//            let width:CGFloat = UIScreen.main.bounds.width / 2.1
//            print(width)
//            return CGSize(width: width, height: width*2.5)
            return CGSize(width:158,height: 417)
        }
        
    @objc func addToCartAct(sender: UIButton)
    {
        
       

    }
        
        @IBAction func nextbtn(_ sender: Any) {
//            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Selected_Apps") as! Selected_Apps
//
//             self.navigationController?.pushViewController(myView, animated: true)
            
            //vinay here-
            self.getCategoryWithTime()
            
        }
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let result = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? string
        // ... do something with `result`
        print("textField.tag",textField.tag)
        if result == "" {
            return true
        }

        let userEnteredString = textField.text

        let newString = (userEnteredString! as NSString).replacingCharacters(in: range, with: string) as NSString
       
        var TimeDict = CategoryWithTimeArray[textField.tag]
        TimeDict["Time"] = "\(newString)"
        CategoryWithTimeArray[textField.tag] = TimeDict
        print(CategoryWithTimeArray)

        return true
    }

    
    func getCategoryWithTime() {

        for s in 0..<ActivitiesNameArray.count {
            let TimeDict = CategoryWithTimeArray[s]
//            TimeDict["Time"] = "\(String(describing: TimeDict["Time"]!))" + " min"
            //vinay here-
//            var time = 0
//            time = Int(TimeDict["Time"]!)!
//            
//            if time < 60  {
//                TimeDict["Time"] =  "00:\(time)"
//            }else{
//                let hour = time/60
//                TimeDict["Time"] =  "\(hour):\(time-60*hour)"
//            }
            
//            else if time < 120{
//                TimeDict["Time"] =  "01:\(time)"
//            }else if time < 180{
//                TimeDict["Time"] =  "02:\(time)"
//            }
            
//            TimeDict["Time"] =  "00:\(String(describing: TimeDict["Time"]!))"
            CategoryWithTimeArray[s] = TimeDict
            print(CategoryWithTimeArray)
            print("CategoryWithTimeArray-",CategoryWithTimeArray)
        }
        
        //vinay here
        let encodedData = NSKeyedArchiver.archivedData(withRootObject: self.CategoryWithTimeArray)
        let userDefaults = UserDefaults.standard
        userDefaults.set(encodedData, forKey: kCategoryWithTime)
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Suggestedapps") as! Suggestedapps
        myView.postScheduleTime = true
        myView.CategoryWithTimeArray = self.CategoryWithTimeArray
        self.navigationController?.pushViewController(myView, animated: true)

    }
        
        @IBAction func backbtn(_ sender: Any) {
            self.navigationController?.popViewController(animated: true)
        }

    @IBAction func donebtn(_ sender: Any) {
        
        print("done")
        UIView.animate(withDuration: 0.4, animations: {
            self.view.endEditing(true)
            self.pickerviewmintues.isHidden = true
           
            
            self.view.layoutIfNeeded()
            
        }, completion: nil)
    }
    @IBAction func musthavebtn(_ sender: Any) {
      
         let myView = self.storyboard?.instantiateViewController(withIdentifier: "Timespent") as! Timespent
         self.navigationController?.pushViewController(myView, animated: true)
        
    }
    
    @IBAction func userbtn(_ sender: Any) {
        
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
        self.navigationController?.pushViewController(myView, animated: true)
        
    }
}

//MARK: - UIScrollViewDelegate -
extension MusthaveViewController : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        
        let collectionOffset = scrollView.contentOffset.y
        if collectionOffset > 50 {
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = false
                self.titleLabel.isHidden = true
            }
        }else{
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = true
                self.titleLabel.isHidden = false
            }
        }
    }
}

//
//  TableViewCell.swift
//  U-Time
//
//  Created by Silstone on 15/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit

class TableViewCell: UITableViewCell,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var outuyf: UILabel!
    @IBOutlet weak var eyebackview: UIView!
    @IBOutlet weak var collectionviewoutlet: UICollectionView!
    @IBOutlet weak var backviewcolor: UIView!
    @IBOutlet weak var imgview: UIImageView!
    @IBOutlet weak var imgbaackview: UIView!
    @IBOutlet weak var colorroundedview: UIView!
    @IBOutlet weak var viewallbtn: UIButton!
    @IBOutlet weak var dashboardnextbtn: UIButton!
    @IBOutlet weak var viewlbl: UILabel!
    @IBOutlet weak var imgnamelbl: UILabel!
    @IBOutlet weak var timelbl: UILabel!
    
    
    @IBOutlet weak var backcolorgoalview: UIView!
    @IBOutlet weak var frontcolorgoalview: UIView!
    @IBOutlet weak var medalimggoal: UIImageView!
    @IBOutlet weak var goallblname: UILabel!
    @IBOutlet weak var goallbl: UILabel!
    
    
    @IBOutlet weak var alarmbackcolorview: UIView!
    @IBOutlet weak var alarmfrontcolorview: UIView!
    @IBOutlet weak var alarmimagebackview: UIView!
    @IBOutlet weak var alarmimageview: UIImageView!
    @IBOutlet weak var alarmeyebtn: UIButton!
    @IBOutlet weak var alarmviewlbl: UILabel!
    @IBOutlet weak var alarmimagenamelbl: UILabel!
    @IBOutlet weak var alarmeyebackview: UIView!
    
    @IBOutlet weak var sliderimage: UIImageView!
    @IBOutlet weak var sliderlabel: UILabel!
    
    
    @IBOutlet weak var chartnamelbl: UILabel!
    @IBOutlet weak var charttimelbl: UILabel!
    @IBOutlet weak var chartcolorview: UIView!
    @IBOutlet weak var scheduletimecolorview: UIView!
    @IBOutlet weak var scheduletimeimagebackview: UIView!
    @IBOutlet weak var scheduletimeimageview: UIImageView!
    @IBOutlet weak var scheduletimenamelbl: UILabel!
    @IBOutlet weak var scheduletimecategorynamelbl: UILabel!
    @IBOutlet weak var scheduletimeeyeview: UIView!
    @IBOutlet weak var scheduletimecolorbackview: UIView!
    
    @IBOutlet weak var scheduleyesterimgbackview: UIView!
    @IBOutlet weak var scheduleyesterimgview: UIImageView!
    @IBOutlet weak var scheduleyesternamelbl: UILabel!
    @IBOutlet weak var scheduleyestercategorynamelbl: UILabel!
    @IBOutlet weak var scheduleyesterdayeyeview: UIView!

    @IBOutlet weak var selectedappcollectionview: UICollectionView!
    @IBOutlet weak var selctedappbtn: UIButton!
    @IBOutlet weak var selectedlbl: UILabel!
    
    @IBOutlet weak var Endyoubackcolorview: UIView!
    @IBOutlet weak var Endyoufrontcolorview: UIView!
    @IBOutlet weak var Endyouimagebackview: UIView!
    @IBOutlet weak var Endyouimageview: UIImageView!
    @IBOutlet weak var Endyouviewlbl: UILabel!
    @IBOutlet weak var Endyouimagenamelbl: UILabel!
    @IBOutlet weak var Endyoueyebackview: UIView!
    
    @IBOutlet weak var practisecatview: UIView!
    @IBOutlet weak var practisecatlbl: UILabel!
    @IBOutlet weak var practisecattxtfield: UITextField!
    var suggestedappArray = [NSDictionary]()
    var hideshow = [Bool]()
    //vinay here-
    var arrayappid = [String]()
    var postScheduleTime = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    
//            let decoded  = UserDefaults.standard.object(forKey: kuserSelectedApps)
//        
//            
//            if decoded != nil {
//                self.arrayappid = NSKeyedUnarchiver.unarchiveObject(with: decoded as! Data) as! [String]
//                print("self.arrayappid-",self.arrayappid)
//            }
//            
    
     
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

        func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            return suggestedappArray.count
        }
        
        func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellu", for: indexPath) as! CollectionViewCell
            
            cell.suggestedapptickbtn.translatesAutoresizingMaskIntoConstraints = false
            cell.suggestedapptickbtn.layoutIfNeeded()
            cell.suggestedapptickbtn.layer.cornerRadius = cell.suggestedapptickbtn.frame.height * 0.5
            cell.suggestedapptickbtn.layer.masksToBounds = true
            
            cell.suggestedselectedimg.translatesAutoresizingMaskIntoConstraints = false
            cell.suggestedselectedimg.layoutIfNeeded()
            cell.suggestedselectedimg.layer.cornerRadius = cell.suggestedselectedimg.frame.height * 0.1
            cell.suggestedselectedimg.layer.masksToBounds = true
            
            cell.selectedbtn.translatesAutoresizingMaskIntoConstraints = false
            cell.selectedbtn.layoutIfNeeded()
//            cell.selectedbtn.layer.cornerRadius = cell.selectedbtn.frame.height * 0.25
            cell.selectedbtn.layer.cornerRadius = cell.selectedbtn.frame.height * 0.5
            cell.selectedbtn.layer.masksToBounds = true
            
//            cell.suggestedapptickbtn.isHidden = hideshow[indexPath.row]
//            cell.suggestedselectedimg.isHidden = hideshow[indexPath.row]
            //vinay here-
            cell.suggestedselectedimg.isHidden = true
            let dataDict = self.suggestedappArray[indexPath.row]
            let appid = "\(String(describing: dataDict["Id"]!))"
            if !self.arrayappid.contains(appid) {
                 cell.suggestedapptickbtn.isHidden = true
                 // cell.suggestedselectedimg.isHidden = false
            }else{
                 cell.suggestedapptickbtn.isHidden = false
                 //cell.suggestedselectedimg.isHidden = true
            }
            
            
            let imgUrl = URL(string:"\(dataDict["AppLink"]!)")
            let imageName = "\(String(describing: dataDict["AppName"]!))"
            cell.imageviewsss.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: imageName))
            //vinay here
            cell.imageviewsss.layer.cornerRadius = 20
            cell.imageviewsss.layer.masksToBounds = true
            cell.applbl.text = dataDict["AppName"] as? String
            
            return(cell)
        }
        
        //vinay here-
        func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//            let cells = collectionView.dequeueReusableCell(withReuseIdentifier: "cellu", for: indexPath) as! CollectionViewCell
//            if hideshow[indexPath.row] == true {
//                hideshow[indexPath.row] = false
//                cells.applbl.textColor = UIColor.white
//                let selectedSubCat = self.appid[indexPath.row]
//                let userid = UserDefaults.standard.string(forKey: kUserID)!
//
//
//
//                self.arrayappid.append(selectedSubCat)
//                let param = ["userid": userid,
//                             "SubCategoryIds":self.arrayappid] as [String : AnyObject]
//                print(arrayappid)
//            } else {
//                hideshow[indexPath.row] = true
//                cells.applbl.textColor = UIColor.black
//            }
            let dataDict = self.suggestedappArray[indexPath.row]
            let appid = "\(String(describing: dataDict["Id"]!))"
            if !self.arrayappid.contains(appid) {
                self.arrayappid.append(appid)
            }else{
                if let index = self.arrayappid.firstIndex(of: appid) {
                    self.arrayappid.remove(at: index)
                }
                 
            }

            // Post a notification
            let AppidDict = ["appid":appid]
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "SelectedAppid"), object: nil, userInfo: AppidDict)
            
            collectionView.reloadData()
    
    
        }
        func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
            
            let width:CGFloat = UIScreen.main.bounds.width / 2.1
            return CGSize(width: 157.0, height: 158)
            
        }
}

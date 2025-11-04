//
//  GoalViewController.swift
//  U-Time
//
//  Created by Silstone on 26/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import SDWebImage
import iProgressHUD


class GoalViewController: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var scrollviews: UIScrollView!
    @IBOutlet weak var goalweeklycollectionview: UICollectionView!
    @IBOutlet weak var goalmonthlycollectionview: UICollectionView!
    
    @IBOutlet weak var viewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var contanttableviewheight: NSLayoutConstraint!
    @IBOutlet weak var titleNavigationLable: UILabel!
    @IBOutlet weak var backGroundView: UIView!
    var selectedIndexPath: IndexPath?
    var caterogyArray = [NSDictionary]()
    @IBOutlet weak var awardsTableView: UITableView!
    var dataDict = [String:Any]()
    var indexValue = 0
    //var teachers = ["medal1","medal2","medal3","medal2","medal3","medal2","medal3","medal2","medal3"]
    var abc = [UIColor.init(red: 141.0/255.0, green: 220.0/255.0, blue: 228.0/255.0, alpha: 1.0),UIColor.init(red: 153.0/255.0, green: 227.0/255.0, blue: 156.0/255.0, alpha: 1.0),UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.init(red: 153.0/255.0, green: 227.0/255.0, blue: 156.0/255.0, alpha: 1.0),UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.init(red: 153.0/255.0, green: 227.0/255.0, blue: 156.0/255.0, alpha: 1.0),UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.init(red: 153.0/255.0, green: 227.0/255.0, blue: 156.0/255.0, alpha: 1.0),UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0)]
    var bca = [UIColor.init(red: 153.0/255.0, green: 227.0/255.0, blue: 156.0/255.0, alpha: 1.0),UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.white,UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.white,UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.white,UIColor.init(red: 251.0/255.0, green: 192.0/255.0, blue: 137.0/255.0, alpha: 1.0),UIColor.white]
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
     roundedview.clipsToBounds = true
     roundedview.layer.cornerRadius = 30
     roundedview.layer.maskedCorners = [.layerMinXMaxYCorner]
        
        let date = Date() // gets current date
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: date) // gets current year (i.e. 2017)
        let currentMonth = calendar.component(.month, from: date)
        indexValue = currentMonth-1
        self.GetUserAwards(month: currentMonth-1, year: currentYear)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        goalmonthlycollectionview.delegate = self
        goalmonthlycollectionview.dataSource = self
        goalmonthlycollectionview.reloadData()
    }
    
    override func viewDidAppear(_ animated: Bool) {
         
    }
    
    func setTableLayout()  {
        let width:CGFloat = 167.0;
               
        if caterogyArray.count==0 {
            contanttableviewheight.constant = 200.0
            print(contanttableviewheight.constant)
        }else if caterogyArray.count==1 {
            contanttableviewheight.constant = 167.0 * CGFloat(2)
            print(contanttableviewheight.constant)
        }else{
            contanttableviewheight.constant = 200.0 * CGFloat(caterogyArray.count)
            print(contanttableviewheight.constant)
        }
               //viewheightconstraint.constant = contanttableviewheight.constant
        //vinay here-
        awardsTableView.reloadData()
        viewheightconstraint.constant = contanttableviewheight.constant + 442
    }
    
    var suggestedname = ["Cook","Meditation","Art","Exercise","Journal","Meditation","Art","Exercise","Journal"]
    var viewlbl = ["GOAL MET","GOAL MET","GOAL MET","GOAL MET","GOAL MET","GOAL MET","GOAL MET","GOAL MET","GOAL MET"]
    
    //MARK: API METHODS-
    func GetUserAwards(month:NSInteger,year:NSInteger) {
            view.showProgress()
            let header: HTTPHeaders = [
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
            let userid = UserDefaults.standard.string(forKey: kUserID)
        let monthStr = monthly[month]
        let yearStr = "\(year)"
        let param = "userId=\(userid!)&date=\(String(describing: monthStr)), \(String(describing: yearStr))"
            
        print("GetUserAwards-",param)
        
            netwoking.GetUserAwards(apiMethod: kSessions, parameters: param, headers: header) { (response) in
                
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    print(response.result.value as Any)
                    
                    if let dic =  response.result.value as? [String : Any]{
                        
                        print(dic)
                        
                        let Status = (dic["status"]) as! String
                        if (Status == "1") {
                             
                            self.dataDict = dic["data"] as! [String:Any]
                            //self.myPickerData = dataDict["EmptyDateArray"] as! [String]
                            self.caterogyArray = self.dataDict["caterogyArray"] as! [NSDictionary]
                            self.awardsTableView.delegate = self
                            self.awardsTableView.dataSource = self
                            self.setTableLayout()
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
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return caterogyArray.count + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
        
        cell.frontcolorgoalview.clipsToBounds = true
        cell.frontcolorgoalview.layer.cornerRadius = 30
        cell.frontcolorgoalview.layer.maskedCorners = [.layerMinXMaxYCorner]
        
        
        if indexPath.row == 0 {
            cell.medalimggoal.image = UIImage(named: dataDict["Level"] as! String)
            cell.goallblname.text =  "\(String(describing: dataDict["TotalDays"]!))"
            cell.goallbl.text = "DAYS OF you time"
            cell.frontcolorgoalview.backgroundColor = self.backGroundView.backgroundColor
            if caterogyArray.count>0 {
                cell.backcolorgoalview.backgroundColor = UIColor.init(named: caterogyArray[0]["CategoryName"] as! String)
            }else{
                cell.backcolorgoalview.backgroundColor = UIColor.white
            }
            
            
             return cell
        }
        
        let AwardDict = caterogyArray[indexPath.row - 1]
        
        cell.medalimggoal.image = UIImage(named: AwardDict["Level"] as! String)
//        cell.frontcolorgoalview.backgroundColor = abc[indexPath.row]
//        cell.backcolorgoalview.backgroundColor = bca[indexPath.row]
        
        cell.frontcolorgoalview.backgroundColor = UIColor.init(named: AwardDict["CategoryName"] as! String)
        if indexPath.row == caterogyArray.count{
            cell.backcolorgoalview.backgroundColor = UIColor.white
            
        }else{
            let Dict = caterogyArray[indexPath.row]
            cell.backcolorgoalview.backgroundColor = UIColor.init(named: Dict["CategoryName"] as! String)
        }
        
        //self.backGroundView.backgroundColor = UIColor.init(named: suggestedname[0])
        
        cell.goallblname.text = AwardDict["CategoryName"] as? String
        
        let isGoalMeetStr = AwardDict["GoalMeet"] as? String
        if isGoalMeetStr == "Yes" {
            cell.goallbl.text = "GOAL MET"
        }else{
            cell.goallbl.text = ""
        }
        
       
       
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 167.0;//Choose your custom row height
    }

    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    var monthly = ["JAN","FEB","MAR","APR","MAY","JUNE","JULY","AUG","SEP","OCT","NOV","DEC"]
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView==goalmonthlycollectionview{
        return monthly.count
        }else{
            return teacher.count
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellss", for: indexPath) as! CollectionViewCell
      
       if collectionView==goalmonthlycollectionview{
           cell.goalmonthlylbl.text = monthly[indexPath.row]
        
//        if self.selectedIndexPath == nil && indexPath.row == 0 {
//            //cell.layer.borderWidth = 2.0
//            //cell.layer.borderColor = UIColor.gray.cgColor
//            cell.goalmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
//        }
        if self.selectedIndexPath == indexPath{
            cell.goalmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
        }else if indexPath.row == indexValue && self.selectedIndexPath == nil{
            cell.goalmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
        }else{
            cell.goalmonthlylbl.textColor = UIColor.init(named: "defaultColor")
            
        }
        
        
           return cell
       }else{
          cell.goallbl.text = teacher[indexPath.row]
        if indexPath.row == 3 {
            cell.goallbl.textColor = UIColor.init(named: "scheduletimeColor")
        }
          cell.goalbtn.tag = indexPath.row
          cell.goalbtn.addTarget(self, action: #selector(addToCartActs), for: .touchUpInside)
           return cell
       }
      
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        //vinay here-
        self.selectedIndexPath = indexPath
        goalmonthlycollectionview.reloadData()
        let date = Date() // gets current date
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: date)
        GetUserAwards(month: indexPath.row, year: currentYear)
        
    }
        
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
      if collectionView==goalmonthlycollectionview{
        let width:CGFloat = UIScreen.main.bounds.width / 2.1
               return CGSize(width: width, height: width+125)
        }
      
        let width:CGFloat = UIScreen.main.bounds.width / 2.1
        return CGSize(width: width, height: width+125)
    }
    
    @objc func addToCartActs(sender: UIButton)
    {
                if sender.tag==0{
                  let myView = self.storyboard?.instantiateViewController(withIdentifier: "MonthlyStatisticsVC") as! MonthlyStatisticsVC
                  self.navigationController?.pushViewController(myView, animated: false)
                }
                else if sender.tag==1{
                   let myView = self.storyboard?.instantiateViewController(withIdentifier: "WeeklyStatisticsVC") as! WeeklyStatisticsVC
                   self.navigationController?.pushViewController(myView, animated: false)
                }
//                else if sender.tag==3{
//                    let myView = self.storyboard?.instantiateViewController(withIdentifier: "GoalViewController") as! GoalViewController
//                    self.navigationController?.pushViewController(myView, animated: false)
//                }
                else if sender.tag==2{
                    let myView = self.storyboard?.instantiateViewController(withIdentifier: "ChartScreen") as! ChartScreen
                    self.navigationController?.pushViewController(myView, animated: false)
                }
        
    }
    @IBAction func backBtnAction(_ sender: UIButton) {
        
        //self.navigationController?.popViewController(animated: true)
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: Dashboard.self) {
                self.navigationController!.popToViewController(controller, animated: true)
                break
            }
        }
    }
    
    @IBAction func ProfilebtnAction(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
        self.navigationController?.pushViewController(myView, animated: true)
    }
}

//MARK: - UIScrollViewDelegate -
extension GoalViewController : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        
        let collectionOffset = scrollView.contentOffset.y
        if collectionOffset > 50 {
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = false
                //self.titleLabel.isHidden = true
            }
        }else{
            UIView.animate(withDuration: 1.0) {
                self.titleNavigationLable.isHidden = true
                //self.titleLabel.isHidden = false
            }
        }
    }
}

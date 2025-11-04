//
//  WeeklyStatisticsVC.swift
//  U-Time
//
//  Created by Silstone on 23/06/20.
//  Copyright © 2020 Silstone Group. All rights reserved.
//

import UIKit
import Charts
import Alamofire
import SDWebImage
import iProgressHUD

class WeeklyStatisticsVC: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var heightconstraint: NSLayoutConstraint!
    @IBOutlet weak var weeklychart: UICollectionView!
    @IBOutlet weak var monthlychart: UICollectionView!
    //@IBOutlet weak var pieview: PieChartView!
    @IBOutlet weak var roundView: UIView!
   // var selectedIndexPath: IndexPath?
    @IBOutlet weak var categoryTable: UITableView!
    @IBOutlet weak var totalHourLable: UILabel!
    @IBOutlet weak var todayDateLable: UILabel!
    
    //var teach = ["Cook","Meditation","Art","Exercise","Journal"]
    var abc = [UIColor.init(red: 249.0/255.0, green: 193.0/255.0, blue: 128.0/255.0, alpha: 1.0),UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0),UIColor.init(red: 158.0/255.0, green: 228.0/255.0, blue: 147.0/255.0, alpha: 1.0),UIColor.init(red: 249.0/255.0, green: 193.0/255.0, blue: 128.0/255.0, alpha: 1.0),UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0)]
    //var viewlbl = ["1:30","1:10","1:05","0.30","0.15"]
    
    @IBOutlet weak var blueViewHeight: NSLayoutConstraint!
    @IBOutlet weak var viewHeight: NSLayoutConstraint!
    
    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    var monthly = ["M","T","W","T","F","S","S"]
    
    @IBOutlet weak var titleNavigationLable: UILabel!
    
    @IBOutlet weak var graphCollection: UICollectionView!
    var CategoryArray = [NSArray]()
    var WeeklyArray = [NSDictionary]()
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var MeditationArray = [NSDictionary]()
    var CookArray = [NSDictionary]()
    var ExerciseArray = [NSDictionary]()
    var WellnessArray = [NSDictionary]()
    var JournalArray = [NSDictionary]()
    var ReadArray = [NSDictionary]()
    var MusicArray = [NSDictionary]()
    var ArtArray = [NSDictionary]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //setupPieChart()
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        let df = DateFormatter()
        df.dateFormat = "MMM dd, yyyy"

        let now = Date()
        print(df.string(from: now)) // 2016-10-02 20:16

        let monday1 = getMonday(myDate: now)
        print(df.string(from: monday1)) // 2016-09-26 00:00
        GetUserStatics(dateStr: df.string(from: monday1))
        //vinay here-
        roundView.clipsToBounds = true
        roundView.layer.cornerRadius = 30
        roundView.layer.maskedCorners = [.layerMinXMaxYCorner]
        //self.graphCollection.register(StatisticsCVCell.self, forCellWithReuseIdentifier: "StatisticsCVCell")
        graphCollection.register(UINib(nibName: "StatisticsCVCell", bundle: nil), forCellWithReuseIdentifier: "StatisticsCVCell")
        todayDateLable.text = self.convertDateToStr(date: NSDate())
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let width:CGFloat = 72.0;
        heightconstraint.constant = width * CGFloat(CategoryArray.count)
        //vinay here-
        blueViewHeight.constant = heightconstraint.constant + 120
        viewHeight.constant = 642 + heightconstraint.constant
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    func getMonday(myDate: Date) -> Date {
        let cal = Calendar.current
        var comps = cal.dateComponents([.weekOfYear, .yearForWeekOfYear], from: myDate)
        comps.weekday = 2 // Monday
        let mondayInWeek = cal.date(from: comps)!
        return mondayInWeek
    }
    func convertDateToStr(date:NSDate) -> String {
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        let myString = formatter.string(from: Date()) // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "MMM dd, yyyy"
        // again convert your date to string
        let myStringafd = formatter.string(from: yourDate!)

        return myStringafd
    }
    
    func getCategoryHeight(TotalHour:Float,CateGoryHour:Float) -> CGFloat {
            
    //        var HourValue = (CategoryDict["Hours"] as! NSString).floatValue
    //        HourValue = HourValue*10
        print(TotalHour,CateGoryHour)
        var HourValue = CateGoryHour * 100
        HourValue = HourValue/TotalHour
           //let HourValue = 50
        return CGFloat(HourValue*2)
    }
   
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView==monthlychart{
        return monthly.count
        }else if collectionView==graphCollection{
            return WeeklyArray.count
        }else{
            return teacher.count
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView==graphCollection {
            //let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "StatisticsCVCell", for: indexPath) as! StatisticsCVCell
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "StatisticsCVCell", for: indexPath) as! StatisticsCVCell
            
            let Dict = WeeklyArray[indexPath.row]
            let CategoryArray = Dict["CategoryArray"] as! [NSDictionary]
            
            cell.meditationHeight.constant = 0
            cell.cookHeight.constant = 0
            cell.exerciseHeight.constant = 0
            cell.wellnessHeight.constant = 0
            cell.journalHeight.constant = 0
            cell.readHeight.constant = 0
            cell.musicHeight.constant = 0
            cell.artHeight.constant = 0
            
            for CategoryDict in CategoryArray {

                let categoryName = CategoryDict["CategoryName"] as! String
                let TotalHour = (Dict["TotalHour"] as! NSString).floatValue
                let Hours = (CategoryDict["Hours"] as! NSString).floatValue
                
                if categoryName == "Meditation" {
                    cell.meditationHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                 
                 print(categoryName)
                }
                if categoryName == "Cook" {
                    cell.cookHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                }
                if categoryName == "Exercise" {
                    cell.exerciseHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                 print(categoryName)
                }
                if categoryName == "Wellness" {
                    cell.wellnessHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                 print(categoryName)
                }
                if categoryName == "Journal" {
                    cell.journalHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                 print(categoryName)
                }
                if categoryName == "Read" {
                    cell.readHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                 print(categoryName)
                }
                if categoryName == "Music" {
                    cell.musicHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                 print(categoryName)
                }
                if categoryName == "Art" {
                    cell.artHeight.constant = getCategoryHeight(TotalHour: TotalHour, CateGoryHour: Hours)
                 print(categoryName)
                }
            }

            return cell
        }
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellss", for: indexPath) as! CollectionViewCell
      
       if collectionView==monthlychart{
           cell.chartmonthlylbl.text = monthly[indexPath.row]
        
        if indexPath.row >= WeeklyArray.count-1 {
            
            cell.chartmonthlylbl.textColor = UIColor.init(named: "defaultColor")
        }else{
            cell.chartmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
        }
        
//        if self.selectedIndexPath == nil && indexPath.row == 0 {
//            //cell.layer.borderWidth = 2.0
//            //cell.layer.borderColor = UIColor.gray.cgColor
//            cell.chartmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
//        }
//        else if self.selectedIndexPath == indexPath{
//            cell.chartmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
//        }else{
//            cell.chartmonthlylbl.textColor = UIColor.init(named: "defaultColor")
//        }
           return cell
       }else{
          cell.chartlbl.text = teacher[indexPath.row]
        if indexPath.row == 1 {
            cell.chartlbl.textColor = UIColor.init(named: "scheduletimeColor")
        }
          cell.chartbtn.tag = indexPath.row
          cell.chartbtn.addTarget(self, action: #selector(addToCartActs), for: .touchUpInside)
           return cell
       }
      
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        //vinay here-
//        self.selectedIndexPath = indexPath
//        monthlychart.reloadData()
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if collectionView != graphCollection {
             if collectionView==monthlychart{
                   let width:CGFloat = UIScreen.main.bounds.width / 2.1
                          return CGSize(width: width, height: width+125)
                   }
                 
                   let width:CGFloat = UIScreen.main.bounds.width / 2.1
                   return CGSize(width: width, height: width+125)
        }
     
        return CGSize(width: 35, height: 205)
    }
    
    func CreateCategoryArray() {
        var intervals = [String]()
        for Dict in self.WeeklyArray {
            
            let CateArray = Dict["CategoryArray"] as! [NSDictionary]
            
            for cateDict in CateArray {
                
                let categoryName = cateDict["CategoryName"] as! String
                if categoryName == "Meditation"
                {
                    MeditationArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
                if categoryName == "Cook" {
                    CookArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
                if categoryName == "Exercise" {
                    ExerciseArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
                if categoryName == "Wellness" {
                    WellnessArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
                if categoryName == "Journal" {
                    JournalArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
                if categoryName == "Read" {
                    ReadArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
                if categoryName == "Music" {
                    MusicArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
                if categoryName == "Art" {
                   ArtArray.append(cateDict)
                    let CategoryHour = "\(String(describing: cateDict["Hours"]!))"
                    intervals.append(CategoryHour)
                }
            }
            
            
        }
        
        let totalSeconds = intervals.compactMap { string -> TimeInterval? in
            let components = string.components(separatedBy: ".")
            guard components.count == 2, let hours = Int(components[0]), let minutes = Int(components[1]) else { return nil }
            return TimeInterval((hours * 60 + minutes) * 60)
        }.reduce(TimeInterval(0), +)
        
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute]
        formatter.unitsStyle = .positional

        let totalString = formatter.string(from: totalSeconds)
        self.totalHourLable.text = "TOTAL you time: \(String(describing: totalString!)) Hours"
        
        if MeditationArray.count>0 {
            CategoryArray.append(MeditationArray as NSArray)
        }
        if CookArray.count>0  {
            CategoryArray.append(CookArray as NSArray)
        }
        if ExerciseArray.count>0 {
            CategoryArray.append(ExerciseArray as NSArray)
        }
        if WellnessArray.count>0 {
            CategoryArray.append(WellnessArray as NSArray)
        }
        if JournalArray.count>0 {
            CategoryArray.append(JournalArray as NSArray)
        }
        if ReadArray.count>0 {
            CategoryArray.append(ReadArray as NSArray)
        }
        if MusicArray.count>0 {
            CategoryArray.append(MusicArray as NSArray)
        }
        if ArtArray.count>0 {
            CategoryArray.append(ArtArray as NSArray)
        }
        
        print(CategoryArray)
        categoryTable.reloadData()
        self.graphCollection.reloadData()
        self.monthlychart.reloadData()
        self.viewDidAppear(true)
    }
    
    //MARK: API METHODS-
    func GetUserStatics(dateStr:String) {
            view.showProgress()
            let header: HTTPHeaders = [
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
            let userid = UserDefaults.standard.string(forKey: kUserID)
        let param = "userId=\(userid!)&date=\(dateStr)&option=\("week")"
            
        print("GetUserStatics-",param)
        
            netwoking.GetUserStatics(apiMethod: kSessions, parameters: param, headers: header) { (response) in
                
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    print(response.result.value as Any)
                    
                    if let dic =  response.result.value as? [String : Any]{
                        
                        print(dic)
                        
                        let Status = (dic["status"]) as! String
                        if (Status == "1") {
                             
                            self.WeeklyArray = dic["data"] as! [NSDictionary]
                            self.CreateCategoryArray()
                           
                            
                           
                            //self.setLayout(dataDict: dataArray[0])
                            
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
    
    //MARK: tableView delegate-
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return CategoryArray.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
        cell.chartcolorview.translatesAutoresizingMaskIntoConstraints = false
        cell.chartcolorview.layoutIfNeeded()
        cell.chartcolorview.layer.cornerRadius = cell.chartcolorview.frame.height * 0.5
        cell.chartcolorview.layer.masksToBounds = true
        
//        cell.chartcolorview.backgroundColor = abc[indexPath.row]
        let CatArray = CategoryArray[indexPath.row] as NSArray
        
        //var hourCount = 0.0
        var intervals = [String]()
        for CatDict in CatArray {
            let Dict = CatDict as! NSDictionary
            let CategoryHour = "\(String(describing: Dict["Hours"]!))"
            intervals.append(CategoryHour)
//            hourCount = hourCount + Double((CategoryHour ?? 0))
//            let DoubleStr = String(format: "%.1f", hourCount)
//            cell.charttimelbl.text = DoubleStr
            cell.chartnamelbl.text = Dict["CategoryName"] as? String
        }
        
        //intervals = ["01:45", "12:55", "34:22"]
        let totalSeconds = intervals.compactMap { string -> TimeInterval? in
            let components = string.components(separatedBy: ".")
            guard components.count == 2, let hours = Int(components[0]), let minutes = Int(components[1]) else { return nil }
            return TimeInterval((hours * 60 + minutes) * 60)
        }.reduce(TimeInterval(0), +)
        
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute]
        formatter.unitsStyle = .positional

        let totalString = formatter.string(from: totalSeconds)
       // cell.chartnamelbl.text = CatArray[0]["CategoryName"] as? String
        cell.charttimelbl.text = totalString
        cell.chartcolorview.backgroundColor = UIColor.init(named: cell.chartnamelbl.text!)


        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 72.0;//Choose your custom row height
    }
    @objc func addToCartActs(sender: UIButton)
    {
                      if sender.tag==0{
                         let myView = self.storyboard?.instantiateViewController(withIdentifier: "MonthlyStatisticsVC") as! MonthlyStatisticsVC
                         self.navigationController?.pushViewController(myView, animated: false)
                       }
//                       else if sender.tag==1{
//                          let myView = self.storyboard?.instantiateViewController(withIdentifier: "WeeklyStatisticsVC") as! WeeklyStatisticsVC
//                          self.navigationController?.pushViewController(myView, animated: false)
//                       }
                       else if sender.tag==3{
                           let myView = self.storyboard?.instantiateViewController(withIdentifier: "GoalViewController") as! GoalViewController
                           self.navigationController?.pushViewController(myView, animated: false)
                       }
                       else if sender.tag==2{
                           let myView = self.storyboard?.instantiateViewController(withIdentifier: "ChartScreen") as! ChartScreen
                           self.navigationController?.pushViewController(myView, animated: false)
                       }
        
    }
    
    @IBAction func backbtn(_ sender: Any) {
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
extension WeeklyStatisticsVC : UIScrollViewDelegate{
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


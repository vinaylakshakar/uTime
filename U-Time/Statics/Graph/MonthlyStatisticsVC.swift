//
//  MonthlyStatisticsVC.swift
//  U-Time
//
//  Created by Silstone on 25/06/20.
//  Copyright © 2020 Silstone Group. All rights reserved.
//

import UIKit
import Charts
import Alamofire
import SDWebImage
import iProgressHUD

class MonthlyStatisticsVC: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var heightconstraint: NSLayoutConstraint!
    @IBOutlet weak var weeklychart: UICollectionView!
    @IBOutlet weak var monthlychart: UICollectionView!
    //@IBOutlet weak var pieview: PieChartView!
    @IBOutlet weak var roundView: UIView!
    var selectedIndexPath: IndexPath?
    
    var teach = ["Cook","Meditation","Fashion","Fashion","Meditation"]
    var abc = [UIColor.init(red: 249.0/255.0, green: 193.0/255.0, blue: 128.0/255.0, alpha: 1.0),UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0),UIColor.init(red: 158.0/255.0, green: 228.0/255.0, blue: 147.0/255.0, alpha: 1.0),UIColor.init(red: 249.0/255.0, green: 193.0/255.0, blue: 128.0/255.0, alpha: 1.0),UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0)]
    var viewlbl = ["1:30","1:10","1:05","0.30","0.15"]
    
    @IBOutlet weak var blueViewHeight: NSLayoutConstraint!
    @IBOutlet weak var viewHeight: NSLayoutConstraint!
    
    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    var monthly = ["JAN","FEB","MAR","APR","MAY","JUNE","JULY","AUG","SEP","OCT","NOV","DEC"]
    
    @IBOutlet weak var titleNavigationLable: UILabel!
    
    @IBOutlet weak var graphCollection: UICollectionView!
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var CategoryArray = [NSDictionary]()
    var CategoryCount = [NSString]()
    var indexValue = 0
    @IBOutlet weak var todayDateLable: UILabel!
    @IBOutlet weak var totalUtimeHour: UILabel!
    @IBOutlet weak var TotalHour: UILabel!
    @IBOutlet weak var TotalAvgTimeSpent: UILabel!
    
    @IBOutlet weak var topActivitySpent: UILabel!
    @IBOutlet weak var TopActivityName: UILabel!
    @IBOutlet weak var TopActivityHourMonthly: UILabel!
    @IBOutlet weak var pieview: PieChartView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //setupPieChart()
        //vinay here-
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        roundView.clipsToBounds = true
        roundView.layer.cornerRadius = 30
        roundView.layer.maskedCorners = [.layerMinXMaxYCorner]
        //self.graphCollection.register(StatisticsCVCell.self, forCellWithReuseIdentifier: "StatisticsCVCell")
        graphCollection.register(UINib(nibName: "StatisticsCVCell", bundle: nil), forCellWithReuseIdentifier: "StatisticsCVCell")
        let date = Date() // gets current date
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: date) // gets current year (i.e. 2017)
        let currentMonth = calendar.component(.month, from: date)
        indexValue = currentMonth-1
        GetUserStatics(month: currentMonth-1, year: currentYear)
        todayDateLable.text = self.convertDateToStr(date: NSDate())
    }
    
    override func viewDidAppear(_ animated: Bool) {
//        let width:CGFloat = 72.0;
//        heightconstraint.constant = width * CGFloat(teach.count)
//        //vinay here-
//        blueViewHeight.constant = heightconstraint.constant + 120
//        viewHeight.constant = 642 + heightconstraint.constant
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func convertDateToStr(date:NSDate) -> String {
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        let myString = formatter.string(from: Date()) // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "MMM, yyyy"
        // again convert your date to string
        let myStringafd = formatter.string(from: yourDate!)

        return myStringafd
    }
    
    func setLayout(dataDict:NSDictionary) {
//        self.DateLable.text = dataDict["Date"] as? String
//        self.TotalHourLabel.text = "TOTAL yoÜ: \(String(describing: dataDict["TotalHour"]!)) Hours"
//        self.CategoryArray = dataDict["CategoryArray"] as! [NSDictionary]
//        self.categoryTable.reloadData()
//        self.viewDidAppear(false)
//        setupPieChart()
       
        let TotalHourDouble = Double("\(String(describing: dataDict["TotalHour"]!))")
        let TotalHourStr = String(format: "%.1f", TotalHourDouble ?? 0)
        self.TotalHour.text = TotalHourStr
        self.totalUtimeHour.text = "TOTAL you time: \(TotalHourStr) Hours"
        let TopActivityDouble = Double("\(String(describing: dataDict["TopActivityHourMonthly"]!))")
        let TopActivityStr = String(format: "%.1f", TopActivityDouble ?? 0)
        self.TopActivityHourMonthly.text =  TopActivityStr
        self.TopActivityName.text = dataDict["TopActivityName"] as? String
        setAvgSpent(dataDict: dataDict)
        setTopActivity(dataDict: dataDict)
        
        self.CategoryArray = dataDict["CategoryArray"] as! [NSDictionary]
        print(CategoryArray)
        setupPieChart()
        //self.graphCollection.reloadData()
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0, execute: {
//           self.graphCollection.reloadData()
//        })
//
        
    }
    
        func setupPieChart() {
            pieview.chartDescription?.enabled = false
            pieview.drawHoleEnabled = false
            pieview.rotationAngle = 0
            //pieView.rotationEnabled = false
            pieview.isUserInteractionEnabled = false
            
            //pieView.legend.enabled = false
            
            var entries: [PieChartDataEntry] = Array()
            var colorArray = [UIColor]()
            
            for Dict in CategoryArray {
                let HourValue = (Dict["Hours"] as! NSString).floatValue
                let colorName = Dict["CategoryName"] as! String
                entries.append(PieChartDataEntry(value: Double(HourValue), label: ""))
                colorArray.append(UIColor.init(named: colorName)!)
                
            }
            
            
    //        entries.append(PieChartDataEntry(value: 40.0, label: ""))
    //        entries.append(PieChartDataEntry(value: 20.0, label: ""))
    //        entries.append(PieChartDataEntry(value: 90.0, label: ""))
            
            let dataSet = PieChartDataSet(entries: entries, label: "")
            
            
    //        let c1 = UIColor.init(named: "Exercise")
    //        let c2 = UIColor.init(named: "Exercise")
    //        let c3 = UIColor.init(named: "Exercise")
        
    //        dataSet.colors = [c1!, c2!, c3!]
            dataSet.colors = colorArray
            dataSet.drawValuesEnabled = false
            
            pieview.data = PieChartData(dataSet: dataSet)
        }
    
   func setAvgSpent(dataDict:NSDictionary) {
       
    //For Total Activity-
//       3X WEEK
//       02 HRS/DAY
    let WeeklyDouble = Double("\(String(describing: dataDict["AvgDaySpentWeekly"]!))")
    let AvgDaySpentWeeklyStr = String(format: "%.1f", WeeklyDouble ?? 0)
    
    let DailyDouble = Double("\(String(describing: dataDict["AvgTimeSpentDaily"]!))")
    let DailyDoubleStr = String(format: "%.1f", DailyDouble ?? 0)
    
    let string = "\(AvgDaySpentWeeklyStr)X WEEK\n \(DailyDoubleStr) HRS/DAY"
    self.TotalAvgTimeSpent.text = string
       
   }
    
    func setTopActivity(dataDict:NSDictionary) {
        
        //For Top Activity-
        //       3X WEEK
        //       02 HRS/DAY
        
        let WeeklyDouble = Double("\(String(describing: dataDict["AvgTopActivityDaySpentWeekly"]!))")
        let AvgDaySpentWeeklyStr = String(format: "%.1f", WeeklyDouble ?? 0)
        
        let DailyDouble = Double("\(String(describing: dataDict["AvgTopActivitySpentDaily"]!))")
        let DailyDoubleStr = String(format: "%.1f", DailyDouble ?? 0)
        
        let string = "\(AvgDaySpentWeeklyStr)X WEEK\n \(DailyDoubleStr) HRS/DAY"
        self.topActivitySpent.text = string
        
    }
    
    //MARK: API METHODS-
    func GetUserStatics(month:NSInteger,year:NSInteger) {
            view.showProgress()
            let header: HTTPHeaders = [
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
            let userid = UserDefaults.standard.string(forKey: kUserID)
        let monthStr = monthly[month]
        let yearStr = "\(year)"
        let param = "userId=\(userid!)&date=\(String(describing: monthStr)), \(String(describing: yearStr))&option=\("month")"
            
        todayDateLable.text = "\(String(describing: monthStr)), \(String(describing: yearStr))"
        print(param)
        
            netwoking.GetUserStatics(apiMethod: kSessions, parameters: param, headers: header) { (response) in
                
                self.view.dismissProgress()
                switch response.result {
                    
                case .success(_):
                    print(response.result.value as Any)
                    
                    if let dic =  response.result.value as? [String : Any]{
                        
                        print(dic)
                        
                        let Status = (dic["status"]) as! String
                        if (Status == "1") {
                             
                            let dataArray = dic["data"] as! [NSDictionary]
                            self.setLayout(dataDict: dataArray[0])
                            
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
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == monthlychart{
            return monthly.count
        }
        else if collectionView == graphCollection{
            print(CategoryArray.count)
        return CategoryArray.count
        }else{
            return teacher.count
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        

       if collectionView==monthlychart{
         let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellss", for: indexPath) as! CollectionViewCell
           cell.chartmonthlylbl.text = monthly[indexPath.row]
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
        
        if self.selectedIndexPath == indexPath{
            cell.chartmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
        }else if indexPath.row == indexValue && self.selectedIndexPath == nil{
            cell.chartmonthlylbl.textColor = UIColor.init(named: "scheduletimeColor")
        }else{
            cell.chartmonthlylbl.textColor = UIColor.init(named: "defaultColor")
            
        }
           return cell
       }else if collectionView==graphCollection {
           //let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "StatisticsCVCell", for: indexPath) as! StatisticsCVCell
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "StatisticsCVCell", for: indexPath) as! StatisticsCVCell
           
           let CategoryDict = CategoryArray[indexPath.row]
           let categoryName = CategoryDict["CategoryName"] as! String
        cell.meditationHeight.constant = 0
        cell.cookHeight.constant = 0
        cell.exerciseHeight.constant = 0
        cell.wellnessHeight.constant = 0
        cell.journalHeight.constant = 0
        cell.readHeight.constant = 0
        cell.musicHeight.constant = 0
        cell.artHeight.constant = 0
           
           print(indexPath.row)
           if categoryName == "Meditation" {
               cell.meditationHeight.constant = 70
            
            print(categoryName)
           }
           if categoryName == "Cook" {
               cell.cookHeight.constant = 70
           }
           if categoryName == "Exercise" {
               cell.exerciseHeight.constant = 70
            print(categoryName)
           }
           if categoryName == "Wellness" {
               cell.wellnessHeight.constant = 70
            print(categoryName)
           }
           if categoryName == "Journal" {
               cell.journalHeight.constant = 70
            print(categoryName)
           }
           if categoryName == "Read" {
               cell.readHeight.constant = 70
            print(categoryName)
           }
           if categoryName == "Music" {
               cell.musicHeight.constant = 70
            print(categoryName)
           }
           if categoryName == "Art" {
               cell.artHeight.constant = 70
            print(categoryName)
           }
           
           return cell
       }
       
         let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellss", for: indexPath) as! CollectionViewCell
          cell.chartlbl.text = teacher[indexPath.row]
        if indexPath.row == 0 {
            cell.chartlbl.textColor = UIColor.init(named: "scheduletimeColor")
        }
          cell.chartbtn.tag = indexPath.row
          cell.chartbtn.addTarget(self, action: #selector(addToCartActs), for: .touchUpInside)
           return cell

      
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
           //vinay here-
           self.selectedIndexPath = indexPath
           monthlychart.reloadData()
           let date = Date() // gets current date
           let calendar = Calendar.current
           let currentYear = calendar.component(.year, from: date)
           GetUserStatics(month: indexPath.row, year: currentYear)
       }
    
    func getCategoryHeight(CategoryDict:NSDictionary) -> CGFloat {
        
//        var HourValue = (CategoryDict["Hours"] as! NSString).floatValue
//        HourValue = HourValue*10
       let HourValue = 50
        return CGFloat(HourValue)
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
     
        return CGSize(width: 10, height: 205)
    }
    

    @objc func addToCartActs(sender: UIButton)
    {
//        if sender.tag==0{
//                                 let myView = self.storyboard?.instantiateViewController(withIdentifier: "MonthlyStatisticsVC") as! MonthlyStatisticsVC
//                                 self.navigationController?.pushViewController(myView, animated: false)
//                               }
        //                       else
        if sender.tag==1{
                                  let myView = self.storyboard?.instantiateViewController(withIdentifier: "WeeklyStatisticsVC") as! WeeklyStatisticsVC
                                  self.navigationController?.pushViewController(myView, animated: false)
                               }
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
extension MonthlyStatisticsVC : UIScrollViewDelegate{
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

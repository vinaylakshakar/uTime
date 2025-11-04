//
//  ChartScreen.swift
//  U-Time
//
//  Created by Silstone on 02/12/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Charts
import Alamofire
import SDWebImage
import iProgressHUD

class ChartScreen: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var heightconstraint: NSLayoutConstraint!
    @IBOutlet weak var weeklychart: UICollectionView!
    @IBOutlet weak var monthlychart: UICollectionView!
    @IBOutlet weak var pieview: PieChartView!
    @IBOutlet weak var roundView: UIView!
    var selectedIndexPath: IndexPath?
    
    //var teach = ["Cook","Meditation","Art","Exercise","Journal"]
    var abc = [UIColor.init(red: 249.0/255.0, green: 193.0/255.0, blue: 128.0/255.0, alpha: 1.0),UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0),UIColor.init(red: 158.0/255.0, green: 228.0/255.0, blue: 147.0/255.0, alpha: 1.0),UIColor.init(red: 249.0/255.0, green: 193.0/255.0, blue: 128.0/255.0, alpha: 1.0),UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0)]
    //var viewlbl = ["1:30","1:10","1:05","0.30","0.15"]
    
    @IBOutlet weak var blueViewHeight: NSLayoutConstraint!
    @IBOutlet weak var viewHeight: NSLayoutConstraint!
    
    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    var monthly = ["MON","TUE","WED","THU","FRI","SAT","SUN"]
    
    @IBOutlet weak var titleNavigationLable: UILabel!
    var isForWeeklyStatics = false
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var CategoryArray = [NSDictionary]()
    @IBOutlet weak var categoryTable: UITableView!
    @IBOutlet weak var TotalHourLabel: UILabel!
    @IBOutlet weak var DateLable: UILabel!
    var dateArray = [NSDate]()
    var indexValue = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        if isForWeeklyStatics {
            monthly = ["M","T","W","T","F","S","S"]
        }
//        setupPieChart()
        dateArray = Date().daysOfWeek as [NSDate]
        let todayDate = self.convertDateToStr(date: NSDate())
        indexValue = getDayOfWeek(todayDate)!-2
        DateLable.text = todayDate
        print(indexValue)
        GetUserStatics(dateStr: todayDate)
        //vinay here-
        roundView.clipsToBounds = true
        roundView.layer.cornerRadius = 30
        roundView.layer.maskedCorners = [.layerMinXMaxYCorner]
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let width:CGFloat = 72.0;
        heightconstraint.constant = width * CGFloat(CategoryArray.count)
        //vinay here-
        blueViewHeight.constant = heightconstraint.constant + 120
        viewHeight.constant = 642 + heightconstraint.constant
    }
    
    func getDayOfWeek(_ today:String) -> Int? {
        let formatter  = DateFormatter()
        formatter.dateFormat = "dd MMM, yyyy"
        guard let todayDate = formatter.date(from: today) else { return nil }
        let myCalendar = Calendar(identifier: .gregorian)
        let weekDay = myCalendar.component(.weekday, from: todayDate)
        return weekDay
    }
    
    func convertDateToStr(date:NSDate) -> String {
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        let myString = formatter.string(from: date as Date) // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "dd MMM, yyyy"
        // again convert your date to string
        let myStringafd = formatter.string(from: yourDate!)

        return myStringafd
    }
    
    
    func setLayout(dataDict:NSDictionary) {
        self.DateLable.text = dataDict["Date"] as? String
        self.TotalHourLabel.text = "TOTAL you time: \(String(describing: dataDict["TotalHour"]!)) Hours"
        self.CategoryArray = dataDict["CategoryArray"] as! [NSDictionary]
        self.categoryTable.reloadData()
        self.viewDidAppear(false)
        setupPieChart()
        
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

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
   
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView==monthlychart{
        return monthly.count
        }else{
            return teacher.count
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellss", for: indexPath) as! CollectionViewCell
      
       if collectionView==monthlychart{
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
       }else{
          cell.chartlbl.text = teacher[indexPath.row]
        if indexPath.row == 2 {
            cell.chartlbl.textColor = UIColor.init(named: "scheduletimeColor")
        }
          cell.chartbtn.tag = indexPath.row
          cell.chartbtn.addTarget(self, action: #selector(addToCartActs), for: .touchUpInside)
           return cell
       }
      
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
      if collectionView==monthlychart{
        let width:CGFloat = UIScreen.main.bounds.width / 2.1
               return CGSize(width: width, height: width+125)
        }
      
        let width:CGFloat = UIScreen.main.bounds.width / 2.1
        return CGSize(width: width, height: width+125)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        //vinay here-
        self.selectedIndexPath = indexPath
        monthlychart.reloadData()
        let dateStr = convertDateToStr(date: dateArray[indexPath.row])
        print("dateStr",dateStr,dateArray[indexPath.row])
        DateLable.text = dateStr
        GetUserStatics(dateStr: dateStr)
    }
    
    func getAllWeekDates(day:String)->String{
        let dateInWeek = Date()//7th June 2017
        let calendar = Calendar.current
        let dayOfWeek = calendar.component(.weekday, from: dateInWeek)
        let weekdays = calendar.range(of: .weekday, in: .weekOfYear, for: dateInWeek)!
        let days = (weekdays.lowerBound ..< weekdays.upperBound)
            .compactMap { calendar.date(byAdding: .day, value: $0 - dayOfWeek, to: dateInWeek) }
        //["MON","TUE","WED","THU","FRI","SAT","SUN"]
        var date:NSInteger?
        if day=="MON" {
             date = calendar.component(.weekday, from: dateInWeek) - 1
        }
        if day=="TUE" {
             date = calendar.component(.weekday, from: dateInWeek) - 2
        }
        if day=="WED" {
             date = calendar.component(.weekday, from: dateInWeek) - 3
        }
        if day=="THU" {
            date = calendar.component(.weekday, from: dateInWeek) - 4
        }
        if day=="FRI" {
            date = calendar.component(.weekday, from: dateInWeek) - 5
        }
        if day=="SAT" {
            date = calendar.component(.weekday, from: dateInWeek) - 6
        }
        if day=="SUN" {
            date = calendar.component(.weekday, from: dateInWeek) - 7
        }
        print(date!)
        let dateStr = convertDateToStr(date: days[date!] as NSDate)
        return dateStr
    }
    
    //MARK: API METHODS-
    func GetUserStatics(dateStr:String) {
            view.showProgress()
            let header: HTTPHeaders = [
                "Authorization" : "application/json",
                "Content-Type" : "application/x-www-form-urlencoded"
            ]
            let userid = UserDefaults.standard.string(forKey: kUserID)
        let param = "userId=\(userid!)&date=\(dateStr)&option=\("day")"
            
        print("param",param)
        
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
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return CategoryArray.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
        cell.chartcolorview.translatesAutoresizingMaskIntoConstraints = false
        cell.chartcolorview.layoutIfNeeded()
        cell.chartcolorview.layer.cornerRadius = cell.chartcolorview.frame.height * 0.5
        cell.chartcolorview.layer.masksToBounds = true
        
        //cell.chartcolorview.backgroundColor = abc[indexPath.row]
        let CategoryDict = CategoryArray[indexPath.row]
        cell.chartnamelbl.text = CategoryDict["CategoryName"] as? String
        cell.charttimelbl.text = CategoryDict["Hours"] as? String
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
        else if sender.tag==1{
           let myView = self.storyboard?.instantiateViewController(withIdentifier: "WeeklyStatisticsVC") as! WeeklyStatisticsVC
           self.navigationController?.pushViewController(myView, animated: false)
        }
        else if sender.tag==3{
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "GoalViewController") as! GoalViewController
            self.navigationController?.pushViewController(myView, animated: false)
        }
//        else if sender.tag==2{
//            let myView = self.storyboard?.instantiateViewController(withIdentifier: "ChartScreen") as! ChartScreen
//            self.navigationController?.pushViewController(myView, animated: false)
//        }
        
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
extension ChartScreen : UIScrollViewDelegate{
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
extension Calendar {
    static let iso8601 = Calendar(identifier: .iso8601)
}
extension Date {
    var startOfWeek: Date {
        return Calendar.iso8601.date(from: Calendar.iso8601.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self))!
    }
    var daysOfWeek: [Date] {
        let startOfWeek = self.startOfWeek
        return (0...6).compactMap{ Calendar.current.date(byAdding: .day, value: $0, to: startOfWeek)}
    }
}

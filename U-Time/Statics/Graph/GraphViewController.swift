//
//  GraphViewController.swift
//  U-Time
//
//  Created by Silstone on 25/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Charts

class GraphViewController: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,ChartViewDelegate {

  

    
    @IBOutlet weak var graphchart: BarChartView!
    @IBOutlet weak var monthcollectionview: UICollectionView!
    @IBOutlet weak var weeklycollectionview: UICollectionView!
    
  var months: [String]!
    override func viewDidLoad() {
        super.viewDidLoad()

        graphchart.delegate = self
      months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
        let unitsSold = [20.0, 4.0, 6.0, 3.0, 12.0, 16.0, 4.0, 18.0, 2.0, 4.0, 5.0, 4.0]
    
      
    }
    
    
    var teacher = ["MONTH","WEEK","DAY","AWARDS"]
    var monthly = ["JAN","FEB","MAR","APR","MAY","JUNE","JULY","AUG","SEP","OCT","NOV","DEC"]
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView==monthcollectionview{
        return monthly.count
        }else{
            return teacher.count
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
      
       if collectionView==monthcollectionview{
           cell.graphmonthlylbl.text = monthly[indexPath.row]
           return cell
       }else{
          cell.graphweeklylbl.text = teacher[indexPath.row]
           return cell
       }
      
    }
        
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
      if collectionView==monthcollectionview{
        let width:CGFloat = UIScreen.main.bounds.width / 2.1
               return CGSize(width: width, height: width+125)
        }
      
        let width:CGFloat = UIScreen.main.bounds.width / 2.1
        return CGSize(width: width, height: width+125)
    }

}

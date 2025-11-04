//
//  Selected Apps.swift
//  U-Time
//
//  Created by Silstone on 09/12/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit

class Selected_Apps: UIViewController,UITableViewDelegate,UITableViewDataSource,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var searchicon: UIImageView!
    @IBOutlet weak var addbtn: UIButton!
    @IBOutlet weak var searchtextfield: UITextField!
    
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var crossbtn: UIButton!
    override func viewDidLoad() {
            super.viewDidLoad()

            addbtn.translatesAutoresizingMaskIntoConstraints = false
            addbtn.layoutIfNeeded()
            addbtn.layer.cornerRadius = addbtn.frame.height * 0.5
            addbtn.layer.masksToBounds = true
            
            let myColor = UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0)
            searchtextfield.layer.borderColor = myColor.cgColor
            searchtextfield.layer.borderWidth = 1.0
            searchtextfield.isHidden = true
            searchtextfield.translatesAutoresizingMaskIntoConstraints = false
            searchtextfield.layoutIfNeeded()
            searchtextfield.layer.cornerRadius = searchtextfield.frame.height * 0.5
            searchtextfield.layer.masksToBounds = true
            
            roundedview.clipsToBounds = true
            roundedview.layer.cornerRadius = 30
            roundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
            
            crossbtn.isHidden = true
            
            searchicon.isHidden = true
        }
        var teacher = ["app1","app2","app3","app4"]
        var suggestedname = ["Cook","Meditation","Fashion","Cook"]
        var teachername = ["Carb Manager","Senza","Headspace","Glo"]
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return teacher.count
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell
            cell.selectedappcollectionview.reloadData()
            cell.selectedlbl.text = suggestedname[indexPath.row]
            
            if let title = cell.selctedappbtn.titleLabel?.text, title != "" {

                let attributeString = NSMutableAttributedString(string: title)

                attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

                cell.selctedappbtn.titleLabel?.attributedText = attributeString
            }
            cell.selctedappbtn.addTarget(self, action: #selector(addToCartAct), for: .touchUpInside)
            return cell
        }
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 220.0;//Choose your custom row height
        }
        func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            return teacher.count
        }
        
        func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellu", for: indexPath) as! CollectionViewCell
            
            
            cell.selectedimageview.image = UIImage(named: teacher[indexPath.row])
            cell.selectedappnamelbl.text = teachername[indexPath.row]
            
            cell.selectedappbtn.translatesAutoresizingMaskIntoConstraints = false
            cell.selectedappbtn.layoutIfNeeded()
            cell.selectedappbtn.layer.cornerRadius = cell.selectedappbtn.frame.height * 0.25
            cell.selectedappbtn.layer.masksToBounds = true
            
          
            return(cell)
        }
     
        @objc func addToCartAct(sender: UIButton)
        {
            
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Applibrary") as! Applibrary
            self.navigationController?.pushViewController(myView, animated: true)
            
        }
    
        func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
            
            let width:CGFloat = UIScreen.main.bounds.width / 2.1
            return CGSize(width: width, height: width+125)
            
        }
        @IBAction func searchbtn(_ sender: Any) {
            searchtextfield.isHidden = false
            crossbtn.isHidden = false
            addbtn.isHidden = true
            searchicon.isHidden = false
        }
        
        
        @IBAction func crossbtnaction(_ sender: Any) {
            searchtextfield.isHidden = true
            crossbtn.isHidden = true
            addbtn.isHidden = false
            searchicon.isHidden = true
        }
        
        @IBAction func nextbtn(_ sender: Any) {
          let myView = self.storyboard?.instantiateViewController(withIdentifier: "ScheduleTiming") as! ScheduleTiming
            
          self.navigationController?.pushViewController(myView, animated: true)
            
        }
        
        @IBAction func backbtn(_ sender: Any) {
            self.navigationController?.popViewController(animated: true)
        }
    }


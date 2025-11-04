//
//  Category.swift
//  U-Time
//
//  Created by Silstone on 06/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import SDWebImage
import iProgressHUD
class Category: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout,TagListViewDelegate  {
    
    // MARK: - IBOutlets
    @IBOutlet weak var subcategoryview: TagListView!
    @IBOutlet weak var collectionview: UICollectionView!
    @IBOutlet weak var scrollviews: UIScrollView!
    @IBOutlet weak var backview: UIView!
    @IBOutlet weak var addbtn: UIButton!
    
    // MARK: - variables declaration
    var category = [NSDictionary]()
    var selectsubcat = Int()
    var selectedSubcategories = [Int]()
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var selectedIndexPath: IndexPath?
    @IBOutlet weak var navigationTitleVIew: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        //backview.layer.cornerRadius = 30; // this value vary as per your desire
        //backview.clipsToBounds = true;
        subcategoryview.delegate = self
       // subcategoryview.textFont = .systemFont(ofSize: 20)
        subcategoryview.textFont = UIFont(name: "Avenir-LT-Std-85-Heavy", size: 17.0) ?? UIFont.boldSystemFont(ofSize: 17)
        subcategoryview.frame = CGRect(x: 0, y: 0, width: self.view.frame.width, height: 37.0)
        subcategoryview.alignment = .left
        // it is also possible to add all tags in one go
        
        addbtn.translatesAutoresizingMaskIntoConstraints = false
        addbtn.layoutIfNeeded()
        addbtn.layer.cornerRadius = addbtn.frame.height * 0.5
        addbtn.layer.masksToBounds = true
        
        scrollviews.clipsToBounds = true
        scrollviews.layer.cornerRadius = 30
        scrollviews.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        if #available(iOS 11.0, *) {
            self.navigationController?.navigationBar.prefersLargeTitles = true
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        navigationItem.largeTitleDisplayMode = .never
        
        category = UserDefaults.standard.value(forKey: kcategory) as! [NSDictionary]
        //vinay here-
        
        if UserDefaults.standard.value(forKey: kSubcategories) != nil{
            
            selectedSubcategories = UserDefaults.standard.value(forKey: kSubcategories) as! [Int]
        }
        
        self.setLayout()
    }
    
    func setLayout()
    {
        let subcat = self.category[0]
        selectsubcat = 0
        let subcategorydata = subcat["SubCategory"] as! [NSDictionary]
        subcategoryview.removeAllTags()
        for subcategoryname in subcategorydata{
            
            let item = subcategoryname["SubCategoryName"] as! String
            let tagView = subcategoryview.addTag(item)
            tagView.textFont = UIFont(name: "Avenir-LT-Std-85-Heavy", size: 17.0) ?? UIFont.boldSystemFont(ofSize: 17)
             //tagView.isSelected = !tagView.isSelected
            //vinay here-
            let SubCategoryId = subcategoryname["SubCategoryId"] as! NSInteger
            if selectedSubcategories.contains(SubCategoryId) {
                tagView.isSelected = true
            } else {
                tagView.isSelected = false
            }
            //tagView.isSelected = false
        }
        
        collectionview.delegate = self
        collectionview.dataSource = self
        collectionview.reloadData()

    }
    
    override func viewWillAppear(_ animated: Bool) {
            }
    
     // MARK: - collectionView delegate and datasource
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return category.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
        
        let dataDict = self.category[indexPath.row]
        let imgUrl = URL(string:"\(dataDict["CategoryImage"]!)")
        
        cell.categorylbl.text = dataDict["CategoryName"] as? String
        cell.categoryimg.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: (dataDict["CategoryName"] as? String)!))
        cell.layer.cornerRadius = 18
        cell.layer.masksToBounds = true
  
        
        if self.selectedIndexPath == nil && indexPath.row == 0 {
            //cell.layer.borderWidth = 2.0
            //cell.layer.borderColor = UIColor.gray.cgColor
            cell.layer.backgroundColor = UIColor(red: 0.57, green: 0.86, blue: 0.90, alpha: 1.00).cgColor
        }
        else if self.selectedIndexPath == indexPath{
            cell.layer.backgroundColor = UIColor(red: 0.57, green: 0.86, blue: 0.90, alpha: 1.00).cgColor
        }else{
            cell.layer.backgroundColor = UIColor.white.cgColor
        }
        //vinay here-
//        let subcat = self.category[0]
//        let subcategorydata = subcat["SubCategory"] as! [NSDictionary]
//        subcategoryview.removeAllTags()
//        for subcategoryname in subcategorydata{
//            let item = subcategoryname["SubCategoryName"] as! String
//            subcategoryview.addTag(item)
//        }
        
        return(cell)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize{
//        let width:CGFloat = UIScreen.main.bounds.width / 2.37
//        print(width)
//        if category.count==1 {
//            return CGSize(width:158,height: 282)
//        }
//        return CGSize(width:width,height: width+140)
        return CGSize(width:158,height: 287)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        //vinay here-
        self.selectedIndexPath = indexPath
        
        let subcat = self.category[indexPath.row]
        selectsubcat = indexPath.row
        let subcategorydata = subcat["SubCategory"] as! [NSDictionary]
        subcategoryview.removeAllTags()
        for subcategoryname in subcategorydata{
            
            let item = subcategoryname["SubCategoryName"] as! String
            let tagView = subcategoryview.addTag(item)
            
            let SubCategoryId = subcategoryname["SubCategoryId"] as! NSInteger
            if selectedSubcategories.contains(SubCategoryId) {
                tagView.isSelected = true
            } else {
                tagView.isSelected = false
            }
//             tagView.isSelected = !tagView.isSelected
        }
        
        collectionView.reloadData()
    }
    
     // MARK: - collectionView delegate
    func tagPressed(_ title: String, tagView: TagView, sender: TagListView){
        print("Tag pressed: \(title), \(sender)")
        tagView.isSelected = !tagView.isSelected

        var subcateroryId = Int()
        let subcat = self.category[selectsubcat]
        let subcategorydata = subcat["SubCategory"] as! [NSDictionary]

        for subCategory in subcategorydata {
            let name = subCategory["SubCategoryName"] as! String
            if (name == title) {
                
                 subcateroryId = subCategory["SubCategoryId"] as! Int
            }
        }
        
        if selectedSubcategories.count > 0 {
            if selectedSubcategories.contains(subcateroryId) {
                let index =  selectedSubcategories.firstIndex(of: subcateroryId)
                selectedSubcategories.remove(at: index!)
            } else {
                self.selectedSubcategories.append(subcateroryId)
            }
        } else {
           self.selectedSubcategories.append(subcateroryId)
           
        }
 
    }
    
    func tagRemoveButtonPressed(_ title: String, tagView: TagView, sender: TagListView) {
        print("Tag Remove pressed: \(title), \(sender)")
        sender.removeTagView(tagView)
    }
    @IBAction func addCategoryBtn(_ sender: UIButton) {
        if selectedSubcategories.count>0 {
            UserDefaults.standard.set(selectedSubcategories, forKey: kSubcategories)
            UserDefaults.standard.synchronize()
        }
        self.navigationController?.popViewController(animated: false)
    }
    
    
    @IBAction func nextbtn(_ sender: Any) {
        
        if selectedSubcategories.count==0 {
            commonFunctions.ShowAlert(title: kAppName, message: "Please Select Sub Categories", in: self)
        } else {
            self.submitSubCategory()
        }
      
    }
    //MARK : Api methods-
    func submitSubCategory() {
        self.view.showProgress()
        let userid = UserDefaults.standard.string(forKey: kUserID)!
        let param = ["userid": userid,
                     "SubCategoryIds":selectedSubcategories] as [String : AnyObject]
        
        print(param)
        let parameters = param

        netwoking.submitsubcategorywithid(apiMethod: kLogin, params: parameters) { (response) in

            print(parameters)
            switch response.result {

            case .success(_):
                self.view.dismissProgress()
                print(response.result.value as Any)
                if let dic =  response.result.value as? [String : Any]{
                    print(dic)
                    self.CheckFromDashboard()
                }  else {

                }
                case .failure(let error):
                print(error)
                break
            }
        }
    }
    
    func CheckFromDashboard() {
        var isDashboardVC = false
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: Dashboard.self) {
                isDashboardVC = true
                break
            }
        }
        if isDashboardVC {
//             let myView = self.storyboard?.instantiateViewController(withIdentifier: "Practise") as! Practise
//            self.navigationController?.popToViewController(myView, animated: true)
            let viewControllers: [UIViewController] = self.navigationController!.viewControllers as [UIViewController]
            self.navigationController!.popToViewController(viewControllers[viewControllers.count - 3], animated: true)
        }else{
          let myView = self.storyboard?.instantiateViewController(withIdentifier: "Schedule") as! Schedule
          self.navigationController?.pushViewController(myView, animated: true)
        }
    }
    
    
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}

//MARK: - UIScrollViewDelegate -
extension Category : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        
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


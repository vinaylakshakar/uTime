
//
//  HomeView.swift
//  U-Time
//
//  Created by Silstone Group on 04/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import SDWebImage
import iProgressHUD

class HomeView: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    
    @IBOutlet weak var constantCollectionViewHeight: NSLayoutConstraint!
    @IBOutlet weak var collectionviewss: UICollectionView!
    @IBOutlet weak var viewheightconstraint: NSLayoutConstraint!
    @IBOutlet weak var searchtxtfield: UITextField!
    
    @IBOutlet weak var searchviewheight: NSLayoutConstraint!
    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var tellusaboutlbl: UILabel!
    
    @IBOutlet weak var CollectionViewTopConstraint: NSLayoutConstraint!
    
    // @IBOutlet weak var headerlbl: UILabel!
    var selectedSubcategories = [Int]()
    var item = Int()
    var categoryname = [String]()
    var selectedcategory = [String]()
    var categoryid = [Int]()
    var subcategoryid = [Int]()
    var subcategories = [String]()
    var subcategoriesid = [Int]()
    var subcategoriesnameid = [Int]()
    var SubcatDictid = [String:[Int]]()
   // var hideshow = [Bool]()
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var catSubcatDict = [NSDictionary]()
    var selectedCatSubCat = [NSDictionary]()
    var abc = [NSDictionary]()
    var subcatnamewithid = [String:Int]()
    var allDicts = [[String: Int]]()
    var subcateroryId = Int()
    //vinay here-
    var filtered = [String]()
    var searchActive : Bool = false
    var SearchArr = [String]()
    @IBOutlet weak var navigationTitleVIew: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        
        scrollview.layer.cornerRadius = 30; // this value vary as per your desire
        scrollview.clipsToBounds = true;
        
        searchtxtfield.layer.cornerRadius = 10; // this value vary as per your desire
        searchtxtfield.clipsToBounds = true;
        
        if #available(iOS 11.0, *) {
            scrollview.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        
        self.collectionviewss.reloadData()
        searchtxtfield.attributedPlaceholder = NSAttributedString(string: "Search",
                                                                  attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
        searchtxtfield.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
        self.navigationController?.navigationBar.prefersLargeTitles = true
        
        //vinay here-
        searchtxtfield.addTarget(self, action: #selector(HomeView.textFieldDidChange(_:)),
        for: UIControl.Event.editingChanged)
        
        GetAllCategories()
    }
    
    //vinay here-
    @objc func textFieldDidChange(_ textField: UITextField) {

     // filter tableViewData with textField.text
       print("categoryname",categoryname)

        let searchText  = textField.text
        filtered = self.SearchArr.filter{$0.contains("\(searchText ?? "")")}
        if(filtered.count == 0 && !(searchText != "")){
            searchActive = false;
            categoryname = self.SearchArr
        } else {
            searchActive = true;
            categoryname = filtered
        }
        
        print(categoryname)
        self.catSubcatDict.removeAll()
        for category in self.abc{
            let categoryname1 = category["CategoryName"] as! String
            let selectedcategory1 = category["CategoryImage"] as! String
            
            if self.categoryname.contains(categoryname1) {
               self.selectedcategory.append(selectedcategory1)
               self.catSubcatDict.append(category)
            }
            
            print(self.categoryname)
            //                        print(self.selectedcategory)
            //                        print(self.categoryid)
        }
        collectionviewss.reloadData()
        self.getCollectionViewContentHeight()
       

    }
    func GetAllCategories() {
        
        view.showProgress()
        let header: HTTPHeaders = [
            
            "Authorization" : "application/json",
            "Content-Type" : "application/x-www-form-urlencoded"
        ]
        netwoking.AllcategoryGetApi(apiMethod: kSessions, parameters: "", headers: header) { (response) in
            self.view.dismissProgress()
            switch response.result {
                
            case .success(_):
                print(response.result.value as Any)
                
                if let dic =  response.result.value as? [String : Any]{
                    
                    print(dic)
                    let data = dic["data"] as! [NSDictionary]
                    self.abc = data
                    
                    print(data)
                    for category in data{
                        let categoryname = category["CategoryName"] as! String
                        let selectedcategory = category["CategoryImage"] as! String
                        //                       let catgoryid = category["CategoryId"] as! Int
                        self.categoryname.append(categoryname)
                        self.selectedcategory.append(selectedcategory)
                        //                        self.categoryid.append(catgoryid)
                        //                        print(self.selectedcategory)
                        //                        print(self.categoryid)
                        //                        let subcategorydata = category["SubCategory"] as! [NSDictionary]
                        //                        self.subcategories.removeAll()
                        //                        self.subcategoriesid.removeAll()
                        //                        for subcategoryname in subcategorydata{
                        //
                        //                            let subcategories = subcategoryname["SubCategoryName"] as! String
                        //                            let subcategoriesid = subcategoryname["SubCategoryId"] as! Int
                        //
                        //
                        //                          self.subcatnamewithid.updateValue(subcategoriesid, forKey: subcategories)
                        //
                        //                        }
                        //                       print(subcategorydata)
                        self.catSubcatDict.append(category)
                        print(self.categoryname)
                        //                        print(self.selectedcategory)
                        //                        print(self.categoryid)
                    }
                    self.SearchArr = self.categoryname
                    print(self.catSubcatDict)
                    self.collectionviewss.reloadData()
                    self.getCollectionViewContentHeight()
                }  else {
                    
                    
                }
                
                
            case .failure(let error):
                print(error)
                
                break
            }
        }
    }
    
    func getCollectionViewContentHeight() {
        let height:CGFloat = collectionviewss.collectionViewLayout.collectionViewContentSize.height
        constantCollectionViewHeight.constant = height
        print(constantCollectionViewHeight.constant)
        
        //vinay here-
//        for i in 0...categoryname.count - 1 {
//            self.hideshow.append(true)
//        }
        //        let width:CGFloat = (UIScreen.main.bounds.width / 2.36) + 169;
        // constantCollectionViewHeight.constant = width * CGFloat(selectedcategory.count)
        
        if UIScreen.main.nativeBounds.height<2436 {
            viewheightconstraint.constant = height + 430;
        } else {
            viewheightconstraint.constant = height + 420;
        }
        
        
    }
    //MARK:scroll View Did Scroll
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        print(scrollView.contentOffset.y)
//
//    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.categoryname.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
        
        cell.coloredchangetickimagebtn.translatesAutoresizingMaskIntoConstraints = false
        cell.coloredchangetickimagebtn.layoutIfNeeded()
        cell.coloredchangetickimagebtn.layer.cornerRadius = cell.coloredchangetickimagebtn.frame.height * 0.5
        cell.coloredchangetickimagebtn.layer.masksToBounds = true
        
        cell.tickimage.translatesAutoresizingMaskIntoConstraints = false
        cell.tickimage.layoutIfNeeded()
        cell.tickimage.layer.cornerRadius = cell.tickimage.frame.height * 0.5
        cell.tickimage.layer.masksToBounds = true
        //vinay here-
        let selectedSubCat = self.catSubcatDict[indexPath.row]
        if selectedCatSubCat.contains(selectedSubCat) {
            cell.coloredchangetickimagebtn.isHidden = false
        }else{
            
            cell.coloredchangetickimagebtn.isHidden = true
        }
        
        
        
       // cell.coloredchangetickimagebtn.isHidden = hideshow[indexPath.row]
        //        cell.imageview.image = UIImage(named: teacher[indexPath.row])
        cell.homelbl.text = categoryname[indexPath.row]
        
        let imgUrl = URL(string:"\(selectedcategory[indexPath.row])")
        
        
        cell.imageview.sd_setImage(with: imgUrl, placeholderImage:UIImage(named: categoryname[indexPath.row]))
        
        return(cell)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        subcateroryId = indexPath.row
//        if hideshow[indexPath.row] == true {
//            hideshow[indexPath.row] = false
//            let selectedSubCat = self.catSubcatDict[indexPath.row]
//
//            subcateroryId = indexPath.row
//
//            selectedCatSubCat.append(selectedSubCat)
//
//            UserDefaults.standard.set(selectedcategory[indexPath.row], forKey:kcategoryimg)
//            UserDefaults.standard.synchronize()
//
//        } else {
//            hideshow[indexPath.row] = true
//            let fileterArray = (selectedCatSubCat as NSArray)
//
//            let fileArray = fileterArray.value(forKey: "CategoryName")
//            let indexofDict = (fileArray as AnyObject).index(of: categoryname[indexPath.row])
//            selectedCatSubCat.remove(at: indexofDict)
//            print(selectedCatSubCat)
//        }
        print(selectedCatSubCat)
        
        let selectedSubCat = self.catSubcatDict[indexPath.row]
        if selectedCatSubCat.contains(selectedSubCat) {
            let fileterArray = (selectedCatSubCat as NSArray)
            
            let fileArray = fileterArray.value(forKey: "CategoryName")
            let indexofDict = (fileArray as AnyObject).index(of: categoryname[indexPath.row])
            selectedCatSubCat.remove(at: indexofDict)
            print(selectedCatSubCat)
        }else{
            
            subcateroryId = indexPath.row
            
            selectedCatSubCat.append(selectedSubCat)
            
            UserDefaults.standard.set(selectedcategory[indexPath.row], forKey:kcategoryimg)
            UserDefaults.standard.synchronize()
        }
        
        
        
        
        self.collectionviewss.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {

        if UIScreen.main.nativeBounds.height == 2688{
            
            let width:CGFloat = UIScreen.main.bounds.width / 2.36
            print(width)
            return CGSize(width: width+3, height: width+135)
        }
        let width:CGFloat = UIScreen.main.bounds.width / 2.36
        print(width)
        return CGSize(width: width, height: width+125)
    }
    
    @IBAction func nextbtn(_ sender: Any) {
        print(subcategoryid)
        
        if (selectedCatSubCat.count==0) {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Plase Select Your interests.", in: self)
        } else
        {
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "Category") as! Category
            UserDefaults.standard.set(selectedCatSubCat, forKey: kcategory)
            UserDefaults.standard.synchronize()
            self.navigationController?.pushViewController(myView, animated: true)
        }

        
    }
    
}

//MARK: - UIScrollViewDelegate -
extension HomeView : UIScrollViewDelegate{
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

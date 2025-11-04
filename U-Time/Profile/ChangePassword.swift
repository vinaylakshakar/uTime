//
//  ChangePassword.swift
//  U-Time
//
//  Created by Silstone on 25/11/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import MapKit
import CoreLocation
import Alamofire
import iProgressHUD
class ChangePassword: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout, CLLocationManagerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate,TagListViewDelegate {

    
    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var profileimg: UIImageView!
    @IBOutlet weak var oldpassword: UITextField!
    @IBOutlet weak var newpassword: UITextField!
    @IBOutlet weak var confirmpassword: UITextField!
    @IBOutlet weak var searchtextfield: UITextField!
    @IBOutlet weak var userprofile: UITextField!
    @IBOutlet weak var emailprofile: UITextField!
    @IBOutlet weak var birthdayprofile: UITextField!
    @IBOutlet weak var genderprofile: UITextField!
    @IBOutlet weak var locationprofile: UITextField!
    @IBOutlet weak var genderlbl: UILabel!
    @IBOutlet weak var datepickerview: UIView!
    @IBOutlet weak var datepicker: UIDatePicker!
    @IBOutlet weak var backgroundview: UIView!
    @IBOutlet weak var datepickerbottomview: NSLayoutConstraint!
    @IBOutlet weak var collectionviewss: UICollectionView!
    @IBOutlet weak var subcategoryview: TagListView!
    var category = [NSDictionary]()
    var subcat = [String]()
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var imageData:NSData!
    var lat = "0.0"
    var long = "0.0"
    var categoryisselected = Int()
    var selectedcategory = [String]()
    var subcategoryid = 0
    var subcategories = [String]()
    var hideshow = [Bool]()
    var selectsubcat = Int()
    var selectedSubcategories = [Int]()
    var selectedsubcat = [String:[AnyObject]]()
    //vinay here-
    var filtered = [NSDictionary]()
    var searchActive : Bool = false
    var SearchArr = [NSDictionary]()
    @IBOutlet weak var navigationTitleVIew: UIView!
    var selectedIndexPath: IndexPath?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setLayout()
        selectsubcat = 0
        searchtextfield.addTarget(self, action: #selector(ChangePassword.textFieldDidChange(_:)),
        for: UIControl.Event.editingChanged)
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {

     // filter tableViewData with textField.text
       print("category",self.category)

        let searchText  = textField.text
        filtered = self.SearchArr.filter({
        let string = $0["CategoryName"] as! String

        return string.hasPrefix(searchText ?? "")
        })
        if(filtered.count == 0 && !(searchText != "")){
            searchActive = false;
            self.category = self.SearchArr
        } else {
            searchActive = true;
            self.category = filtered
        }
        
        print(self.category)
        collectionviewss.reloadData()
       

    }
    func setLayout() {
         iProgressHUD.sharedInstance().attachProgress(toView: self.view)
               subcategoryview.delegate = self
               subcategoryview.textFont = .systemFont(ofSize: 20)
               subcategoryview.frame = CGRect(x: 0, y: 0, width: self.view.frame.width, height: 37.0)
               subcategoryview.alignment = .left
               
               backgroundview.isHidden = true
               
               datepickerview.isHidden = true
               self.datepickerbottomview.constant = -250
               
               scrollview.clipsToBounds = true
               scrollview.layer.cornerRadius = 30
               scrollview.layer.maskedCorners = [.layerMaxXMaxYCorner,.layerMinXMaxYCorner]
               
               manager.delegate = self
               manager.desiredAccuracy = kCLLocationAccuracyBest
               manager.requestWhenInUseAuthorization()
               manager.startUpdatingLocation()
               
               if #available(iOS 11.0, *) {
                   scrollview.contentInsetAdjustmentBehavior = .never
               } else {
                   automaticallyAdjustsScrollViewInsets = false
               }
               
               oldpassword.attributedPlaceholder = NSAttributedString(string: "Old Password",
                                                                      attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               newpassword.attributedPlaceholder = NSAttributedString(string: "New Password",
                                                                      attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               confirmpassword.attributedPlaceholder = NSAttributedString(string: "Confirm New Password",
                                                                          attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               searchtextfield.attributedPlaceholder = NSAttributedString(string: "Search",
                                                                          attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               userprofile.attributedPlaceholder = NSAttributedString(string: "Username",
                                                                      attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               emailprofile.attributedPlaceholder = NSAttributedString(string: "Email",
                                                                       attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               birthdayprofile.attributedPlaceholder = NSAttributedString(string: "Birthday",
                                                                          attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               genderprofile.attributedPlaceholder = NSAttributedString(string: "Gender",
                                                                        attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               locationprofile.attributedPlaceholder = NSAttributedString(string: "Location",
                                                                          attributes: [NSAttributedString.Key.foregroundColor: UIColor.black])
               oldpassword.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               newpassword.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               confirmpassword.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               searchtextfield.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               userprofile.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               emailprofile.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               birthdayprofile.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               genderprofile.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               locationprofile.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
               
               let imgurl = UserDefaults.standard.string(forKey: kimgUrl)
               print(imgurl as Any)
               if imgurl is NSNull{
                   
                   let imgUrl = URL(string: "" )
                   self.profileimg.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: "user"))
               } else if  imgurl != nil{
                   let imgUrl = URL(string:"\(imgurl!)")
                   let decoded  = UserDefaults.standard.object(forKey: kUserdata)
                   let decodedTeams = NSKeyedUnarchiver.unarchiveObject(with: decoded as! Data)
                   print(decodedTeams as! NSDictionary)
                   if let dic =  decodedTeams as? [String : Any]{
                       print(dic)
                       emailprofile.text = "\(dic["UserName"]!)"
                       userprofile.text = "\(dic["Name"]!)"
                       birthdayprofile.text = "\(dic["Dob"]!)"
                       genderprofile.text = "\(dic["Gender"]!)"
                       lat = "\(dic["Latitude"]!)"
                       print(lat)
                       long = "\(dic["Longitude"]!)"
                   }
                   
                   self.profileimg.sd_setImage(with: imgUrl, placeholderImage: UIImage(named: "user"))
                   
               }
               
               Category()
    }
    
    func Category() {
        view.showProgress()
        let header: HTTPHeaders = [
            "Authorization" : "application/json",
            "Content-Type" : "application/x-www-form-urlencoded"
        ]
        netwoking.categoryGetApi(apiMethod: kSessions, parameters: "", headers: header) { (response) in
            
            self.view.dismissProgress()
            switch response.result {
                
            case .success(_):
                print(response.result.value as Any)
                
                if let dic =  response.result.value as? [String : Any]{
                    
                    print(dic)
                    self.category = dic["data"] as! [NSDictionary]
                    for categories in self.category{
                        
                    let subcategorydata = categories["SubCategory"] as! [NSDictionary]
                    
                    
                    for subcategoryname in subcategorydata{
                        
                        let subcategories = subcategoryname["SubCategoryName"] as! String
                        let subcategoriesid = subcategoryname["SubCategoryId"] as! Int
                        
                        if "\(subcategoryname["IsSelected"] ?? "")" == "\(1)" {
                        self.selectedSubcategories.append(subcategoriesid)
                        } else if "\(subcategoryname["IsSelected"] ?? "")" == "\(0)"{
                            
                        }
                        
                    }
                    
                    self.SearchArr = self.category
                    
                        
                }
                  
                    
                   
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
        
        for i in 0...category.count - 1 {
            
            let datakjhjk = self.category[i]
            if "\(datakjhjk["IsSelected"] ?? "")" == "\(1)"{
                //hideshow[indexPath.row] = false
                self.hideshow.append(false)
               
            } else if "\(datakjhjk["IsSelected"] ?? "")" == "\(0)"{
               // hideshow[indexPath.row] = true
                self.hideshow.append(true)
               
            }
            
                   let subcat = self.category[subcategoryid]
                    let subcategorydata = subcat["SubCategory"] as! [NSDictionary]
                    subcategoryview.removeAllTags()
                    for subcategoryname in subcategorydata{
            
                        let item = subcategoryname["SubCategoryName"] as! String
                        
                        if "\(subcategoryname["IsSelected"] ?? "")" == "\(1)" {
                        let tagView = subcategoryview.addTag(item)
                        tagView.isSelected = true
                        } else if "\(subcategoryname["IsSelected"] ?? "")" == "\(0)"{
                            let tagView = subcategoryview.addTag(item)
                            tagView.isSelected = false
                        }
                    }
        }
        
        
    }
    var teacher = ["homecook","homecook","homecook","Layer 4","homecook","Layer 4","Layer 4","homecook","Layer 4","homecook","Layer 4","homecook","Layer 4","homecook","Layer 4","homecook","Layer 4","Layer 4","homecook","Layer 4","homecook","Layer 4"]
    var teachername = ["Cook","Cook","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation","Cook","Meditation"]
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.category.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cells", for: indexPath) as! CollectionViewCell
 //       let subcat = self.category[subcategoryid]
//        let subcategorydata = subcat["SubCategory"] as! [NSDictionary]
//        subcategoryview.removeAllTags()
//        for subcategoryname in subcategorydata{
//
//            let item = subcategoryname["SubCategoryName"] as! String
//            subcategoryview.addTag(item)
//            if subcategoryname[""]
//            let tagView = subcategoryview.addTag(item)
//            tagView.tagBackgroundColor = .red
//        }
        cell.chngepassbtn.translatesAutoresizingMaskIntoConstraints = false
        cell.chngepassbtn.layoutIfNeeded()
        cell.chngepassbtn.layer.cornerRadius = cell.chngepassbtn.frame.height * 0.5
        cell.chngepassbtn.layer.masksToBounds = true
        
        cell.changepasschngecolor.translatesAutoresizingMaskIntoConstraints = false
        cell.changepasschngecolor.layoutIfNeeded()
        cell.changepasschngecolor.layer.cornerRadius = cell.chngepassbtn.frame.height * 0.5
        cell.changepasschngecolor.layer.masksToBounds = true
        
        //cell.changepasschngecolor.isHidden = hideshow[indexPath.row]
        //vinay here-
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
        
        let datakjhjk = self.category[indexPath.row]
        let imgUrl = URL(string:"\(datakjhjk["CategoryImage"]!)")
        cell.chngepasslbl.text = datakjhjk["CategoryName"] as? String
        cell.chngepassimgview.sd_setImage(with: imgUrl, placeholderImage:UIImage(named: cell.chngepasslbl.text!))
        return(cell)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        //vinay here-
        self.selectedIndexPath = indexPath
        
        if hideshow[indexPath.row] == true {
            
            hideshow[indexPath.row] = false
        } else {
            hideshow[indexPath.row] = true
           
        }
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
            
            
//            if "\(subcategoryname["IsSelected"] ?? "")" == "\(1)" {
//            let tagView = subcategoryview.addTag(item)
//            tagView.isSelected = true
//
//
//            } else if "\(subcategoryname["IsSelected"] ?? "")" == "\(0)"{
//
//                let tagView = subcategoryview.addTag(item)
//                tagView.isSelected = false
////                tagView.tagBackgroundColor = UIColor.init(red: 146.0/255.0, green: 220.0/255.0, blue: 229.0/255.0, alpha: 1.0)
//            }
            
            self.collectionviewss.reloadData()
            
        }
        //self.collectionviewss.reloadData()
     
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
//        let width:CGFloat = UIScreen.main.bounds.width / 2.1
//        return CGSize(width: width, height: width+125)
        return CGSize(width:158,height: 287)
    }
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
        
        print(self.selectedSubcategories)
        
    }
    
    func tagRemoveButtonPressed(_ title: String, tagView: TagView, sender: TagListView) {
        print("Tag Remove pressed: \(title), \(sender)")
        sender.removeTagView(tagView)
    }
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func camerabtn(_ sender: Any) {
        loadImage()
    }
    func loadImage() {
        
        let actionsheet = UIAlertController(title: nil, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        
        actionsheet.addAction(UIAlertAction(title: "Take a Photo", style: UIAlertAction.Style.default, handler: { (action) -> Void in
            self.openCamera()
            
        }))
        
        actionsheet.addAction(UIAlertAction(title: "Choose Exisiting Photo", style: UIAlertAction.Style.default, handler: { (action) -> Void in
            self.openGallery()
            
        }))
        actionsheet.addAction(UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel, handler: { (action) -> Void in
            
        }))
        
        if let popoverPresentationController = actionsheet.popoverPresentationController {
            popoverPresentationController.sourceView = self.view
            popoverPresentationController.sourceRect = CGRect(x:0, y: UIScreen.main.bounds.height/2.0, width: UIScreen.main.bounds.width, height: 20)
        }
        self.present(actionsheet, animated: true, completion: nil)
    }
    
    
    func openGallery() {
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.photoLibrary){
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
            //  imagePicker.mediaTypes = ["public.image", "public.movie"]
            self.present(imagePicker, animated: true, completion: nil)
        }
        else {
            let alert  = UIAlertController(title: "Warning", message: "You don't have perission to access gallery.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func openCamera() {
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.camera) {
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.allowsEditing = true
            //  imagePicker.mediaTypes = ["public.image", "public.movie"]
            self.present(imagePicker, animated: true, completion: nil)
        }
        else {
            let alert  = UIAlertController(title: "Warning", message: "You don't have camera", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let pickedImage = info[UIImagePickerController.InfoKey.editedImage] as? UIImage {
            //            self.isImagePicked =  true
            self.profileimg.image = pickedImage
        }
        
        if let pickedImage = info[UIImagePickerController.InfoKey.editedImage] as? UIImage {
            self.profileimg.image = pickedImage
            
            imageData = (pickedImage.jpegData(compressionQuality: 0.2) as! NSData)
            
        }
        
        //        btnAddPhoto.isHidden = true
        picker.dismiss(animated: true, completion: nil)
    }
    @IBAction func genderbtn(_ sender: Any) {
        let actionsheet = UIAlertController(title: nil, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        
        actionsheet.addAction(UIAlertAction(title: "Male", style: UIAlertAction.Style.default, handler: { (action) -> Void in
            self.genderprofile.text = "Male"
            
        }))
        
        actionsheet.addAction(UIAlertAction(title: "Female", style: UIAlertAction.Style.default, handler: { (action) -> Void in
            self.genderprofile.text = "Female"
            
        }))
        actionsheet.addAction(UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel, handler: { (action) -> Void in
            
        }))
        
        if let popoverPresentationController = actionsheet.popoverPresentationController {
            popoverPresentationController.sourceView = self.view
            popoverPresentationController.sourceRect = CGRect(x:0, y: UIScreen.main.bounds.height/2.0, width: UIScreen.main.bounds.width, height: 20)
        }
        self.present(actionsheet, animated: true, completion: nil)
    }
    
    let manager = CLLocationManager()
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        let location = locations[0]
        let span:MKCoordinateSpan = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        let myLocation:CLLocationCoordinate2D = CLLocationCoordinate2DMake(Double(lat)!,Double(long)!)
        print(location.coordinate.latitude)
        print(location.coordinate.longitude)
        print(Double(lat)!)
        let region:MKCoordinateRegion = MKCoordinateRegion(center: myLocation, span: span)
        print(location.altitude)
        print(location.speed)
        CLGeocoder().reverseGeocodeLocation(location) { (placemark, error) in
            if error != nil
            {
                print("THERE WAS AN ERROR")
            }
            else
            {
                if let place = placemark?[0]
                {
                    
                    if let checker = place.location
                    {
                        self.locationprofile.text = "\(place.locality!), \(place.country!)"
                        manager.stopUpdatingLocation()
                    }
                }
            }
        }
    }
    @IBAction func birthdaybtn(_ sender: Any) {
        datepickerview.isHidden = false
        datepicker.datePickerMode = .date
        
        UIView.animate(withDuration: 0.4, animations: {
            self.view.endEditing(true)
            
            self.datepickerbottomview.constant = 0
            self.backgroundview.isHidden = false
            self.view.layoutIfNeeded()
            
        }, completion: nil)
    }
    
    @IBAction func donebtn(_ sender: Any) {
        let dateformatter = DateFormatter()
        
        dateformatter.dateFormat = "MMMM dd, yyyy"
        let dateValue = dateformatter.string(from: datepicker.date)
        
        birthdayprofile.text = dateValue
        
        UIView.animate(withDuration: 0.4, animations: {
            self.view.endEditing(true)
            self.backgroundview.isHidden = true
            self.datepickerbottomview.constant = -250
            
            self.view.layoutIfNeeded()
            
        }, completion: nil)
    }
    @IBAction func nextbtn(_ sender: Any) {
        print(selectedSubcategories)
        selectedsubcat.updateValue(selectedSubcategories as [AnyObject], forKey: "subCategoryId")
        print(selectedsubcat)
        
        if self.newpassword.text != self.confirmpassword.text {
            self.commonFunctions.ShowAlertWithoutTittle(message: "New password and Confirm password should be same.", in: self)
        }else if self.oldpassword.text == "" && self.newpassword.text != "" {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Plase Enter Your Old Password.", in: self)
        }else if self.newpassword.text == "" && self.oldpassword.text != "" {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Plase Enter New Password.", in: self)
        }else{
            sendImgInMultipart()
        }
        
        
    }
    func sendImgInMultipart()  {
        self.view.showProgress()
        let decoded  = UserDefaults.standard.object(forKey: kUserdata)
        let decodedTeams = NSKeyedUnarchiver.unarchiveObject(with: decoded as! Data)
        print(decodedTeams as Any)
        
        let userid = UserDefaults.standard.string(forKey: kUserID)!
        
//        if #available(iOS 13.0, *) {
//            ActivityLoader().showActivityIndicator(uiView: self.view)
//        } else {
//            // Fallback on earlier versions
//        }
        
        guard let imageData = self.profileimg.image!.jpegData(compressionQuality: 0.2) else { return  }
        var parameters = [String:String]()
        let jsonData = try! JSONSerialization.data(withJSONObject: selectedsubcat, options: [])
        var categoryselectedsub = String(data: jsonData, encoding: .utf8)!
        print(categoryselectedsub)
        categoryselectedsub = categoryselectedsub.replacingOccurrences(of: "\"", with: "")
        parameters = ["UserId": userid,"OldPassword":oldpassword.text ?? "","category": categoryselectedsub,"NewPassword": newpassword.text ?? "","Dob": birthdayprofile.text ?? "","Gender": genderprofile.text ?? "","Latitude": "\(Double(lat)!)","Longitude" : "\(Double(long)!)","username": emailprofile.text ?? "","name": userprofile.text ?? ""]
        print(parameters)
        let headers: HTTPHeaders = [
            "Content-Type": "multipart/form-data",
            "Accept":"application/json"
        ]
        let randomInt = String(Int.random(in: 0..<100))
        let originalString = "\(kBaseUrl)UpdateProfileAndCategory"
        let urlString = originalString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        
        Alamofire.upload(multipartFormData: { (multipartFormData) in
            multipartFormData.append(imageData, withName: "profileImage", fileName: "profile\(randomInt).jpeg", mimeType: "image/jpeg")
            for (key, value) in parameters {
                multipartFormData.append(Data(value.utf8), withName: key)
            }
        }, to: urlString,method: .post, headers: headers,
           encodingCompletion: { (encodingResult) in
            switch encodingResult {
            case .success(let upload, _, _):
                //self.view.dismissProgress()
                upload.uploadProgress(closure: { (Progress) in
                    print("Upload Progress: \(Progress.fractionCompleted)")
                })
                print(parameters)
                upload.responseJSON { response in
                    if let JSON = response.result.value as? [String:Any] {
                        print(JSON)
                                               
                        let status = (JSON["status"]) as! String
                        let message = (JSON["message"]) as! String
                        if (status == "1"){
                            
                            let encodedData = NSKeyedArchiver.archivedData(withRootObject: JSON["data"]!)
                                                   let userDefaults = UserDefaults.standard
                                                   userDefaults.set(encodedData, forKey: kUserdata)
                                                   
//                                                       let myView = self.storyboard?.instantiateViewController(withIdentifier: "Profile") as! Profile
//                                                       self.navigationController?.pushViewController(myView, animated: true)
                            //vinay here-
                            self.navigationController?.popViewController(animated: true)
                        }else{
                            
                            self.commonFunctions.ShowAlertWithoutTittle(message: message, in: self)
                        }
                        
                       self.view.dismissProgress()
                        
                    } else {
                        
                    }
                }
            case .failure(let encodingError):
                print(encodingError)
                self.view.dismissProgress()
            }
            
        })
    }
    
}

//MARK: - UIScrollViewDelegate -
extension ChangePassword : UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //setTableViewWithScroll(scrollView)
        
        let isScrolling: Bool = collectionviewss.isDragging || collectionviewss.isDecelerating
        if isScrolling {
            return
        }
        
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
    
    /*
    func setTableViewWithScroll(_ scrollView: UIScrollView) {
        var heightFromTop = CGFloat(170)
        let collectionOffset = dashboardContentView.frame.origin.y
        heightFromTop = heightFromTop - collectionOffset
        if heightFromTop > 16 {
            //tableDistanceFromTop.constant = CGFloat(heightFromTop)
        }
    }
 */
}


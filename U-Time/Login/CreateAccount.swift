//
//  CreateAccount.swift
//  U-Time
//
//  Created by Silstone Group on 31/10/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import MapKit
import CoreLocation
import Alamofire
import iProgressHUD
class CellClass: UITableViewCell {
    
}
@available(iOS 13.0, *)
class CreateAccount: UIViewController, CLLocationManagerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate{
   
    @IBOutlet weak var imagepickercamerabtn: UIButton!
    @IBOutlet weak var scrollviewss: UIScrollView!
    @IBOutlet weak var datepickerview: UIView!
    @IBOutlet weak var dropdownbtn: UIButton!
    @IBOutlet weak var termconditionbtn: UIButton!
    @IBOutlet weak var datepickerbottom: NSLayoutConstraint!
    @IBOutlet weak var viewbottom: NSLayoutConstraint!
    @IBOutlet weak var datepicker: UIDatePicker!
    @IBOutlet weak var datelbl: UILabel!
    @IBOutlet weak var cameraview: UIView!
    @IBOutlet weak var loclbl: UILabel!
    @IBOutlet weak var birthdayview: UIView!
    @IBOutlet weak var genderview: UIView!
    @IBOutlet weak var locview: UIView!
    @IBOutlet weak var btnbox: UIButton!
    @IBOutlet weak var checkboxview: UIView!
    
   
    @IBOutlet weak var imgViewPicture: UIImageView!
    @IBOutlet weak var btncamera: UIButton!
    
    @IBOutlet weak var gendrlbl: UILabel!
    @IBOutlet weak var backgroundview: UIView!
    var isSigninWithApple = false
    var imageData:NSData!
    var Lat:Double = 0.0
    var Long:Double = 0.0
    var commonFunctions = CommonFunctions()
    var userId:Int = 0
    var abc:String = ""
    var useremail:String = ""
    var userName:String = ""
    //MARK: Life cycles
    override func viewDidLoad() {
        super.viewDidLoad()

        let dateformatter = DateFormatter()
        
        dateformatter.dateFormat = "MMMM dd, yyyy"
        let dateValue = dateformatter.string(from: datepicker.date)
        
        datelbl.text = dateValue
        datepicker.maximumDate = NSDate() as Date
        self.setLayout()
    }
    
    func setLayout()  {
        datepickerview.isHidden = true
        self.viewbottom.constant = -250
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
        
        birthdayview.layer.cornerRadius = 10; // this value vary as per your desire
        birthdayview.clipsToBounds = true;
        
        genderview.layer.cornerRadius = 10; // this value vary as per your desire
        genderview.clipsToBounds = true;
        
        checkboxview.layer.cornerRadius = 5; // this value vary as per your desire
        checkboxview.clipsToBounds = true;
        
        locview.layer.cornerRadius = 10; // this value vary as per your desire
        locview.clipsToBounds = true;
        
        cameraview.translatesAutoresizingMaskIntoConstraints = false
        cameraview.layoutIfNeeded()
        cameraview.layer.cornerRadius = cameraview.frame.height * 0.5
        cameraview.layer.masksToBounds = true
        backgroundview.isHidden = true
        
        if #available(iOS 11.0, *) {
            scrollviewss.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        
        scrollviewss.clipsToBounds = true
        scrollviewss.layer.cornerRadius = 30
        scrollviewss.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        if let title = termconditionbtn.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            termconditionbtn.titleLabel?.attributedText = attributeString
            
        }
        
        imagepickercamerabtn.isHidden = true
        
    }
    
    let manager = CLLocationManager()
    func onUserAction(data: String)
    {
        print("Data received: \(data)")
    }
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let location = locations[0]
        let span:MKCoordinateSpan = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        let myLocation:CLLocationCoordinate2D = CLLocationCoordinate2DMake(location.coordinate.latitude, location.coordinate.longitude)
        print(location.coordinate.latitude)
        print(location.coordinate.longitude)
        Lat = location.coordinate.latitude
        Long = location.coordinate.longitude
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
                        self.loclbl.text = "\(place.locality!), \(place.country!)"
                        manager.stopUpdatingLocation()
                    }
                }
            }
        }
    }
    @IBAction func calenderbtn(_ sender: Any) {
        datepickerview.isHidden = false
        datepicker.datePickerMode = .date
        
        UIView.animate(withDuration: 0.4, animations: {
            self.view.endEditing(true)
           
            self.viewbottom.constant = 0
            self.backgroundview.isHidden = false
            self.view.layoutIfNeeded()
            
        }, completion: nil)
        
    }
    
    @IBAction func donebutton(_ sender: Any) {
        let dateformatter = DateFormatter()
        
        dateformatter.dateFormat = "MMMM dd, yyyy"
        let dateValue = dateformatter.string(from: datepicker.date)
        
        datelbl.text = dateValue
        
        UIView.animate(withDuration: 0.4, animations: {
            self.view.endEditing(true)
            self.backgroundview.isHidden = true
            self.viewbottom.constant = -250
            
            self.view.layoutIfNeeded()
            
        }, completion: nil)
    }
    @objc func doneclicked() {
     datelbl.text = "\(datepicker.date)"
        self.view.endEditing(true)
    }
    
    @IBAction func dropdownbutton(_ sender: Any) {
       let actionsheet = UIAlertController(title: nil, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
       
       actionsheet.addAction(UIAlertAction(title: "Male", style: UIAlertAction.Style.default, handler: { (action) -> Void in
        self.gendrlbl.text = "Male"
           
       }))
       
       actionsheet.addAction(UIAlertAction(title: "Female", style: UIAlertAction.Style.default, handler: { (action) -> Void in
        self.gendrlbl.text = "Female"
           
       }))
       actionsheet.addAction(UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel, handler: { (action) -> Void in
           
       }))
       
       if let popoverPresentationController = actionsheet.popoverPresentationController {
           popoverPresentationController.sourceView = self.view
           popoverPresentationController.sourceRect = CGRect(x:0, y: UIScreen.main.bounds.height/2.0, width: UIScreen.main.bounds.width, height: 20)
       }
       self.present(actionsheet, animated: true, completion: nil)
        
        
    }
    
    @IBAction func checkboxbtn(_ sender: Any) {
        
        if (btnbox.isSelected == true) {
            btnbox.setBackgroundImage(UIImage(named: "box"), for: .normal)
            
            btnbox.isSelected = false;
        }
        else {
            btnbox.setBackgroundImage(UIImage(named: "checkicon"), for: .selected)
            
            btnbox.isSelected = true;
        }
        
    }
    
    @IBAction func btncameraclicked(_ sender: Any) {
        loadImage()
    }
    
    func loadImage(){
        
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
    
    
    func openGallery()
    {
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.photoLibrary){
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
            //  imagePicker.mediaTypes = ["public.image", "public.movie"]
            self.present(imagePicker, animated: true, completion: nil)
        }
        else
        {
            let alert  = UIAlertController(title: "Warning", message: "You don't have perission to access gallery.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func openCamera()
    {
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
            self.imgViewPicture.image = pickedImage
            btncamera.isHidden = true
            imagepickercamerabtn.isHidden = false
            
        }
        
        if let pickedImage = info[UIImagePickerController.InfoKey.editedImage] as? UIImage {
            self.imgViewPicture.image = pickedImage
            
            imageData = (pickedImage.jpegData(compressionQuality: 0.2) as! NSData)
            
            
        }
        
        //        btnAddPhoto.isHidden = true
        picker.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func nextbtn(_ sender: Any) {
//        if (self.imgViewPicture.image == nil) {
//        self.commonFunctions.ShowAlertWithoutTittle(message: "Please Choose an image", in: self)
//        } else
        if datelbl.text!.count == 0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Please Choose an Date of Birth", in: self)
        } else if gendrlbl.text!.count == 0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Please Choose an Gender", in: self)
        } else {
          if (self.btnbox.isSelected == true) {
            sendImgInMultipart()
            print(loclbl.text!)
           
            } else {
              self.commonFunctions.ShowAlertWithoutTittle(message: "Accept Terms&Conditions", in: self)
              self.btnbox.isSelected = true;
          }
                
        }
       
    }
    
    @IBAction func pickerimagebutton(_ sender: Any) {
        loadImage()
    }
    @IBAction func searchlocbtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "SearchLocation") as! SearchLocation
        myView.delegate = self
        //self.navigationController?.pushViewController(myView, animated: true)
        self.present(myView, animated: true, completion: nil)
    }
    @IBAction func termsConditionAction(_ sender: UIButton) {
        
        let VC = self.storyboard?.instantiateViewController(identifier: "TermsAndConditionsVC") as! TermsAndConditionsVC
        self.present(VC, animated: true, completion: nil)
    }
    
    //MARK: send Img In Multipart
    func sendImgInMultipart()  {
        
        if isSigninWithApple == false{
            useremail = UserDefaults.standard.string(forKey: kUserEmail)!
        } else if isSigninWithApple == true {
            useremail = UserDefaults.standard.string(forKey: kemailwithapple)!
            print(useremail)
        }
        let password = UserDefaults.standard.string(forKey: kUserPassword)!
        userName = UserDefaults.standard.string(forKey: kUserName)!
        if #available(iOS 13.0, *) {
            ActivityLoader().showActivityIndicator(uiView: self.view)
        } else {
            // Fallback on earlier versions
        }
        self.view.showProgress()
        
        let imageData:Data
        if (self.imgViewPicture.image == nil) {
            //self.imgViewPicture.image = btncamera.imageView?.image
            //vinay here-
            //imageData = btncamera.imageView!.image!.jpegData(compressionQuality: 0.2)!
            imageData = UIImage.init(named: "profileimg")!.jpegData(compressionQuality: 0.2)!
        }else{
            imageData = self.imgViewPicture.image!.jpegData(compressionQuality: 0.2)!
        }
        
        //vinay here-
        var DeviceID = ""
        if UserDefaults.standard.value(forKey: kDeviceId) != nil{
            DeviceID =  (UserDefaults.standard.value(forKey: kDeviceId) as! String)
        }else{
            DeviceID = "noDeviceIdRegisteredForNotification"
        }
        
        var parameters = [String:String]()
        parameters = ["UserName": userName,"UserPassword":"\(String(describing: password))","Dob": datelbl.text!,"Gender": gendrlbl.text!,"Latitude": "\(Lat)","Longitude": "\(Long)","IsTermConditions": "\(true)","status" : "\(true)","Name":userName,"LoginType" : "0","Email" : useremail,"DeviceId" : DeviceID]
        let headers: HTTPHeaders = [
            "Content-Type": "multipart/form-data",
            "Accept":"application/json"
        ]
        let randomInt = String(Int.random(in: 0..<100))
        Alamofire.upload(multipartFormData: { (multipartFormData) in
            multipartFormData.append(imageData, withName: "ProfileImage", fileName: "profile\(randomInt).jpeg", mimeType: "image/jpeg")
            for (key, value) in parameters {
                multipartFormData.append(Data(value.utf8), withName: key)
            }
        }, to: "\(kBaseUrl)Account",method: .post, headers: headers,
           encodingCompletion: { (encodingResult) in
            switch encodingResult {
            case .success(let upload, _, _):
                    upload.uploadProgress(closure: { (Progress) in
                        print("Upload Progress: \(Progress.fractionCompleted)")
                    })
                  print(parameters)
                upload.responseJSON { response in
                    if let JSON = response.result.value as? [String:Any] {
                        print(JSON["status"])
                      let encodedData = NSKeyedArchiver.archivedData(withRootObject: JSON["data"])
                      let userDefaults = UserDefaults.standard
                      userDefaults.set(encodedData, forKey: kUserdata)
                    self.view.dismissProgress()
                        
                        self.abc = (JSON["status"]) as! String
                        if (self.abc == "1") {
                            if let dic = JSON["data"] as? [String:Any] {
                                self.userId = dic["Id"]! as! Int
                        print(self.userId)
                        UserDefaults.standard.set(self.userId, forKey: kUserID)
                            print(UserDefaults.standard.value(forKey:kUserID))
                        print(JSON["data"]!)
//                        let myView = self.storyboard?.instantiateViewController(withIdentifier: "HomeView") as! HomeView
//
//                        self.navigationController?.pushViewController(myView, animated: true)
                                //vinay here-
                                let appDelegate = UIApplication.shared.delegate as! AppDelegate
                                let ViewController = self.storyboard?.instantiateViewController(withIdentifier: "onboardingNav")
                                appDelegate.window!.rootViewController = ViewController
                        }
                    } else if (self.abc == "0") {
                            ActivityLoader().hideActivityIndicator(uiView: self.view)
                            self.commonFunctions.ShowAlertWithoutTittle(message: "Email or Username Already Registered!", in: self)
                        }
                       
                    } else {
                       
                    }
                }
            case .failure(let encodingError):
                print(encodingError)
            }
        
        })
    }
}
@available(iOS 13.0, *)
extension CreateAccount: Passdata{
    
    
    func passdata(str: String) {
    self.loclbl.text = str
    }
    func latitude(lats: Double) {
    Lat = lats
    print(Lat)
    }
    func longitude(long: Double) {
    Long = long
    print(Long)
    }
    //S1lst0ne..14
}

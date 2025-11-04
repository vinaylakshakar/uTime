//
//  ViewController.swift
//  U-Time
//
//  Created by Silstone Group on 30/10/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import Alamofire
import AuthenticationServices
import AudioToolbox
import iProgressHUD


class Login: UIViewController,UITextFieldDelegate {

    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var needhlpbtn: CustomsButton!
    @IBOutlet weak var scrollview: UIScrollView!
    
    @IBOutlet weak var signupbtn: UIButton!
    @IBOutlet weak var signapplebtn: UIButton!
    @IBOutlet weak var usertxt: UITextField!
    @IBOutlet weak var signupwithappleview: UIView!
    @IBOutlet weak var passwordtxt: UITextField!
    @IBOutlet weak var forgotpasswordbutton: UIButton!
    
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var userId:Int = 0
    var abc:String = ""
    override func viewDidLoad() {
        super.viewDidLoad()
       
        iProgressHUD.sharedInstance().attachProgress(toView: self.view)
        usertxt.delegate = self
        usertxt.layer.cornerRadius = 20; // this value vary as per your desire
        usertxt.clipsToBounds = true;
        
        passwordtxt.delegate = self
        passwordtxt.layer.cornerRadius = 20; // this value vary as per your desire
        passwordtxt.clipsToBounds = true;
        
        roundedview.clipsToBounds = true
        roundedview.layer.cornerRadius = 30
        roundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        if #available(iOS 11.0, *) {
            scrollview.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        
        
        usertxt.attributedPlaceholder = NSAttributedString(string: "Email/Username",
        attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(red: 16.0/255.0, green: 53.0/255.0, blue: 75.0/255.0, alpha: 1.0)])
        passwordtxt.attributedPlaceholder = NSAttributedString(string: "Password",
        attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(red: 16.0/255.0, green: 53.0/255.0, blue: 75.0/255.0, alpha: 1.0)])
        usertxt.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
        passwordtxt.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
        
        if let title = needhlpbtn.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            needhlpbtn.titleLabel?.attributedText = attributeString
        }
        if let title = signupbtn.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            signupbtn.titleLabel?.attributedText = attributeString
        }
        
        if let title = signupbtn.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            signupbtn.titleLabel?.attributedText = attributeString
        }
        
        if #available(iOS 13.0, *) {
            self.setupSOAppleSignIn()
        } else {
            // Fallback on earlier versions
        }
        
    }
    
    @available(iOS 13.0, *)
    @available(iOS 13.0, *)
    
    func setupSOAppleSignIn() {
        let btnAuthorization = ASAuthorizationAppleIDButton()
        btnAuthorization.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width / 1.17, height: 56)
        
        btnAuthorization.addTarget(self, action: #selector(actionHandleAppleSignin), for: .touchUpInside)
        btnAuthorization.backgroundColor = UIColor.white
        
        self.signupwithappleview.addSubview(btnAuthorization)
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == usertxt {
            //usertxt.resignFirstResponder()
            passwordtxt.becomeFirstResponder()
                  
        } else if textField == passwordtxt {
            passwordtxt.resignFirstResponder()
        }
        return false
    }
    
    
    @available(iOS 13.0, *)
    @objc func actionHandleAppleSignin() {
        let appleIDProvider = ASAuthorizationAppleIDProvider()
        let request = appleIDProvider.createRequest()
        request.requestedScopes = [.fullName, .email]
        
        let authorizationController = ASAuthorizationController(authorizationRequests: [request])
        authorizationController.delegate = self
        authorizationController.presentationContextProvider = self
        authorizationController.performRequests()
    }
    @IBAction func needHelpAction(_ sender: UIButton) {
        commonFunctions.sendEmail(vc: self)
    }
    
    @IBAction func signupbtn(_ sender: Any) {
//        if usertxt.text!.count == 0 {
//            self.commonFunctions.ShowAlertWithoutTittle(message: "Enter email address", in: self)
//        } else if !(commonFunctions.isValidEmail(testStr: usertxt.text!)) {
//            self.commonFunctions.ShowAlertWithoutTittle(message: "Enter valid email address", in: self)
//        } else if passwordtxt.text!.count == 0 {
//            self.commonFunctions.ShowAlertWithoutTittle(message: "Enter password", in: self)
//        } else {
            loginUser()
//        }
            
//             let headers: HTTPHeaders = [
//                                  //            "Username": "sdsol",
//                                  //            "Password": "sdsol99",
//                         "Authorization" : "application/json",
//                         "Content-Type" : "application/x-www-form-urlencoded"
//                              ]
//                 let param: [String: Any] = ["UserName" :"Sunil", "UserPassword" : "sunil123", "LoginType" : ""]
//
//
//                              let fullUrl  = "http://ec2-54-81-231-35.compute-1.amazonaws.com/api/Login"
//                     Alamofire.request(fullUrl, method: .post, parameters: param, encoding: URLEncoding.default, headers: headers).responseJSON { (response) in
//
//                                  print(param)
//
//                                  switch response.result {
//                                  case .success(_):
//
//
//
//                                      print(response.result.value as Any )
//
//                                      if let dic =  response.result.value as? [String : Any]
//                                      {
//
//
//                                          print(dic)
//
//                                      }
//                                      else
//                                      {
//
//                                      }
//
//
//                                  case .failure(let error):
//                                      print(error)
//
//                                      break
//
//                                  }
//                              }
        }

   
    
    func loginUser() {
        view.showProgress()
        let header: HTTPHeaders = [
            //            "Username": "sdsol",
            //            "Password": "sdsol99",
            "Authorization" : "application/json",
            "Content-Type" : "application/x-www-form-urlencoded"
        ]
//        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
        //vinay here-
        var DeviceID = ""
        if UserDefaults.standard.value(forKey: kDeviceId) != nil{
            DeviceID =  (UserDefaults.standard.value(forKey: kDeviceId) as! String)
        }else{
            DeviceID = "noDeviceIdRegisteredForNotification"
        }
        
        let parameters: [String: Any] = ["UserName" : usertxt.text!, "UserPassword":passwordtxt.text!, "LoginType" : "0","DeviceId" : DeviceID]
        
        
        netwoking.callPostApi(headers: header, apiMethod: kLogin, params: parameters) { (response) in
            print(kLogin)
            print(parameters)
            self.view.dismissProgress()
            switch response.result {
                
            case .success(_):
                
                
                
                print(response.result.value as Any)
                
                if let dic =  response.result.value as? [String : Any]{
                    
                    self.abc = (dic["status"]) as! String
                    if (self.abc == "1") {
                        if let responsedic =  dic["data"] as? [String : Any] {
                            print(responsedic)
                            self.userId = responsedic["Id"] as! Int
                            print(self.userId)
                           //UserDefaults.standard.set(responsedic, forKey: kUserdata)
                            UserDefaults.standard.set(self.userId, forKey: kUserID)
                            
                            let encodedData = NSKeyedArchiver.archivedData(withRootObject: responsedic)
                            let userDefaults = UserDefaults.standard
                            userDefaults.set(encodedData, forKey: kUserdata)
                            
                        }
                        
                        
                        
//                        let myView = self.storyboard?.instantiateViewController(withIdentifier: "HomeView") as! HomeView
//                        self.navigationController?.pushViewController(myView, animated: true)
                        
                        
                        //vinay here- comment this
//                        let appDelegate = UIApplication.shared.delegate as! AppDelegate
//                        let ViewController = self.storyboard?.instantiateViewController(withIdentifier: "onboardingNav")
//                        appDelegate.window!.rootViewController = ViewController
                        
                        //vinay here-uncomment this
                        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Dashboard") as! Dashboard
                        self.navigationController?.pushViewController(myView, animated: true)
                        
                    } else if (self.abc == "0") {
                        self.commonFunctions.ShowAlertWithoutTittle(message: "Invalid Login Name or Password!", in: self)
                    }
                }  else {
                    
                    
                }
                if #available(iOS 13.0, *) {
                    ActivityLoader().hideActivityIndicator(uiView: self.view)
                } else {
                    // Fallback on earlier versions
                }
                
            case .failure(let error):
                print(error)
                break
            }
        }
    }
        
    @IBAction func forgotpasswordbtn(_ sender: Any) {
        let alert = UIAlertController(title: "U-Time", message: "Please enter your email to get a password reset link", preferredStyle: .alert)
//        alert.setValue(NSAttributedString(string:"U-Time", attributes: [NSAttributedString.Key.font : UIFont(name:"Roboto-Medium", size: 20) as Any, NSAttributedString.Key.foregroundColor :commonFunctions.hexStringToUIColor(hex: "#003644")]), forKey: "attributedTitle")
//        alert.addTextField { (textField) in
//            textField.attributedPlaceholder = NSAttributedString(string: "email", attributes: [
//                .foregroundColor: self.commonFunctions.hexStringToUIColor(hex: "#AFAFAF"),
//                .font: UIFont(name:"Roboto-Medium", size: 15) as Any
//                ])
//            textField.keyboardType = .emailAddress
//        }
        alert.addTextField { (textField) in
            textField.keyboardType = .emailAddress
        }
        let cancel = UIAlertAction(title: "Cancel", style: .destructive, handler: { (action) -> Void in })
        alert.addAction(cancel)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { [weak alert] (_) in
            let textField = alert?.textFields![0]
            textField?.keyboardType = .emailAddress
            let emailTxt = textField?.text ?? ""
            if emailTxt == ""{
                AudioServicesPlayAlertSound(SystemSoundID(kSystemSoundID_Vibrate))
                self.commonFunctions.ShowAlertWithoutTittle(message: "Enter email address", in: self)
                
            }else{
                self.forgotPassword(emailTxt: emailTxt)
            }
        }))
        
        
        self.present(alert, animated: true, completion: nil)
        
    }
    func forgotPassword(emailTxt: String) {
    self.view.showProgress()
    let parameters: [String: Any] = ["UserName" :emailTxt]
    self.netwoking.forgotPostApi(apiMethod: kLogin, params: parameters) { (response) in
        print(kLogin)
        print(parameters)
        self.view.dismissProgress()
        switch response.result {
                
        case .success(_):
        
            print(response.result.value as Any)
            if let dic = response.result.value as? [String : Any]{
                print(dic["message"]!)
                self.commonFunctions.ShowAlertWithoutTittle(message:"\(dic["message"]!)", in: self)
            }
            case .failure(let error):
            print(error)
            break
        }
    }
    }
    @IBAction func signupbutton(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}
@available(iOS 13.0, *)
extension Login: ASAuthorizationControllerDelegate {
    
    // ASAuthorizationControllerDelegate function for authorization failed
    @available(iOS 13.0, *)
    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        print(error.localizedDescription)
    }
    
    // ASAuthorizationControllerDelegate function for successful authorization
    @available(iOS 13.0, *)
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        if let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential {
            // Create an account as per your requirement
            let appleId = appleIDCredential.user
//            let appleUserFirstName = appleIDCredential.fullName?.givenName
//            let appleUserLastName = appleIDCredential.fullName?.familyName
            print(appleId)
            let appleUserEmail = appleIDCredential.email
            if appleUserEmail != nil{
            UserDefaults.standard.set(appleUserEmail!, forKey: kemailwithapple)
            signWithApple()
//            000314.c6394604254f4cf8b79d465f428efa05.1254
            print(appleUserEmail!)
            } else if appleUserEmail == nil {
                
            }
            // Write your code
        } else if let passwordCredential = authorization.credential as? ASPasswordCredential {
            let appleUsername = passwordCredential.user
            let applePassword = passwordCredential.password
            print(appleUsername)
            print(applePassword)
            
        }
    }
    func signWithApple() {
        let header: HTTPHeaders = [
            //            "Username": "sdsol",
            //            "Password": "sdsol99",
            "Authorization" : "application/json",
            "Content-Type" : "application/x-www-form-urlencoded"
        ]
        let usersigninwithapple = UserDefaults.standard.value(forKey: kemailwithapple)!
        print(usersigninwithapple)
        let parameters: [String: Any] = ["UserName" : usersigninwithapple]
        
        self.view.showProgress()
        netwoking.signinwithapple(headers: header, apiMethod: kLogin, params: parameters) { (response) in
            print(kLogin)
            print(parameters)
            switch response.result {
                
            case .success(_):
                
                
                
                print(response.result.value as Any)
                self.view.dismissProgress()
                
                if let dic =  response.result.value as? [String : Any]{
                    
                        print(dic)
                    
                    if let responsedic =  dic["data"] as? [String : Any]{
                       self.userId = responsedic["Id"] as! Int
                        print(self.userId)
                       //UserDefaults.standard.set(responsedic, forKey: kUserdata)
                        UserDefaults.standard.set(self.userId, forKey: kUserID)
//                    let myView = self.storyboard?.instantiateViewController(withIdentifier: "HomeView") as! HomeView
//                    self.navigationController?.pushViewController(myView, animated: true)
                        //vinay here-
                        let appDelegate = UIApplication.shared.delegate as! AppDelegate
                        let ViewController = self.storyboard?.instantiateViewController(withIdentifier: "onboardingNav")
                        appDelegate.window!.rootViewController = ViewController
                    
                }
            }  else {
                    
                    
                }
                if #available(iOS 13.0, *) {
                    ActivityLoader().hideActivityIndicator(uiView: self.view)
                } else {
                    // Fallback on earlier versions
                }
                
            case .failure(let error):
                print(error)
                break
            }
        }
    }
}

@available(iOS 13.0, *)
extension Login: ASAuthorizationControllerPresentationContextProviding {
    //For present window
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return self.view.window!
    }
}



//
//  signup/Users/silstone/Downloads/U-Time/U-Time.xcodeprojwithapple.swift
//  U-Time
//
//  Created by Silstone on 17/12/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import AuthenticationServices

@available(iOS 13.0, *)
class signupwithapple: UIViewController {

    @IBOutlet weak var roundedview: UIView!
    @IBOutlet weak var needhlpbtn: UIButton!
    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var signupbtn: UIButton!
    @IBOutlet weak var signapplebtn: UIButton!
    @IBOutlet weak var usertxt: UITextField!
    @IBOutlet weak var signin:
    UIButton!
    @IBOutlet weak var usernametxt: UITextField!
    @IBOutlet weak var signupwithappleview: UIView!
    @IBOutlet weak var passwordtxt: UITextField!
    @IBOutlet weak var confirmpasswordtxt: UITextField!
   // var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    var appleUserEmail:String = ""
    override func viewDidLoad() {
        super.viewDidLoad()
       
        usernametxt.layer.cornerRadius = 10; // this value vary as per your desire
        usernametxt.clipsToBounds = true;
        
        usertxt.layer.cornerRadius = 10; // this value vary as per your desire
        usertxt.clipsToBounds = true;
        
        passwordtxt.layer.cornerRadius = 10; // this value vary as per your desire
        passwordtxt.clipsToBounds = true;
        
        confirmpasswordtxt.layer.cornerRadius = 10; // this value vary as per your desire
        confirmpasswordtxt.clipsToBounds = true;
        
        roundedview.clipsToBounds = true
        roundedview.layer.cornerRadius = 30
        roundedview.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        
        if #available(iOS 11.0, *) {
            scrollview.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }
        
        
        usertxt.attributedPlaceholder = NSAttributedString(string: "Email",
        attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(red: 16.0/255.0, green: 53.0/255.0, blue: 75.0/255.0, alpha: 1.0)])
        passwordtxt.attributedPlaceholder = NSAttributedString(string: "Password",
        attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(red: 16.0/255.0, green: 53.0/255.0, blue: 75.0/255.0, alpha: 1.0)])
        confirmpasswordtxt.attributedPlaceholder = NSAttributedString(string: "Confirm Password",
        attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(red: 16.0/255.0, green: 53.0/255.0, blue: 75.0/255.0, alpha: 1.0)])
        usernametxt.attributedPlaceholder = NSAttributedString(string: "Username",
        attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(red: 16.0/255.0, green: 53.0/255.0, blue: 75.0/255.0, alpha: 1.0)])
        usernametxt.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
        usertxt.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
        passwordtxt.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
        confirmpasswordtxt.layer.sublayerTransform = CATransform3DMakeTranslation(50, 0, 30);
        
        
        
        if let title = needhlpbtn.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            needhlpbtn.titleLabel?.attributedText = attributeString
        }
        
        if let title = signin.titleLabel?.text, title != "" {

            let attributeString = NSMutableAttributedString(string: title)

            attributeString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range: NSMakeRange(0, title.count))

            signin.titleLabel?.attributedText = attributeString
        }
        
       
        UserDefaults.standard.set(false, forKey: isOnboardingComplete)
    }
    
    
   
    
    @IBAction func signupbtn(_ sender: Any) {
        
        if usertxt.text!.count == 0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Enter email address", in: self)
        } else if !(commonFunctions.isValidEmail(testStr: usertxt.text!)) {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Enter valid email address", in: self)
        } else if usernametxt.text!.count == 0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Enter Username", in: self)
        } else if confirmpasswordtxt.text!.count == 0 {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Enter confirm password", in: self)
        } else if (passwordtxt.text! != confirmpasswordtxt.text!) {
            self.commonFunctions.ShowAlertWithoutTittle(message: "Password not matched !", in: self)
        }  else {
            UserDefaults.standard.set(self.usernametxt.text, forKey: kUserName)
            
            UserDefaults.standard.set(self.usertxt.text, forKey: kUserEmail)
            print(kUserEmail)
            UserDefaults.standard.set(self.passwordtxt.text, forKey:kUserPassword)
            let myView = self.storyboard?.instantiateViewController(withIdentifier: "CreateAccount") as! CreateAccount
            self.navigationController?.pushViewController(myView, animated: true)
        }
        
    }
    @IBAction func loginbtn(_ sender: Any) {
        let myView = self.storyboard?.instantiateViewController(withIdentifier: "Login") as! Login
        self.navigationController?.pushViewController(myView, animated: true)
    }
    @IBAction func needHelpAction(_ sender: UIButton) {
        commonFunctions.sendEmail(vc: self)
    }
    
}


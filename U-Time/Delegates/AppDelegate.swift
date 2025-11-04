//
//  AppDelegate.swift
//  U-Time
//
//  Created by Silstone Group on 30/10/19.
//  Copyright © 2019 Silstone Group. All rights reserved.
//

import UIKit
import CoreData
import IQKeyboardManagerSwift
import UserNotifications
@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate,UNUserNotificationCenterDelegate {

    var window: UIWindow?

    var deviceTokenString = ""
    
    var netwoking = NetworkApi()
    var commonFunctions = CommonFunctions()
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
       
         IQKeyboardManager.shared.enable = true
        
//        UNUserNotificationCenter.current().requestAuthorization(options: [.alert , .sound], completionHandler: {didAllow, error in
//
//        })
//        UIApplication.shared.registerForRemoteNotifications()
        //vinay here-
        UNUserNotificationCenter.current().delegate = self
        registerForRemoteNotification()
        
        
         if  UserDefaults.standard.value(forKey:kUserID) != nil{
            if UserDefaults.standard.value(forKey:"isOnboardingComplete") as! Bool == true{
//                let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
//                let ViewController = storyboard.instantiateViewController(withIdentifier: "DashboardNav")
//                self.window!.rootViewController = ViewController
                //vinay here-
                let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
                let myView = storyboard.instantiateViewController(withIdentifier: "Dashboard") as! Dashboard
                let navigationController = storyboard.instantiateViewController(withIdentifier: "DashboardNav") as? UINavigationController
                navigationController!.pushViewController(myView, animated: true)
                self.window!.rootViewController = navigationController
            }else{
                    let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
                    let ViewController = storyboard.instantiateViewController(withIdentifier: "onboardingNav")
                    self.window!.rootViewController = ViewController
                }
         }
         else{
            print("USER ID :",UserDefaults.standard.value(forKey:kUserID))
            let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
            let ViewController = storyboard.instantiateViewController(withIdentifier: "signinNav")
            self.window!.rootViewController = ViewController
        }
        
        //vinay here-

//        let center = UNUserNotificationCenter.current()
//        center.delegate = self // Don't forgot to set delegate
//
//        //To get permissions from user:
//        let options: UNAuthorizationOptions = [.alert, .sound, .badge];
//        center.requestAuthorization(options: options) {
//            (granted, error) in
//            if !granted {
//                print("Something went wrong")
//            }
//        }
        return true
    }
    
    func registerForRemoteNotification() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) {
        (granted, error) in
        guard granted else { return }
        DispatchQueue.main.async {
        UIApplication.shared.registerForRemoteNotifications()
        }
        }
    }
    
    func applicationWillResignActive(_ application: UIApplication) {
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the game.
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
        if UserDefaults.standard.string(forKey: kUserID) != nil {
                   SetLastActiveAppDate()
        }
      
        //FOR HANDLE NOTIFICATION-
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { // change your delay here
//
//            let storyboard = UIStoryboard(name: "Main", bundle: nil)
//            let dict : [String:Any] = ["AppId": "10", "CategoryId": "5", "AppName": "Headspace"]
//            let vc = storyboard.instantiateViewController(withIdentifier: "EnterAppHoursVC") as! EnterAppHoursVC
//           // vc.nNotificationID = notificationID
//            vc.ScheduleDict = dict
//            if let topVC = UIApplication.getTopViewController() {
//                topVC.navigationController?.present(vc, animated: true, completion: nil)
//            }
//        }
//
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
        // Saves changes in the application's managed object context before the application terminates.
        self.saveContext()
    }
//    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
//        deviceTokenString = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
//        print(deviceTokenString)
//    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
    // 1. Convert device token to string
    let tokenParts = deviceToken.map { data -> String in
    return String(format: "%02.2hhx", data)
    }
    let token = tokenParts.joined()
    // 2. Print device token to use for PNs payloads
    print("Device Token: \(token)")
        UserDefaults.standard.set(token, forKey: kDeviceId)
        UserDefaults.standard.synchronize()
        
    let bundleID = Bundle.main.bundleIdentifier;
    print("Bundle ID: \(token) \(bundleID)");
    // 3. Save the token to local storeage and post to app server to generate Push Notification. ...
    }
    
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
    print("failed to register for remote notifications: \(error.localizedDescription)")
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any]) {
    print("Received push notification: \(userInfo)")
    let aps = userInfo["aps"] as! [String: Any]
    print("\(aps)")

    }
    
    func handleEndTimeNotification(dict:NSDictionary)  {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { // change your delay here
        
                    let storyboard = UIStoryboard(name: "Main", bundle: nil)
                    let dict : [String:Any] = ["AppId": dict["AppId"]!, "CategoryId":dict["CategoryId"]!, "AppName": dict["AppName"]!]
                    let vc = storyboard.instantiateViewController(withIdentifier: "EnterAppHoursVC") as! EnterAppHoursVC
                   // vc.nNotificationID = notificationID
                    vc.ScheduleDict = dict
                    if let topVC = UIApplication.getTopViewController() {
                        topVC.navigationController?.present(vc, animated: true, completion: nil)
                    }
                }
    }
    
    func handleGoalAchievementNotification(dict:NSDictionary)  {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { // change your delay here
        
                    let storyboard = UIStoryboard(name: "Main", bundle: nil)
                    let dict : [String:Any] = ["Level": dict["Level"]!,"CategoryName":dict["CategoryName"]!]
                    let vc = storyboard.instantiateViewController(withIdentifier: "WaytoGoVC") as! WaytoGoVC
                   // vc.nNotificationID = notificationID
                    vc.Dict = dict
                    if let topVC = UIApplication.getTopViewController() {
                        topVC.navigationController?.present(vc, animated: true, completion: nil)
                    }
                }
    }
    
    //MARK:- API METHODS-
    func SetLastActiveAppDate() {
                   // view.showProgress()
    //                let header: HTTPHeaders = [
    //                    //            "Username": "sdsol",
    //                    //            "Password": "sdsol99",
    //                    "Authorization" : "application/json",
    //                    "Content-Type" : "application/x-www-form-urlencoded"
    //                ]
            //        let parameters: [String: Any] = ["UserName" : "kumarg@gmail.com", "UserPassword":"123456", "LoginType" : "0"]
                    let userid = UserDefaults.standard.string(forKey: kUserID)!
                    //let parameters: [String: Any] = ["userId" : userid]
        let dateInMilliseconds = Date().millisecondsSince1970
                   // netwoking.callPostApi(headers: header, apiMethod: "PostYesterdayScheduleAllApp", params: parameters)
        let param = "userId=\(String(describing: userid))&dateInMilliseconds=\(String(describing: dateInMilliseconds))"
                    
        print("param-",Date(milliseconds: dateInMilliseconds))
                    netwoking.callPostWithStr(apiFor: "LastActiveAppDate", parameters: param){ (response) in
                        print(kLogin)
                        print(param)
                        //self.view.dismissProgress()
                        switch response.result {
                            
                        case .success(_):
                            
                            
                            
                            print(response.result.value as Any)
                            
                            if let dic =  response.result.value as? [String : Any]
                            {
                                print(dic)
                            }
                        case .failure(let error):
                            print(error)
                        }
                }
    
    }
    
    //MARK: FOR FOREGROUND NOTIFICATIONS-
    
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        let userInfo = notification.request.content.userInfo
        
       
        
        // Print full message.
        print("forground app",userInfo)
        
        // Change this to your preferred presentation option
        completionHandler(UNNotificationPresentationOptions.alert)
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        // Print full message.

        
        print("tap on on forground app",userInfo)
        guard let notificationType = userInfo["Type"] as? String else {
            
                return
        }
        if notificationType == "EndTime" {

            self.handleEndTimeNotification(dict: userInfo as NSDictionary)
        }
        if notificationType == "GoalAchievement" {

            self.handleGoalAchievementNotification(dict: userInfo as NSDictionary)
        }
        if notificationType == "Upcoming" {

            let appName =  userInfo["AppName"] as! String
            let appNameUrl = "\(appName)://"
            let Url = NSURL(string: appNameUrl)
            if UIApplication.shared.canOpenURL(Url! as URL)
            {
                UIApplication.shared.open(Url! as URL)

            }
       }
        
        completionHandler()
    }
    // MARK: - Core Data stack

    lazy var persistentContainer: NSPersistentContainer = {
        /*
         The persistent container for the application. This implementation
         creates and returns a container, having loaded the store for the
         application to it. This property is optional since there are legitimate
         error conditions that could cause the creation of the store to fail.
        */
        let container = NSPersistentContainer(name: "U_Time")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                 
                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    // MARK: - Core Data Saving support

    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }

}

extension Date {
    var millisecondsSince1970:Int64 {
        return Int64((self.timeIntervalSince1970 * 1000.0).rounded())
    }

    init(milliseconds:Int64) {
        self = Date(timeIntervalSince1970: TimeInterval(milliseconds) / 1000)
    }
}
public extension UIApplication {
    class func getTopViewController(base: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {

        if let nav = base as? UINavigationController {
            return getTopViewController(base: nav.visibleViewController)

        } else if let tab = base as? UITabBarController, let selected = tab.selectedViewController {
            return getTopViewController(base: selected)

        } else if let presented = base?.presentedViewController {
            return getTopViewController(base: presented)
        }
        return base
    }
    

}


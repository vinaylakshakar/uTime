//
//  Constants.swift
//  ExploreMine
//
//  Created by Silstone on 01/11/19.
//  Copyright © 2019 SilstoneGroup. All rights reserved.
//

import Foundation

//MARK: Web Services
let kServerUrl:String = "https://imersia.co.nz"
//MARK: BASE URL
//let kBaseUrl:String = "http://ec2-54-81-231-35.compute-1.amazonaws.com/api/"
let kBaseUrl:String = "http://54.81.231.35:8002/api/"
//let kGoogleApiKey:String = "AIzaSyCZcnYNunmyEhWjUwxLDwd79te-hpBuKNQ"
//let kGoogleApiKey:String = "AIzaSyDibpS5a6q6hPH7Ze3F2ZMD4n8dBRgT080"
//let kGeobots:String = "geobots"
//let kChannels:String = "channels"
let kLogin:String = "Login"
let kFiles:String = "files"
let kMetaData:String = "metadata"
let kSessions:String = "sessions"
let kDeveloperId:String = "test"

//MARK: UserDefault Keys
let kUserdata = "USER_Data"
let kUserID:String = "USER_ID"
let kUserEmail:String = "email"
let kUserName:String = "userName"
let kUserPassword:String = "userPassword"
let klatitude:Double = 0.0
let klongitude:Double = 0.0
let kimgUrl:String = "abcimage"
let kcategoryID:String = "Category_ID"
let kcategory:String = "selectedCatSubcat"
let kcategoryimg:String = "selectedimgSubcat"
let isOnboardingComplete = "isOnboardingComplete"
let kemailwithapple:String = "Email"
//vinay here-
let kDeviceId:String = "DeviceId"
let kSubcategories:String = "selectedSubcategories"
let kuserSelectedApps:String = "userSelectedApps"
let kCategoryWithTime:String = "CategoryWithTime"
let kUserSession:String = "UserSession"
//MARK: General
let kAppName:String = "you time"
let kEmailValidation:String = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"

//MARK: Map style string

enum AppUseUrls: String {
    case rateAndReview = "itms-apps://itunes.apple.com/WebObjects/MZStore.woa/wa/viewContentsUserReviews?id=1488906457&onlyLatestVersion=true&pageNumber=0&sortOrdering=1&type=Purple+Software"
 
}

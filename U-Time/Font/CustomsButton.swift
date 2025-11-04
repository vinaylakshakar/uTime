//
//  CustomsButton.swift
//  TV Lakay
//
//  Created by eminence on 01/07/19.
//  Copyright © 2019 eminence. All rights reserved.
//

import UIKit

class CustomsButton:UIButton
{
    // if label.tag == 0 // regular
    // if label.tag == 1 // semibold
    // if label.tag == 2// bold
    // if label.tag == 3 // regular
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    func commonInit(){
        
        
        if self.tag == 0
        {
            self.titleLabel?.font  = UIFont(name: direction.regular.rawValue, size: (self.titleLabel?.font.pointSize)!)
            
        }
        else if self.tag == 1
        {
            self.titleLabel?.font   = UIFont(name: direction.semibold.rawValue, size: (self.titleLabel?.font.pointSize)!)
            
        }
        else if self.tag == 2
        {
            self.titleLabel?.font   = UIFont(name: direction.bold.rawValue, size: (self.titleLabel?.font.pointSize)!)
            
        }
        else if self.tag == 3
        {
            self.titleLabel?.font  = UIFont(name: direction.light.rawValue, size: (self.titleLabel?.font.pointSize)!)
            
        }
        else if self.tag == 4 {
            self.titleLabel?.font  = UIFont(name: direction.Medium.rawValue, size: (self.titleLabel?.font.pointSize)!)
            
        }
        else if self.tag == 5 {
                   self.titleLabel?.font  = UIFont(name: direction.Oblique.rawValue, size: (self.titleLabel?.font.pointSize)!)
                   
               }
        else if self.tag == 6 {
                   self.titleLabel?.font  = UIFont(name: direction.heavy.rawValue, size: (self.titleLabel?.font.pointSize)!)
                   
               }
       else if self.tag == 7{
                   self.titleLabel?.font  = UIFont(name: direction.black.rawValue, size: (self.titleLabel?.font.pointSize)!)
                   
               }
        else if self.tag == 8{
            self.titleLabel?.font  = UIFont(name: direction.robotomedium.rawValue, size: (self.titleLabel?.font.pointSize)!)
            
        }
        else if self.tag == 9{
            self.titleLabel?.font  = UIFont(name: direction.robotobold.rawValue, size: (self.titleLabel?.font.pointSize)!)
            
        }
    }
}

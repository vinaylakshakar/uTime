//
//  jhfjh.swift
//  TV Lakay
//
//  Created by eminence on 28/06/19.
//  Copyright © 2019 eminence. All rights reserved.
//

import UIKit

class CustomsLabel: UILabel
{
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
            self.font  = UIFont(name: "Avenir-LT-Std-35-Light", size: self.font.pointSize)
            
        }
        else if self.tag == 1
        {
            self.font  = UIFont(name: "Avenir-LT-Std-35-Light-Oblique", size: self.font.pointSize)
            
        }
        else if self.tag == 2
        {
            self.font  = UIFont(name: "Avenir-LT-Std-45-Book", size: self.font.pointSize)
            
        }
        else if self.tag == 3
        {
            self.font  = UIFont(name: "Avenir-LT-Std-55-Roman", size: self.font.pointSize)
            
        }
        else if self.tag == 4
        {
            self.font  = UIFont(name: "Avenir-LT-Std-65-Medium", size: self.font.pointSize)
            
        }
        else if self.tag == 5
        {
            self.font  = UIFont(name: "Avenir-LT-Std-65-Medium-Oblique", size: self.font.pointSize)
            
        }
        else if self.tag == 6
        {
            self.font  = UIFont(name: "Avenir-LT-Std-85-Heavy", size: 36.0)
            print(self.font.pointSize)
        }
        else if self.tag == 7
        {
            self.font  = UIFont(name: "Avenir-LT-Std-95-Black", size: self.font.pointSize)
        }
        else if self.tag == 8
        {
            self.font  = UIFont(name: "Roboto-Medium", size: self.font.pointSize)
            
        }
        else if self.tag == 9
        {
            self.font  = UIFont(name: "Roboto-Bold", size: self.font.pointSize)
            
        }
    }
}


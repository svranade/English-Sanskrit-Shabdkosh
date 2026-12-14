//
//  custombutton.swift
// 
//
//  Created by Sumedha Gogate on 2/14/18.
//  Copyright © 2018 Sumedha Gogate. All rights reserved.
//

import UIKit
@IBDesignable class custombutton: UIButton {
    @IBInspectable var cornerRadius:CGFloat = 30
        { didSet{
            self.layer.cornerRadius = cornerRadius}}
    @IBInspectable var borderWidth:CGFloat = 0.1
        { didSet{
            self.layer.borderWidth = borderWidth}}
    
}


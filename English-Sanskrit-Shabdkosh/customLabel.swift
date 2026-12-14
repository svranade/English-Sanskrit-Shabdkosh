//
//  customLabel.swift
//
//
//  Created by Sumedha Gogate on 1/21/18.
//  Copyright © 2018 Sumedha Gogate. All rights reserved.
//

import UIKit
@IBDesignable class customLabel: UILabel {
    @IBInspectable var cornerRadius:CGFloat = 30
        { didSet{
            self.layer.cornerRadius = cornerRadius}}
    @IBInspectable var borderWidth:CGFloat = 0.1
        { didSet{
            self.layer.borderWidth = borderWidth}}
    
}

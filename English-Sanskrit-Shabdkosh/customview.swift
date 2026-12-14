//
//  customview.swift
//  
//
//  Created by Sumedha Gogate on 2/14/18.
//  Copyright © 2018 Sumedha Gogate. All rights reserved.
//

import Foundation
import UIKit
@IBDesignable class customview: UIView {
    @IBInspectable var cornerRadius:CGFloat = 2
        { didSet{
            self.layer.cornerRadius = cornerRadius}}
    @IBInspectable var borderWidth:CGFloat = 1
        { didSet{
            self.layer.borderWidth = borderWidth}}
    @IBInspectable
    var borderColor: UIColor? {
        get {
            if let color = layer.borderColor {
                return UIColor(cgColor: color)
            }
            return nil
        }
        set {
            if let color = newValue {
                layer.borderColor = color.cgColor
            } else {
                layer.borderColor = nil
            }
        }
    }
    
    @IBInspectable
    var shadowRadius: CGFloat {
        get {
            return layer.shadowRadius
        }
        set {
            layer.shadowRadius = newValue
        }
    }
    
    @IBInspectable
    var shadowOpacity: Float {
        get {
            return layer.shadowOpacity
        }
        set {
            layer.shadowOpacity = newValue
        }
    }
    
    @IBInspectable
    var shadowOffset: CGSize {
        get {
            return layer.shadowOffset
        }
        set {
            layer.shadowOffset = newValue
        }
    }
    
    @IBInspectable
    var shadowColor: UIColor? {
        get {
            if let color = layer.shadowColor {
                return UIColor(cgColor: color)
            }
            return nil
        }
        set {
            if let color = newValue {
                layer.shadowColor = color.cgColor
            } else {
                layer.shadowColor = nil
            }
        }
    
    
    }
    
    
    
}

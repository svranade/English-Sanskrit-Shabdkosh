//
//  ViewController.swift
// 
//
//  Created by Sumedha Gogate on 12/13/17.
//  Copyright © 2017 Sumedha Gogate. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
        override func viewDidLoad() {
        super.viewDidLoad()
 
            print(getData(eng: "Wise"))

    }
    func getSwiftArrayFromPlist(name: String)->(Array<Dictionary<String,String>>)
    {  let path = Bundle.main.path(forResource: name, ofType: "plist")
        var arr : NSArray?
        arr = NSArray(contentsOfFile: path!)
      return (arr as? Array<Dictionary<String,String>>)!
    
    
    }
    func getData(eng:String)->(Array<[String:String]>)
    {
    
    let array = getSwiftArrayFromPlist(name: "sanskritdata")
        let NamePredicate = NSPredicate(format: "eng = %@", eng)
        return [array.filter {NamePredicate.evaluate(with: $0)}[0]]
    
    
    }
    
    
}


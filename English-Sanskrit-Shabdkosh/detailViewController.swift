//
//  detailViewController.swift
// 
//
//  Created by Sumedha Gogate on 2/11/18.
//  Copyright © 2018 Sumedha Gogate. All rights reserved.
//

import UIKit

class detailViewController: UIViewController {

    @IBOutlet weak var popview: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
      self.view.backgroundColor = UIColor.lightGray.withAlphaComponent(0.8)
       
       if (language == "English") {lang1.text = " English :"
       lang2.text = "संस्कृत :"
       shabd1 .text = message["eng"]
      shabd2.text = message["Sanskrit"]
       }
            else {lang1.text = "संस्कृत :"
        lang2.text = "English :"
        shabd2 .text = message["eng"]
        shabd1.text = message["Sanskrit"]
        }
        englishword.text = message["trans"]
        catagory1.text = catagorydisplay
        catagory2.text = message["cat2"]
       // englishword.text = message["eng"]
        
        
        // Do any additional setup after loading the view.
    }
    
    @IBOutlet weak var lang1: UILabel!

    @IBOutlet weak var englishword: UILabel!
    @IBOutlet weak var lang2: UILabel!
    @IBOutlet weak var shabd1: UILabel!
    @IBOutlet weak var shabd2: UILabel!
    @IBOutlet weak var catagory1: UILabel!
    
    @IBOutlet weak var catagory2: UILabel!
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func closeview(_ sender: Any) {
        
        self.view.removeFromSuperview()
    }

  
}

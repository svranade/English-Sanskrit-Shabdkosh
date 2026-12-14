//
//  dnyandeepViewController.swift
//  
//
//  Created by Sumedha Gogate on 2/20/18.
//  Copyright © 2018 Sumedha Gogate. All rights reserved.
//

import UIKit
import WebKit
class dnyandeepViewController: UIViewController{
    @IBOutlet weak var webview: UIWebView!

       override func viewDidLoad() {
        super.viewDidLoad()
        
        let urlString = URL(string: "http://www.sanskritdeepika.org/derf.html")
    let url1 = URLRequest(url: urlString!)
      webview.loadRequest(url1)
        
        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destinationViewController.
        // Pass the selected object to the new view controller.
    }
    */

}

//
//  englishViewController.swift
//  English Sanskrit Shabdkosh
//
//  Created by Sumedha Gogate on 3/13/18.
//  Copyright © 2018 Sumedha Gogate. All rights reserved.
//

import UIKit
var vishayrank = 0
var language = "Sanskrit"
var parameter = "अ"

var first = true
var writedata1 = [[String:String]]()
var message = [String:String]()
var catagorydisplay = ""
var message1 = ""
extension String {
    func beginsWith (str: String) -> Bool {
        if let range = self.range(of: str) {
            return range.lowerBound == self.startIndex
        }
        return false
    }
}

class englishViewController: UIViewController, UITableViewDataSource, UITableViewDelegate,UISearchBarDelegate
{
    
    var isSearching = false
    //  var firstAkshar  = ["अ","आ","इ","ई","उ","ऊ","ए","ऎ","ओ","अौ","अं","अः","ऋ","प्र","क","ख","ग","घ","च","छ","ज","झ","ट","ठ","ड","ढ","ण","त","थ","द","ध","न","प","फ","ब","भ","म","य","र","ल","व","श","ष","स","ह","ळ","क्ष","ज्ञ","त्र","श्र"]
    var sub = "अ"
    var groupTitle = ["निसर्ग","मानवी","सामाजिक","विज्ञान","व्याकरण","इतर"]
    @IBAction func start(_ sender: Any) {
        
        self.viewDidLoad()
        
        
    }
    var grouparray = [10,9,11,16,8,1]
    var subarray = [["Nature","निसर्ग","NAT"],["Amimals","प्राणी","ANI"],["Birds","पक्षी","BIR"],["Insects","कीटक","INS"],["Aquatic life","जलचर","AQ"],["Plants","वनस्पती","PLA"],["Plant Related","वनस्पतीजगत","PLR"],["Flowers","फुले","FLO"],["Fruits","फळे","FRU"],["Vegetables","भाज्या","VEG"],["Animal Related","प्राणीजगत","ANR"],
                    ["Human body","मानवी शरीर","HUM"],["Feelings","भावना","MND"],["Behaviour","वर्तन","BEH"],["Dress","पोषाख","DRE"],["Relation","नातेसंबंध","REL"],["Medical","वैद्यकीय","MED"],["Food","खाद्यपदार्थ","FOO"],["Kitchen", "स्वयंपाकघर","KIT"],["Households","गृहोपयोगी","HOU"],["Social","सामाजिक","SOC"],["Religion","धर्म","RLG"],["War","युद्ध","WAR"],["Sports","क्रीडा","SPO"],["Education","शिक्षण","EDU"],["Art","कला","ART"],["Literature","साहित्य","LIT"],["Entertainment","मनोरंजन","ENT"],["Commerce","व्यापार","COM"],["Government","शासकीय","GOV"],[ "Business","व्यवसाय","BUS"],
                    ["Sciences","विज्ञान","SCI"],["Quality","गुणधर्म","QTY"],["Time","वेळ","TIM"],["Minerals","खनिजे","MIN"],["Geography","भूगोल","GEO"],["Tastes","स्वाद","TAS"],["Colors","रंग","COL"],["Sound","आवाज","SOU"],["Mathematics","गणित","MAT"],["Numbers" ,"संख्या ","NUM"],["Technology","तंत्रज्ञान","TEC"],["Information" ,"माहिती","INF"],["Transport","वाहतुक","TRA"],["Tools","अवजारे","TOO"],["Machines","यंत्र","ENG"],
                    ["Construction" ,"बांधकाम","BUI"],
                    ["Grammer","व्याकरणविषयक","GRA"],["Adjective","विशेषण","ADJ"],["Adverb","क्रियाविशेषण अव्यय","ADV"],["Pronoun","सर्वनाम","PRO"],["Cojunction","अव्यय","CON"],["Verb","धातु","VER"],["General","इतर","MIS"]]
    var shabd = [[String:String]]()
    var x = 0
    
    var temp1 = [[String:String]]()
    var alpha = "1"
    var selectedAkshar = "अ"
    
    @IBOutlet weak var searchBar: UISearchBar!
    
    
    @IBOutlet weak var title2: UILabel!
    @IBOutlet weak var title1: UILabel!
    
    @IBOutlet weak var sideView: UIView!
    @IBOutlet weak var vishay: UILabel!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var leadingSideView: NSLayoutConstraint!
    
    @IBOutlet weak var tableView1: UITableView!
    @IBOutlet weak var centerTableview: UITableView!
    
    
    
    @IBOutlet weak var titleview: UIView!
    var viewShowing = false
    
    @IBOutlet weak var toolBar: UIToolbar!
    
    
    var insidelist = [String]()
    var filterData = [String]()
    @IBOutlet weak var startbutton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        if (first == false)
        {startbutton.alpha = 0.0
            titleview.isHidden = false}
        else {
            
        }
        
        get1()
        tableView1.dataSource = self
        tableView1.delegate = self
        centerTableview.dataSource = self
        centerTableview.delegate = self
        
        centerTableview.isHidden = false
        self.navigationController?.navigationBar.tintColor = UIColor.black
        
        self.navigationItem.titleView = self.searchBar
        self.searchBar.returnKeyType = UIReturnKeyType.done
        self.searchBar.enablesReturnKeyAutomatically = true
        self.searchBar.delegate = self
        
        
        
        self.centerTableview.tableFooterView = UIView()
        
    }
    
    
    @IBAction func search(_ sender: Any) {
        
        startbutton.alpha = 0.0
        if (searchBar.isHidden == true)
        { searchBar.isHidden = false
            
        }
        else { searchBar.text = nil
            // Remove focus from the search bar.
            searchBar.endEditing(true)
            self.isSearching = false
            searchBar.isHidden = true
        }
        
        
        
        
    }
    
    
    @IBAction func subject(_ sender: Any) {
        
        startbutton.alpha = 0.0
        isSearching = false
        searchBar.isHidden = true
        searchBar.resignFirstResponder()
        
        if(viewShowing){leadingSideView.constant = -100
            
            UIView.animate(withDuration: 0.3, animations: {
                self.view.setNeedsLayout()
            })
            
        }
        else {leadingSideView.constant = 0
            UIView.animate(withDuration: 0.3, animations: {
                self.view.setNeedsLayout()
                
            })
        }
        viewShowing = !viewShowing
        
        self.tableView1.reloadData()
        
        
    }
    
    
    @IBAction func languagechange(_ sender: Any) {
        var barButtonItems = self.toolBar.items!
        if language == "Sanskrit" {language = "english"
            barButtonItems[2].title = "<< संस्कृत -> English >>"
            self.toolBar.setItems(barButtonItems, animated: true)
            
        }
        else {language = "Sanskrit"
            barButtonItems[2].title = "<< English -> संस्कृत >>"
            
            self.toolBar.setItems(barButtonItems, animated: true)
            
        }
        if (language == "Sanskrit")
        {title1.text = "    English"
            title2.text = "    संस्कृत"}
        else {title2.text = "    English"
            title1.text = "    संस्कृत"}
        get1()
        
        
    }
    
    func colorForIndex(index: Int) -> Int {
        var val = 233
        
        if (index <= grouparray[0]) {  val = 209}
        else {
            if (index-grouparray[0] <= grouparray[1]) { val = 233}
            else {
                if (index-grouparray[0]-grouparray[1] <= grouparray[2]) { val = 209}
                else {
                    if (index-grouparray[0]-grouparray[1]-grouparray[2] <= grouparray[3] ) { val = 233}
                    else {
                        if (index-grouparray[0]-grouparray[1]-grouparray[2]-grouparray[3] <= grouparray[4]) { val = 209}}}}}
        
        return (val)
    }
    
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int
    {
        if (tableView == self.tableView1) { return subarray.count}
        else {return temp1.count
            
        }
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath1: IndexPath) -> UITableViewCell {
        
        if (tableView == self.tableView1)
        {
            let abc = tableView.dequeueReusableCell(withIdentifier: "abcd") as UITableViewCell!
            abc?.contentView.backgroundColor = UIColor(red: 254.0/255.0, green: CGFloat(colorForIndex(index: indexPath1.row))/255.0, blue: 189.0/255.0, alpha: 1.0)
            let mylabel = abc?.viewWithTag(300) as! UILabel
            if (language == "english") {mylabel.text = subarray[indexPath1.row][0]}
            else {mylabel.text = subarray[indexPath1.row][0]}
            return abc!
        }
        else
            
        {
            
            let bcd = tableView.dequeueReusableCell(withIdentifier: "item") as UITableViewCell!
            let mylabel1 = bcd?.viewWithTag(100) as! UILabel
            let mylabel2 = bcd?.viewWithTag(200) as! UILabel
            
            
            if (language == "english")
            {mylabel1.text = temp1[indexPath1.row]["eng"]
                mylabel2.text = "     "+temp1[indexPath1.row]["Sanskrit"]!+" "+temp1[indexPath1.row]["cat2"]!
            }
            else {
                mylabel1.text = temp1[indexPath1.row]["Sanskrit"]!+" "+temp1[indexPath1.row]["cat2"]!
                mylabel2.text = "     "+temp1[indexPath1.row]["eng"]!
            }
            
            return bcd!
            
            
        }
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath1: IndexPath)
    {
        if (tableView == self.tableView1)
        { sub = subarray[indexPath1.row][2]
            alpha = "0"
            leadingSideView.constant = -100
            viewShowing = false
            vishayrank = indexPath1.row
            //  vishay.text = subarray[indexPath1.row][1]
            get1()
        }
        else {
            catagorydisplay = temp1[indexPath1.row]["cat1"]!
            for i in subarray
            {if (i[2] == catagorydisplay)
            { catagorydisplay = i[1] }
            }
            
            message = temp1[indexPath1.row]
            
            
            DispatchQueue.main.async(execute: {
                
                if (self.isSearching == false)  {self.createpopover()}
            })
            
        }
    }
    
    func createpopover(){
        
        let Popovervc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "popupdetail")as! detailViewController
        self.addChildViewController(Popovervc)
        Popovervc.view.frame = self.view.frame
        self.view.addSubview(Popovervc.view)
        Popovervc.didMove(toParentViewController: self)
        
        
    }
    
    
    func get1()
    {
        if (language == "Sanskrit")
        {title1.text = "    English"
            title2.text = "    संस्कृत"}
        else {title2.text = "    English"
            title1.text = "    संस्कृत"}
        // temp1.removeAll()
        if isConnectedToInternet()
        {
            /*  let txtAppend = sub.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed)
             
             if (alpha == "1") {
             sub = txtAppend!
             }*/
            if (first == true)
            {  navigationItem.title = "शब्दकोश"
                sub = selectedAkshar
                first = false
                
                self.readdatafirst()
                
            }
                
                
            else
            {temp1.removeAll()
            }
            if (alpha == "1") {
                vishay.text = "results:"+String(temp1.count)
                
                
                if (first == false)
                {sub = parameter}
                
                
                for eachShabd in writedata1
                {  if (language == "english")
                { if (eachShabd["eng"]!.hasPrefix(sub) == true)
                {
                    
                    temp1.append(eachShabd)
                    }
                }else
                { if (eachShabd["Sanskrit"]!.hasPrefix(sub) == true)
                {
                    
                    temp1.append(eachShabd)
                    
                    }
                    
                    }
                }
                if (alpha == "1") {
                    vishay.text = sub+"..."}
            }
            if (alpha == "0")
                
            {
                
                vishay.text = subarray[vishayrank][0]
                for eachShabd in writedata1
                {
                    if  (eachShabd["cat1"]) == sub
                    {
                        
                        temp1.append(eachShabd)
                    }
                }
            }
            if (language == "english")
            {
                
                temp1 = temp1.sorted(by:  {$0["english"]! < $1["english"]!})}
            else
            { temp1 = temp1.sorted(by:  {$0["Sanskrit"]! < $1["Sanskrit"]!})}
            
        }
            
        else {
            // DispatchQueue.main.async
            //  {
            let alert = UIAlertController(title: "network error", message: "RETRY", preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "ok", style: .cancel, handler: nil))
            
            self.present(alert, animated: true)
            //   }
            
            print ("network error")
            //return
            
        }
        self.centerTableview.reloadData()
        activityIndicator.stopAnimating()
        
        
        leadingSideView.constant = -100
        UIView.animate(withDuration: 0.3, animations: {
            self.view.setNeedsLayout()
        })
        
        
    }
    func isConnectedToInternet() -> Bool {
        let hostname = "google.com"
        
        let hostinfo = gethostbyname2(hostname, AF_INET6)//AF_INET6
        if hostinfo != nil {
            return true // internet available
        }
        return false // no internet
    }
    
    
    
    func getSwiftArrayFromPlist(name: String)->(Array<Dictionary<String,String>>)
    {  let path = Bundle.main.path(forResource: name, ofType: "plist")
        var arr : NSArray?
        arr = NSArray(contentsOfFile: path!)
        return (arr as? Array<Dictionary<String,String>>)!
        
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        
    }
    
    
    func readdatafirst()
    {
        self.activityIndicator.startAnimating()
        guard let url = URL(string: "http://sanskritdeepika.org/englishshabdkoshdata.php") else {
            return}
        
        
        let task = URLSession.shared.dataTask(with:url, completionHandler: {(data,response,error) in
            if response != nil
            {
                // print(response!)
            }
            else {
                // DispatchQueue.main.async
                //  {
                let alert = UIAlertController(title: "network error", message: "Try Later!", preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "ok", style: .cancel, handler: nil))
                self.present(alert, animated: true)
                //  }
                
                print ("network error")
                
                return
            }
            
            if let content = data
            { //print(content)
                
                do
                {
                    if let dict = try? JSONSerialization.jsonObject(with: content, options: .allowFragments)as? NSDictionary
                    {
                        if let res = dict!.value(forKey: "res") as? NSArray {
                            for result in res{
                                if let resdict = result as? NSDictionary
                                {  writedata1.append(resdict as! [String : String])
                                }
                            }
                            // print (writedata1.count)
                            
                        }
                        
                    }
                    
                }
                
            }
            
        })
        task.resume()
        //  print (writedata1.count)
        self.activityIndicator.stopAnimating()
    }
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchBar.text = nil
        alpha = "1"
        isSearching = true
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        
        parameter = searchBar.text!
        
        searchBar.endEditing(true)
        searchBar.isHidden = true
        get1()
        self.isSearching = false
        searchBar.resignFirstResponder()
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchtext: String )
    {
        if searchBar.text == nil || searchBar.text == "" {
            isSearching = false
            searchBar.endEditing(true)
            
        }
        else
        {
            isSearching = true
            filterData = insidelist.filter{ (text1:String) -> Bool in
                if text1.beginsWith(str: self.searchBar.text!) == true {return true}
                    
                else {return false}
            }
            
            
            
        }
        
        
        
        
        
        
    }
    
    
    
}






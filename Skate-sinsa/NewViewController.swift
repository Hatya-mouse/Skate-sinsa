//
//  NewViewController.swift
//  Skate-sinsa
//
//  Created by Shuntaro Kasatani on 2020/12/31.
//

import UIKit

class NewViewController: UIViewController {
    
    @IBOutlet var sensyuName: UITextField!
    @IBOutlet var segmentedControl: UISegmentedControl!
    
    var name: String = ""
    var preVC: HomeViewController? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func cancel(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func addWaza(_ sender: Any) {
        name = sensyuName.text!
        if segmentedControl.selectedSegmentIndex == 0 { // 男
            if var array = UserDefaults.standard.stringArray(forKey: "otokonames") {
                array.append(name)
                UserDefaults.standard.set(array, forKey: "otokonames")
            } else {
                UserDefaults.standard.set([name], forKey: "otokonames")
            }
        } else {
            if var array = UserDefaults.standard.stringArray(forKey: "onnanames") {
                array.append(name)
                UserDefaults.standard.set(array, forKey: "onnanames")
            } else {
                UserDefaults.standard.set([name], forKey: "onnanames")
            }
        }
        let controller = preVC!
        if let array = UserDefaults.standard.stringArray(forKey: "otokonames") {
            controller.players = array
            controller.otokos = array
        }
        if let array = UserDefaults.standard.stringArray(forKey: "onnanames") {
            controller.players.append(contentsOf: array)
            controller.onnas = array
        }
        controller.tableView.reloadData()
        dismiss(animated: true, completion: nil)
    }
    
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

//
//  SelectSeibetuViewController.swift
//  人形スケート
//
//  Created by Shuntaro Kasatani on 2021/01/02.
//

import UIKit

class SelectSeibetuViewController: UIViewController {
    
    @IBOutlet var segment: UISegmentedControl!
    
    var preVC: HomeViewController? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func ok(_ sender: Any) {
        if segment.selectedSegmentIndex == 0 {
            dismiss(animated: true, completion: { self.preVC!.showRank("otoko") })
        } else {
            dismiss(animated: true, completion: { self.preVC!.showRank("onna") })
        }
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

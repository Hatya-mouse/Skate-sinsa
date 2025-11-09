//
//  RootViewController.swift
//  人形スケート
//
//  Created by Shuntaro Kasatani on 2021/01/06.
//

import UIKit

public let SoftwareRestartNotification = Notification.Name("MySoftwareRestartNotification")

class RootViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(handleSoftwareResetNotification(_:)), name: SoftwareRestartNotification, object: nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let mainStoryboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        if let firstViewController = mainStoryboard.instantiateInitialViewController() {
            firstViewController.modalTransitionStyle = .crossDissolve
            present(firstViewController, animated: true, completion: nil)
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    @objc func handleSoftwareResetNotification(_ notification: Notification) {
        // RootViewControllerがpresentしたfirstViewControllerがdismissされる
        dismiss(animated: true)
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

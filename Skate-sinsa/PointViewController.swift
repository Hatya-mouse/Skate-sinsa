//
//  PointViewController.swift
//  人形スケート
//
//  Created by Shuntaro Kasatani on 2021/01/01.
//

import UIKit

class PointViewController: UIViewController {
    
    @IBOutlet var sensyuName: UILabel!
    @IBOutlet var pointLabel: UILabel!
    @IBOutlet var minusPointLabel: UILabel!
    @IBOutlet var addPoint: UILabel!
    
    var sensyu: String!
    var point: Double = 0.0
    var minusPoint: Double = 0.0
    var seibetu: String!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationItem.title = sensyu + "選手の点数"
        sensyuName.text = sensyu + "選手の点数"
        pointLabel.text = String(point)
        minusPointLabel.text = String(minusPoint)
        addPoint.text = String(point + minusPoint)
        UserDefaults.standard.setValue(point, forKey: sensyu + "選手")
        if var mouyatta = UserDefaults.standard.stringArray(forKey: "mouyatta") {
            mouyatta.append(sensyu)
            UserDefaults.standard.setValue(mouyatta, forKey: "mouyatta")
        } else {
            UserDefaults.standard.setValue([sensyu], forKey: "mouyatta")
        }
    }
    
    
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        let controller = segue.destination as! RankViewController
        // Pass the selected object to the new view controller.
        controller.seibetu = seibetu
    }
    
}

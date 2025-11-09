//
//  RankViewController.swift
//  人形スケート
//
//  Created by Shuntaro Kasatani on 2021/01/01.
//

import UIKit

struct PointSet {
    var point: Double = 0.0
    var name: String = ""
    var rank: Int = 0
}

class RankViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var points: [Double] = []
    var players: [String] = []
    var sets: [PointSet] = []
    var seibetu: String!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view
        if seibetu == "otoko" {
            if let names = UserDefaults.standard.stringArray(forKey: "otokonames") {
                players = names
                if players.count > 0 {
                    for player in players {
                        let point = UserDefaults.standard.double(forKey: player + "選手")
                        points.append(point)
                    }
                    for i in 0...players.count - 1 {
                        sets.append(PointSet(point: points[i], name: players[i]))
                    }
                }
            }
        } else {
            if let names = UserDefaults.standard.stringArray(forKey: "onnanames") {
                players = names
                if players.count > 0 {
                    for player in players {
                        let point = UserDefaults.standard.double(forKey: player + "選手")
                        points.append(point)
                    }
                    for i in 0...players.count - 1 {
                        sets.append(PointSet(point: points[i], name: players[i]))
                    }
                }
            }
        }
        if sets.count > 1 {
            var sorted = sets.sorted(by: {$0.point > $1.point})
            for i in 1...sorted.count {
                sorted[i - 1].rank = i
            }
            sets = sorted
            if !UserDefaults.standard.bool(forKey: "gyakuView") {
                sets.reverse()
            }
        }
    }
    
    @IBAction func back(_ sender: Any) {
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

extension RankViewController {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sets.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.backgroundColor = .systemBackground
        if let rank = cell.viewWithTag(1) as? UILabel {
            rank.text = String(sets[indexPath.row].rank)
            if let player = cell.viewWithTag(2) as? UILabel {
                player.text = sets[indexPath.row].name
                if let pointLabel = cell.viewWithTag(3) as? UILabel {
                    pointLabel.text = String(sets[indexPath.row].point)
                    rank.textColor = .label
                    player.textColor = .label
                    pointLabel.textColor = .label
                    if sets[indexPath.row].rank < 4 {
                        if sets[indexPath.row].rank < 3 {
                            rank.textColor = .black
                            player.textColor = .black
                            pointLabel.textColor = .black
                            if sets[indexPath.row].rank < 2 { // 一位
                                cell.backgroundColor = UIColor(named: "1Color")
                            } else { // 二位
                                cell.backgroundColor = UIColor(named: "2Color")
                            }
                        } else { // 三位
                            cell.backgroundColor = UIColor(named: "3Color")
                        }
                    }
                }
            }
        }
        return cell
    }
}

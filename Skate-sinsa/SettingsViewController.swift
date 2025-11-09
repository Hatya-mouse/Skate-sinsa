//
//  SettingsViewController.swift
//  人形スケート
//
//  Created by Shuntaro Kasatani on 2021/01/03.
//

import UIKit

class SettingsViewController: UITableViewController {
    
    @IBOutlet weak var gyaku: UISwitch!
    @IBOutlet weak var check: UISwitch!
    
    var preVC: HomeViewController? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        var toggleCheck: Bool = UserDefaults.standard.bool(forKey: "showCheck")
        var toggleGyaku: Bool = UserDefaults.standard.bool(forKey: "gyakuView")
        toggleCheck.toggle()
        toggleGyaku.toggle()
        check.setOn(toggleCheck, animated: false)
        gyaku.setOn(toggleGyaku, animated: false)
    }
    
    @IBAction func gyaku(_ sender: Any) {
        var bool = UserDefaults.standard.bool(forKey: "gyakuView")
        bool.toggle()
        UserDefaults.standard.set(bool, forKey: "gyakuView")
    }
    
    @IBAction func showCheck(_ sender: Any) {
        var bool = UserDefaults.standard.bool(forKey: "showCheck")
        bool.toggle()
        UserDefaults.standard.set(bool, forKey: "showCheck")
    }
    
    override func dismiss(animated flag: Bool, completion: (() -> Void)? = nil) {
        preVC!.tableView.reloadData()
        super.dismiss(animated: flag, completion: completion)
    }
    
    @IBAction func ok(_ sender: Any) {
        dismiss(animated: true)
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.section == 1 && indexPath.row == 0 {
            let alert = UIAlertController(
                title: "本当に順位をリセットしますか?",
                message: "この操作は取り消せません。",
                preferredStyle: .alert
            )
            alert.addAction(
                UIAlertAction(
                    title: "リセット",
                    style: .destructive,
                    handler: { _ in
                        for player in self.preVC!.players {
                            UserDefaults.standard.removeObject(forKey: player + "選手")
                        }
                        UserDefaults.standard.removeObject(forKey: "mouyatta")
                        let alert2 = UIAlertController(
                            title: "順位がリセットされました。",
                            message: "",
                            preferredStyle: .alert
                        )
                        alert2.addAction(
                            UIAlertAction(
                                title: "閉じる",
                                style: .default,
                                handler: { _ in
                                    tableView.deselectRow(at: indexPath, animated: .random())
                                }
                            )
                        )
                        self.present(alert2, animated: true)
                    }
                )
            )
            alert.addAction(
                UIAlertAction(
                    title: "キャンセル",
                    style: .cancel
                )
            )
            present(alert, animated: true)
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

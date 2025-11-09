//
//  HomeViewController.swift
//  Skate-sinsa
//
//  Created by Shuntaro Kasatani on 2021/01/01.
//

import UIKit

class HomeViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    
    var players = [String]()
    var otokos = [String]()
    var onnas = [String]()
    var selectedSeibetu: String = ""
    
    var playerIndex: IndexPath? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        if let array = UserDefaults.standard.stringArray(forKey: "otokonames") {
            players = array
            otokos = array
        }
        if let array = UserDefaults.standard.stringArray(forKey: "onnanames") {
            players.append(contentsOf: array)
            onnas = array
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if let array = UserDefaults.standard.stringArray(forKey: "otokonames") {
            players = array
            otokos = array
        }
        if let array = UserDefaults.standard.stringArray(forKey: "onnanames") {
            players.append(contentsOf: array)
            onnas = array
        }
        tableView.reloadData()
    }
    
    // MARK: - Navigation
    
    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let indexPath = tableView.indexPathForSelectedRow {
            if segue.identifier == "startSinsa" {
                // Get the new view controller using segue.destination.
                let controller = segue.destination as! ViewController
                // Pass the selected object to the new view controller.
                controller.sensyu = players[indexPath.row]
                if let otokos = UserDefaults.standard.stringArray(forKey: "otokonames") {
                    if otokos.contains(players[indexPath.row]) {
                        controller.seibetu = "otoko"
                    } else {
                        controller.seibetu = "onna"
                    }
                }
            }
        } else if segue.identifier == "new" {
            let controller = segue.destination as! NewViewController
            controller.preVC = self
        } else if segue.identifier == "showRank" {
            let controller = segue.destination as! RankViewController
            controller.seibetu = selectedSeibetu
        } else if segue.identifier == "selectSeibetu" {
            let controller = segue.destination as! SelectSeibetuViewController
			controller.preferredContentSize = CGSize(width: 300, height: 90)
            controller.preVC = self
        } else if segue.identifier == "showSettings" {
            let navigationController = segue.destination as! UINavigationController
            let controller = navigationController.viewControllers[0] as! SettingsViewController
            controller.preVC = self
        }/* else if segue.identifier == "autoSinsa" {
            let controller = segue.destination as! VisionObjectRecognitionViewController
            if let indexPath = playerIndex {
                controller.sensyu = players[indexPath.row]
                if let otokos = UserDefaults.standard.stringArray(forKey: "otokonames") {
                    if otokos.contains(players[indexPath.row]) {
                        controller.seibetu = "otoko"
                    } else {
                        controller.seibetu = "onna"
                    }
                }
            }
        }*/
    }
    
    // MARK: - Actions
    
    func showRank(_ seibetu: String) {
        selectedSeibetu = seibetu
        performSegue(withIdentifier: "showRank", sender: nil)
    }
    
}

extension HomeViewController {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return players.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        if let label = cell.viewWithTag(1) as? UILabel {
            label.text = players[indexPath.row] + "選手"
        }
        if let check = cell.viewWithTag(2) as? UIImageView {
            check.isHidden = true
            if !UserDefaults.standard.bool(forKey: "showCheck") {
                if let mouyatta = UserDefaults.standard.stringArray(forKey: "mouyatta") {
                    if mouyatta.contains(players[indexPath.row]) {
                        check.isHidden = false
                    } else {
                        check.isHidden = true
                    }
                }
            }
        }
        return cell
    }
    
    func resetError() {
        let alert2 = UIAlertController(
            title: "選手のリセットに失敗しました。",
            message: "選手のリセットに失敗しました。選択された選手がまだ演技を終了していないか、選手が削除されている可能性があります。チェックマークが表示されている場合は、Appを再起動して、もう一度お試しください。",
            preferredStyle: .alert
        )
        alert2.addAction(
            UIAlertAction(
                title: "閉じる",
                style: .default
            )
        )
        self.present(alert2, animated: true)
    }
    
    func tableView(_ tableView: UITableView, contextMenuConfigurationForRowAt indexPath: IndexPath, point: CGPoint) -> UIContextMenuConfiguration? {
        let actionProvider: ([UIMenuElement]) -> UIMenu? = { _ in
            let delete = UIAction(title: "削除", image: UIImage(systemName: "trash"), attributes: .destructive) { _ in
                // some action
				let alert = UIAlertController(
					title: "本当に選手をリセットしますか?",
					message: "この選手を削除してもよろしいですか? この選手を削除すると、この選手の点数などの記録もすべて削除されます。この操作は取り消せません。",
					preferredStyle: .alert
				)
				alert.addAction (
					UIAlertAction (
						title: "削除",
						style: .destructive,
						handler: { _ in
							if self.otokos.count > indexPath.row { // 男
								if var array = UserDefaults.standard.stringArray(forKey: "otokonames") {
									array.remove(at: indexPath.row)
									self.otokos.remove(at: indexPath.row)
									UserDefaults.standard.setValue(array, forKey: "otokonames")
								}
								self.players.remove(at: indexPath.row)
								tableView.deleteRows(at: [indexPath], with: .automatic)
							} else { // 女
								if var array = UserDefaults.standard.stringArray(forKey: "onnanames") {
									array.remove(at: indexPath.row - self.otokos.count)
									self.onnas.remove(at: indexPath.row - self.otokos.count)
									UserDefaults.standard.setValue(array, forKey: "onnanames")
								}
								self.players.remove(at: indexPath.row)
								tableView.deleteRows(at: [indexPath], with: .automatic)
							}
						}
					)
				)
				alert.addAction(UIAlertAction(title: "キャンセル", style: .cancel, handler:  nil))
				self.present(alert, animated: true, completion: nil)
            }
            let reset = UIAction(title: "この選手をリセット", image: UIImage(systemName: "arrow.clockwise")) { _ in
                let alert = UIAlertController(
                    title: "本当に選手をリセットしますか?",
                    message: "この選手をリセットすると、選手の点数などのデータが全て削除されます。選手自体は削除されません。この操作は取り消せません。",
                    preferredStyle: .alert
                )
                alert.addAction(
                    UIAlertAction(
                        title: "リセット",
                        style: .destructive,
                        handler: { _ in
                            UserDefaults.standard.removeObject(forKey: self.players[indexPath.row] + "選手")
                            if var array = UserDefaults.standard.stringArray(forKey: "mouyatta") {
                                if let index = array.firstIndex(of: self.players[indexPath.row]) {
                                    array.remove(at: index)
                                    UserDefaults.standard.setValue(array, forKey: "mouyatta")
                                    tableView.reloadData()
                                } else {
                                    tableView.deselectRow(at: indexPath, animated: .random())
                                    self.resetError()
                                }
                            } else {
                                tableView.deselectRow(at: indexPath, animated: .random())
                                self.resetError()
                            }
                            let alert2 = UIAlertController(
                                title: "選手がリセットされました。",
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
                self.present(alert, animated: true)
            }
            let auto = UIAction(title: "自動で審査") { _ in
                self.playerIndex = indexPath
                self.performSegue(withIdentifier: "autoSinsa", sender: nil)
            }
            return UIMenu(title: self.players[indexPath.row] + "選手", image: nil, identifier: nil, children: [delete, reset, auto])
        }
        return UIContextMenuConfiguration(identifier: nil, previewProvider: nil, actionProvider: actionProvider)
    }
}

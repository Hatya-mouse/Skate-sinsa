//
//  ViewController.swift
//  Skate-sinsa
//
//  Created by Shuntaro Kasatani on 2020/12/31.
//

import UIKit
import AVFoundation

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var pointLabel: UILabel!
    
    var waza: [String] = [
        "たて向きアクセル",
        "よこ向きアクセル",
        "アクセルパチ",
        "アクセル2回パチ",
        "アクセル3回パチ",
        "すべる",
        "しっぽまげ",
        "足うしろ向き",
        "足うしろ向きストップ",
        "しっぽスピン",
        "かおもちスピン",
        "ジャンプ",
        "手もちジャンプ",
        "てんじょうつき",
        "ひっくり返り",
        "うしろ向きこけ おき上がれない",
        "まえ向きこけ おき上がれない",
        "こけ すぐにおき上がれる",
        "ふくをぬいだ",
        "ふくがぬげた",
        "キャッチ"
    ]
	
	var wazaImages: [UIImage] = []
	
    var points: [Double] = [
        20,
        16.5,
        28.5,
        30,
        33,
        1,
        10,
        10,
        1.5,
        6,
        8.5,
        10,
        5,
        5,
        7.5,
        -4.5,
        -7.5,
        -2,
        5,
        -5,
        5
    ]
    
    var point: Double = 0.0
    var oldPoint: Double = 0.0
    var minusPoint: Double = 0.0
    var sensyu: String!
    var akuseruKaisu: Int = 0
    
    var seibetu: String!
    
    // デバイスからの入力と出力を管理するオブジェクトの作成
    var captureSession = AVCaptureSession()
    
    // カメラデバイスそのものを管理するオブジェクトの作成
    // メインカメラの管理オブジェクトの作成
    var mainCamera: AVCaptureDevice?
    // インカメの管理オブジェクトの作成
    var innerCamera: AVCaptureDevice?
    // 現在使用しているカメラデバイスの管理オブジェクトの作成
    var currentDevice: AVCaptureDevice?
    // キャプチャーの出力データを受け付けるオブジェクト
    var photoOutput: AVCapturePhotoOutput?
    // プレビュー表示用のレイヤ
    var cameraPreviewLayer: AVCaptureVideoPreviewLayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        setupCaptureSession()
        setupDevice()
        setupInputOutput()
        setupPreviewLayer()
        captureSession.startRunning()
        
        tableView.delegate = self
        tableView.dataSource = self
        
        pointLabel.text = "0.0"
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationItem.title = sensyu + "選手の審査"
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showPoint" {
            let controller = segue.destination as! PointViewController
            if minusPoint == 0 {
                point += 5
            }
            controller.sensyu = sensyu
            controller.point = point
            controller.minusPoint = minusPoint
            controller.seibetu = seibetu
        }
    }
    
    // カメラの画質の設定
    func setupCaptureSession() {
        captureSession.sessionPreset = AVCaptureSession.Preset.photo
    }
    
    // デバイスの設定
    func setupDevice() {
        // カメラデバイスのプロパティ設定
        let deviceDiscoverySession = AVCaptureDevice.DiscoverySession(deviceTypes: [AVCaptureDevice.DeviceType.builtInWideAngleCamera], mediaType: AVMediaType.video, position: AVCaptureDevice.Position.unspecified)
        // プロパティの条件を満たしたカメラデバイスの取得
        let devices = deviceDiscoverySession.devices
        
        for device in devices {
            if device.position == AVCaptureDevice.Position.back {
                mainCamera = device
            } else if device.position == AVCaptureDevice.Position.front {
                innerCamera = device
            }
        }
        // 起動時のカメラを設定
        currentDevice = mainCamera
    }
    
    // 入出力データの設定
    func setupInputOutput() {
        do {
            // 指定したデバイスを使用するために入力を初期化
            let captureDeviceInput = try AVCaptureDeviceInput(device: currentDevice!)
            // 指定した入力をセッションに追加
            captureSession.addInput(captureDeviceInput)
            // 出力データを受け取るオブジェクトの作成
            photoOutput = AVCapturePhotoOutput()
            // 出力ファイルのフォーマットを指定
            photoOutput!.setPreparedPhotoSettingsArray([AVCapturePhotoSettings(format: [AVVideoCodecKey : AVVideoCodecType.jpeg])], completionHandler: nil)
            captureSession.addOutput(photoOutput!)
        } catch {
            print(error)
        }
    }
    
    // カメラのプレビューを表示するレイヤの設定
    func setupPreviewLayer() {
        // 指定したAVCaptureSessionでプレビューレイヤを初期化
        self.cameraPreviewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        // プレビューレイヤが、カメラのキャプチャーを縦横比を維持した状態で、表示するように設定
        self.cameraPreviewLayer?.videoGravity = AVLayerVideoGravity.resizeAspectFill
        // プレビューレイヤの表示の向きを設定
        self.cameraPreviewLayer?.connection?.videoOrientation = AVCaptureVideoOrientation.landscapeRight
        
        var frame = view.frame
        frame.size.width = frame.size.width / 2
        self.cameraPreviewLayer?.frame = frame
        self.view.layer.insertSublayer(self.cameraPreviewLayer!, at: 0)
    }
    
    // MARK: - UITableViewDelegate, UITableViewDataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return waza.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        if let title = cell.viewWithTag(1) as? UILabel {
            title.text = waza[indexPath.row]
        }
        if let point = cell.viewWithTag(2) as? UILabel {
            point.text = String(points[indexPath.row]) + "点"
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        point += points[indexPath.row]
        if indexPath.row < 2 {
            akuseruKaisu += 1
            if akuseruKaisu > 10 {
                point -= 10
                minusPoint += 10
            }
        }
        if oldPoint > point {
            minusPoint += oldPoint - point
        }
        oldPoint = point
        pointLabel.text = String(point)
    }
    
}


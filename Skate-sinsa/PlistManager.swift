//
//  PlistManager.swift
//  Skate-sinsa
//
//  Created by Shuntaro Kasatani on 2020/12/31.
//

import Foundation

class PlistManager {
    var data: [Any]?
    init(_ array: [Any]) {
        data = array
    }
    func load(_ fileName: String) -> Bool {
        //NSArrayとして読み込む
        let manager = FileManager.default
        let documentDir = manager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let url = documentDir.appendingPathComponent(fileName)
        if let plist = NSArray(contentsOfFile: url.path) as? [Any] {
            data = plist
            return true
        }
        return false
    }
    func write(to: String, fileName: String) {
        let array = NSArray(array: data!)
        array.write(to: URL(fileURLWithPath: NSHomeDirectory() + "/Documents/\(fileName)"), atomically: true)
    }
}

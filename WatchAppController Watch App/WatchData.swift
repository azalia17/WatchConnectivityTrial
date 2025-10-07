//
//  WatchData.swift
//  WatchAppController Watch App
//
//  Created by Azalia Amanda on 06/10/25.
//

import Foundation

struct WatchData: Identifiable, Hashable, Codable {
    var gyroX: Double
    var gyroY: Double
    var gyroZ: Double
    var accelX: Double
    var accelY: Double
    var accelZ: Double
    var id: String { UUID().uuidString }
    
    static var mockData: [WatchData] {
        [
            WatchData(gyroX: 0.0, gyroY: 0.0, gyroZ: 0.0, accelX: 0.0, accelY: 0.0, accelZ: 0.0)
        ]
    }
}

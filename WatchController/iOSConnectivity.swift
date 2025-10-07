//
//  WatchConnector.swift
//  WatchController
//
//  Created by Azalia Amanda on 06/10/25.
//

import Foundation
import WatchConnectivity

class iOSConnectivity: NSObject, WCSessionDelegate, ObservableObject {
    static let shared = iOSConnectivity()
    
    @Published var latestAccel: [String: Double] = [:]
    @Published var latestGyro: [String: Double] = [:]
    @Published var tapCount: Int = 0 // 👈 New

    
    private override init() {
        super.init()
        if WCSession.isSupported() {
            let session = WCSession.default
            session.delegate = self
            session.activate()
        }
    }
    
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        if let accel = message["accel"] as? [String: Double],
           let gyro = message["gyro"] as? [String: Double] {
            DispatchQueue.main.async {
                self.latestAccel = accel
                self.latestGyro = gyro
                print("📡 Received motion data:", accel, gyro)
            }
        }
        
        // 👇 Detect double tap signal from Watch
        if message["doubleTap"] as? Bool == true {
            DispatchQueue.main.async {
                self.tapCount += 1
                print("✅ Double tap detected! Total count: \(self.tapCount)")
            }
        }
    }
    
    func sessionDidBecomeInactive(_ session: WCSession) {}
    func sessionDidDeactivate(_ session: WCSession) {}
    func sessionReachabilityDidChange(_ session: WCSession) {}
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {}
}

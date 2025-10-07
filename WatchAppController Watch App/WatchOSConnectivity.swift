//
//  WatchToiOSConnector.swift
//  WatchAppController Watch App
//
//  Created by Azalia Amanda on 06/10/25.
//

import Foundation
import WatchConnectivity
import CoreMotion

class WatchOSConnectivity: NSObject, WCSessionDelegate {
    static let shared = WatchOSConnectivity()
    
    private override init() {
        super.init()
        if WCSession.isSupported() {
            let session = WCSession.default
            session.delegate = self
            session.activate()
        }
    }
    
    // ✅ Send full motion data
    func sendMotionData(accel: CMAcceleration, gyro: CMRotationRate) {
        guard WCSession.default.isReachable else { return }
        
        let payload: [String: Any] = [
            "accel": ["x": accel.x, "y": accel.y, "z": accel.z],
            "gyro": ["x": gyro.x, "y": gyro.y, "z": gyro.z],
            "timestamp": Date().timeIntervalSince1970
        ]
        
        WCSession.default.sendMessage(payload, replyHandler: nil) { error in
            print("❌ Motion data send failed: \(error.localizedDescription)")
        }
    }

    // ✅ NEW: Send custom lightweight messages like "doubleTap"
    func sendMessage(_ message: [String: Any]) {
        guard WCSession.default.isReachable else {
            print("⚠️ iPhone not reachable")
            return
        }
        
        WCSession.default.sendMessage(message, replyHandler: nil) { error in
            print("❌ sendMessage failed: \(error.localizedDescription)")
        }
    }
    
    // MARK: - WCSessionDelegate
    
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        if let error = error {
            print("⚠️ WCSession activation error: \(error.localizedDescription)")
        } else {
            print("✅ Watch session activated (\(activationState.rawValue))")
        }
    }
    
    func sessionReachabilityDidChange(_ session: WCSession) {
        print("📶 Reachability: \(session.isReachable ? "reachable" : "not reachable")")
    }
}

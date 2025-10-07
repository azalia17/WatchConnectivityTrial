////
////  WatchConnector.swift
////  WatchController
////
////  Created by Azalia Amanda on 06/10/25.
////
//
//import Foundation
//import WatchConnectivity
//
//class iOSConnectivity: NSObject, WCSessionDelegate {
//    //    var session: WCSession
//
//    static let shared = iOSConnectivity()
//
//    init(session: WCSession = .default) {
//        super.init()
//        if WCSession.isSupported() {
//            let session = WCSession.default
//            session.delegate = self
//            session.activate()
//        }
//        //        self.session = session
//        //
//        //        session.delegate = self
//        //        session.activate()
//    }
//
//    func session(
//        _ session: WCSession,
//        activationDidCompleteWith activationState: WCSessionActivationState,
//        error: (any Error)?
//    ) {
//        Task { @MainActor in
//            if activationState == .activated {
//                if session.isWatchAppInstalled {
//                    print(">>> Connected to watch")
//                }
//            }
//        }
//    }
//
//    func sessionDidBecomeInactive(_ session: WCSession) {
//        
//    }
//
//    func sessionDidDeactivate(_ session: WCSession) {
//        
//    }
//
//    func session(_ session: WCSession, didReceiveMessage message: [String: Any])
//    {
//        
//    }
//    
//    func setContext(to payload: [String: Any]) {
//        let session = WCSession.default
//        if session.activationState == .activated {
//            do {
//                try session.updateApplicationContext(payload)
//            } catch {
//                print("Updating context failed")
//            }
//        }
//    }
//    
//    func sendUpdateData(datas: [Data]) {
//        var watchDatas = datas.map { WatchData(gyroX: $0.gyroX, gyroY: $0.gyroY, gyroZ: $0.gyroZ, accelX: $0.accelX, accelY: $0.accelY, accelZ: $0.accelZ) }
//        if let watchData = try? JSONEncoder().encode(watchDatas) {
//            let dataPayload: [String: Any] = ["data": watchData]
//            setContext(to: dataPayload)
//        }
//    }
//}
//
//struct Data {
//    var gyroX: Double
//    var gyroY: Double
//    var gyroZ: Double
//    var accelX: Double
//    var accelY: Double
//    var accelZ: Double
//    
//    init(gyroX: Double, gyroY: Double, gyroZ: Double, accelX: Double, accelY: Double, accelZ: Double) {
//        self.gyroX = gyroX
//        self.gyroY = gyroY
//        self.gyroZ = gyroZ
//        self.accelX = accelX
//        self.accelY = accelY
//        self.accelZ = accelZ
//    }
//}


//
//  iOSConnectivity.swift
//  WatchAppController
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

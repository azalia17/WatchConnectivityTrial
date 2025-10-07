//////
//////  ContentView.swift
//////  WatchAppController Watch App
//////
//////  Created by Azalia Amanda on 02/10/25.
//////
////
////import SwiftUI
////import CoreMotion
////
////struct ContentView: View {
////    let connectivity = WatchOSConnectivity.shared
////    //    let motionManager = CMMotionManager()
////
////    @StateObject private var motionManager = MotionManager()
////        
////    var body: some View {
////        ScrollView {
////            VStack(spacing: 16) {
////                Text("📱 Motion Data")
////                    .font(.headline)
////                    .padding(.top)
////                    
////                Group {
////                    Text("Accelerometer")
////                        .font(.subheadline)
////                        .foregroundStyle(.pink)
////                        
////                    Text("x: \(motionManager.accelX, specifier: "%.2f")")
////                    Text("y: \(motionManager.accelY, specifier: "%.2f")")
////                    Text("z: \(motionManager.accelZ, specifier: "%.2f")")
////                }
////                .frame(maxWidth: .infinity, alignment: .leading)
////                    
////                Divider()
////                    
////                Group {
////                    Text("Gyroscope")
////                        .font(.subheadline)
////                        .foregroundStyle(.mint)
////                        
////                    Text("x: \(motionManager.gyroX, specifier: "%.2f")")
////                    Text("y: \(motionManager.gyroY, specifier: "%.2f")")
////                    Text("z: \(motionManager.gyroZ, specifier: "%.2f")")
////                }
////                .frame(maxWidth: .infinity, alignment: .leading)
////                    
////                Spacer(minLength: 20)
////            }
////            .padding()
////        }
////        .onAppear {
////            motionManager.startUpdates()
////        }
////        .onDisappear {
////            motionManager.stopUpdates()
////        }
////    }
////}
////
////class MotionManager: ObservableObject {
////    private let manager = CMMotionManager()
////    private let queue = OperationQueue()
////        
////    @Published var accelX: Double = 0
////    @Published var accelY: Double = 0
////    @Published var accelZ: Double = 0
////        
////    @Published var gyroX: Double = 0
////    @Published var gyroY: Double = 0
////    @Published var gyroZ: Double = 0
////        
////    func startUpdates() {
////        // ✅ Accelerometer
////        if manager.isAccelerometerAvailable {
////            manager.accelerometerUpdateInterval = 0.1
////            manager
////                .startAccelerometerUpdates(to: queue) { [weak self] data, _ in
////                    guard let data = data else { return }
////                    DispatchQueue.main.async {
////                        self?.accelX = data.acceleration.x
////                        self?.accelY = data.acceleration.y
////                        self?.accelZ = data.acceleration.z
////                    }
////                }
////        }
////            
////        // ✅ Gyroscope
////        if manager.isGyroAvailable {
////            manager.gyroUpdateInterval = 0.1
////            manager.startGyroUpdates(to: queue) { [weak self] data, _ in
////                guard let data = data else { return }
////                DispatchQueue.main.async {
////                    self?.gyroX = data.rotationRate.x
////                    self?.gyroY = data.rotationRate.y
////                    self?.gyroZ = data.rotationRate.z
////                }
////            }
////        } else {
////            print("Gyroscope not available on this watch.")
////        }
////    }
////        
////    func stopUpdates() {
////        manager.stopAccelerometerUpdates()
////        manager.stopGyroUpdates()
////    }
////}
////
////
////#Preview {
////    ContentView()
////}
//
//
//import SwiftUI
//import CoreMotion
//
//struct ContentView: View {
//    let connectivity = WatchOSConnectivity.shared
//    @StateObject private var motionManager = MotionManager()
//    
//    var body: some View {
//        ScrollView {
//            VStack(spacing: 16) {
//                Text("📱 Motion Data")
//                    .font(.headline)
//                    .padding(.top)
//                
//                // Status / log output
//                if !motionManager.statusMessage.isEmpty {
//                    Text(motionManager.statusMessage)
//                        .font(.footnote)
//                        .foregroundColor(.gray)
//                        .multilineTextAlignment(.center)
//                        .padding(.bottom, 8)
//                }
//                
//                Group {
//                    Text("Accelerometer")
//                        .font(.subheadline)
//                        .foregroundStyle(.pink)
//                    
//                    Text("x: \(motionManager.accelX, specifier: "%.2f")")
//                    Text("y: \(motionManager.accelY, specifier: "%.2f")")
//                    Text("z: \(motionManager.accelZ, specifier: "%.2f")")
//                }
//                .frame(maxWidth: .infinity, alignment: .leading)
//                
//                Divider()
//                
//                Group {
//                    Text("Gyroscope")
//                        .font(.subheadline)
//                        .foregroundStyle(.mint)
//                    
//                    Text("x: \(motionManager.gyroX, specifier: "%.2f")")
//                    Text("y: \(motionManager.gyroY, specifier: "%.2f")")
//                    Text("z: \(motionManager.gyroZ, specifier: "%.2f")")
//                }
//                .frame(maxWidth: .infinity, alignment: .leading)
//                
//                Spacer(minLength: 20)
//            }
//            .padding()
//        }
//        .onAppear {
//            motionManager.startUpdates()
//        }
//        .onDisappear {
//            motionManager.stopUpdates()
//        }
//    }
//}
//
//class MotionManager: ObservableObject {
//    private let manager = CMMotionManager()
//    private let queue = OperationQueue()
//    
//    @Published var accelX: Double = 0
//    @Published var accelY: Double = 0
//    @Published var accelZ: Double = 0
//    
//    @Published var gyroX: Double = 0
//    @Published var gyroY: Double = 0
//    @Published var gyroZ: Double = 0
//    
//    @Published var statusMessage: String = ""
//    
//    func startUpdates() {
//        statusMessage = "Starting motion updates..."
//        
//        var messages: [String] = []
//        
//        // Accelerometer
//        if manager.isAccelerometerAvailable {
//            messages.append("Accelerometer ✅")
//            manager.accelerometerUpdateInterval = 0.1
//            manager.startAccelerometerUpdates(to: queue) { [weak self] data, _ in
//                guard let data = data else { return }
//                DispatchQueue.main.async {
//                    self?.accelX = data.acceleration.x
//                    self?.accelY = data.acceleration.y
//                    self?.accelZ = data.acceleration.z
//                }
//            }
//        } else {
//            messages.append("Accelerometer ❌ Not available")
//        }
//        
//        // Gyroscope
//        if manager.isGyroAvailable {
//            messages.append("Gyroscope ✅")
//            manager.gyroUpdateInterval = 0.1
//            manager.startGyroUpdates(to: queue) { [weak self] data, _ in
//                guard let data = data else { return }
//                DispatchQueue.main.async {
//                    self?.gyroX = data.rotationRate.x
//                    self?.gyroY = data.rotationRate.y
//                    self?.gyroZ = data.rotationRate.z
//                }
//            }
//        } else {
//            messages.append("Gyroscope ❌ Not available")
//        }
//        
//        DispatchQueue.main.async {
//            self.statusMessage = messages.joined(separator: "\n")
//        }
//    }
//    
//    func stopUpdates() {
//        manager.stopAccelerometerUpdates()
//        manager.stopGyroUpdates()
//        DispatchQueue.main.async {
//            self.statusMessage = "Stopped motion updates."
//        }
//    }
//}
//
//#Preview {
//    ContentView()
//}


import SwiftUI
import CoreMotion
import WatchConnectivity

struct ContentView: View {
    let connectivity = WatchOSConnectivity.shared
    @StateObject private var motionManager = MotionManager()
    @State private var tapCount = 0

    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("📱 Motion Data")
                    .font(.headline)
                    .padding(.top)
                
                Button(action: {
                    tapCount += 1
                    WatchOSConnectivity.shared.sendMessage(["doubleTap": true])
                }) {
                    Text("Double Tap Me")
                        .padding()
                        .background(Color.blue.opacity(0.3))
                        .cornerRadius(10)
                }
                .handGestureShortcut(.primaryAction)
                
                Text("Tap Count: \(tapCount)")
                    .font(.title2)
                
                if !motionManager.statusMessage.isEmpty {
                    Text(motionManager.statusMessage)
                        .font(.footnote)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 8)
                }
                
                Group {
                    Text("Accelerometer")
                        .font(.subheadline)
                        .foregroundStyle(.pink)
                    Text("x: \(motionManager.accelX, specifier: "%.2f")")
                    Text("y: \(motionManager.accelY, specifier: "%.2f")")
                    Text("z: \(motionManager.accelZ, specifier: "%.2f")")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Divider()
                
                Group {
                    Text("Gyroscope")
                        .font(.subheadline)
                        .foregroundStyle(.mint)
                    Text("x: \(motionManager.gyroX, specifier: "%.2f")")
                    Text("y: \(motionManager.gyroY, specifier: "%.2f")")
                    Text("z: \(motionManager.gyroZ, specifier: "%.2f")")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer(minLength: 20)
            }
            .padding()
        }
        .onAppear { motionManager.startUpdates() }
        .onDisappear { motionManager.stopUpdates() }
        //        .handGestureShortcut(.primaryAction)
    }
}
//
//class MotionManager: ObservableObject {
//    private let manager = CMMotionManager()
//    private let queue = OperationQueue()
//    
//    @Published var accelX: Double = 0
//    @Published var accelY: Double = 0
//    @Published var accelZ: Double = 0
//    
//    @Published var gyroX: Double = 0
//    @Published var gyroY: Double = 0
//    @Published var gyroZ: Double = 0
//    
//    @Published var statusMessage: String = ""
//    
//    func startUpdates() {
//        var messages: [String] = []
//        
//        // ✅ Use DeviceMotion if possible
//        if manager.isDeviceMotionAvailable {
//            messages.append("Using DeviceMotion ✅")
//            manager.deviceMotionUpdateInterval = 0.1
//            manager.startDeviceMotionUpdates(to: queue) { [weak self] data, _ in
//                guard let data = data else { return }
//                DispatchQueue.main.async {
//                    self?.accelX = data.userAcceleration.x
//                    self?.accelY = data.userAcceleration.y
//                    self?.accelZ = data.userAcceleration.z
//                    
//                    self?.gyroX = data.rotationRate.x
//                    self?.gyroY = data.rotationRate.y
//                    self?.gyroZ = data.rotationRate.z
//                }
//            }
//        } else {
//            messages.append("DeviceMotion ❌ Not available")
//            // Fallback: Accelerometer
//            if manager.isAccelerometerAvailable {
//                messages.append("Accelerometer ✅")
//                manager.accelerometerUpdateInterval = 0.1
//                manager.startAccelerometerUpdates(to: queue) { [weak self] data, _ in
//                    guard let data = data else { return }
//                    DispatchQueue.main.async {
//                        self?.accelX = data.acceleration.x
//                        self?.accelY = data.acceleration.y
//                        self?.accelZ = data.acceleration.z
//                    }
//                }
//            } else {
//                messages.append("Accelerometer ❌ Not available")
//            }
//            
//            // Fallback: Gyro
//            if manager.isGyroAvailable {
//                messages.append("Gyroscope ✅")
//                manager.gyroUpdateInterval = 0.1
//                manager.startGyroUpdates(to: queue) { [weak self] data, _ in
//                    guard let data = data else { return }
//                    DispatchQueue.main.async {
//                        self?.gyroX = data.rotationRate.x
//                        self?.gyroY = data.rotationRate.y
//                        self?.gyroZ = data.rotationRate.z
//                    }
//                }
//            } else {
//                messages.append("Gyroscope ❌ Not available")
//            }
//        }
//        
//        DispatchQueue.main.async {
//            self.statusMessage = messages.joined(separator: "\n")
//        }
//    }
//    
//    func stopUpdates() {
//        manager.stopDeviceMotionUpdates()
//        manager.stopAccelerometerUpdates()
//        manager.stopGyroUpdates()
//        DispatchQueue.main.async {
//            self.statusMessage = "Stopped motion updates."
//        }
//    }
//}
//
//#Preview {
//    ContentView()
//}

//
//  MotionManager.swift
//  WatchAppController Watch App
//
//  Created by Azalia Amanda on 06/10/25.
//

//import Foundation
//import CoreMotion
//import WatchConnectivity
//
//class MotionManager: ObservableObject {
//    private let manager = CMMotionManager()
//    private let queue = OperationQueue()
//    
//    @Published var accelX: Double = 0
//    @Published var accelY: Double = 0
//    @Published var accelZ: Double = 0
//    
//    @Published var gyroX: Double = 0
//    @Published var gyroY: Double = 0
//    @Published var gyroZ: Double = 0
//    
//    @Published var statusMessage: String = ""
//    
//    private let connectivity = WatchOSConnectivity.shared
//    
//    func startUpdates() {
//        var messages: [String] = []
//        
//        if manager.isDeviceMotionAvailable {
//            messages.append("Using DeviceMotion ✅")
//            manager.deviceMotionUpdateInterval = 0.1
//            manager.startDeviceMotionUpdates(to: queue) { [weak self] data, _ in
//                guard let self = self, let data = data else { return }
//                
//                let accel = data.userAcceleration
//                let gyro = data.rotationRate
//                
//                DispatchQueue.main.async {
//                    self.accelX = accel.x
//                    self.accelY = accel.y
//                    self.accelZ = accel.z
//                    
//                    self.gyroX = gyro.x
//                    self.gyroY = gyro.y
//                    self.gyroZ = gyro.z
//                }
//                
//                // 🔄 Send to iPhone
//                self.connectivity.sendMotionData(
//                    accel: accel,
//                    gyro: gyro
//                )
//            }
//        } else {
//            messages.append("DeviceMotion ❌ Not available")
//        }
//        
//        DispatchQueue.main.async {
//            self.statusMessage = messages.joined(separator: "\n")
//        }
//    }
//    
//    func stopUpdates() {
//        manager.stopDeviceMotionUpdates()
//        manager.stopAccelerometerUpdates()
//        manager.stopGyroUpdates()
//        DispatchQueue.main.async {
//            self.statusMessage = "Stopped motion updates."
//        }
//    }
//}

import CoreMotion
import WatchKit
import Foundation
import WatchConnectivity

class MotionManager: NSObject, ObservableObject, WKExtendedRuntimeSessionDelegate {
    func extendedRuntimeSession(
        _ extendedRuntimeSession: WKExtendedRuntimeSession,
        didInvalidateWith reason: WKExtendedRuntimeSessionInvalidationReason,
        error: (any Error)?
    ) {
        
    }
    // 🆕 Conform to WKExtendedRuntimeSessionDelegate
    private let workoutManager = WorkoutManager()

    private let manager = CMMotionManager()
    private let queue = OperationQueue()
    
    @Published var accelX: Double = 0
    @Published var accelY: Double = 0
    @Published var accelZ: Double = 0
    
    @Published var gyroX: Double = 0
    @Published var gyroY: Double = 0
    @Published var gyroZ: Double = 0
    
    @Published var statusMessage: String = ""
    
    private let connectivity = WatchOSConnectivity.shared
    
    // 🆕 Extended runtime session
    private var runtimeSession: WKExtendedRuntimeSession?

    func startUpdates() {
        var messages: [String] = []

        // 🏥 Request HealthKit authorization first
        workoutManager.requestAuthorization { [weak self] success in
            guard let self = self else { return }
            if success {
                self.workoutManager.startWorkout()
            }

            // 🆕 Start the extended runtime session
            self.runtimeSession = WKExtendedRuntimeSession()
            self.runtimeSession?.delegate = self
            self.runtimeSession?.start()

            // ✅ Proceed with motion updates
            if self.manager.isDeviceMotionAvailable {
                messages.append("Using DeviceMotion ✅")
                self.manager.deviceMotionUpdateInterval = 0.1
                self.manager
                    .startDeviceMotionUpdates(
                        using: .xArbitraryZVertical,
                        to: self.queue
                    ) {
                        [weak self] data,
                        _ in
                        guard let self = self,
                              let data = data else { return }

                        let accel = data.userAcceleration
                        let gyro = data.rotationRate

                        DispatchQueue.main.async {
                            self.accelX = accel.x
                            self.accelY = accel.y
                            self.accelZ = accel.z

                            self.gyroX = gyro.x
                            self.gyroY = gyro.y
                            self.gyroZ = gyro.z
                        }

                        //                    self.connectivity.sendMotionData(accel: accel, gyro: gyro)
                        self.connectivity
                            .sendMotionData(accel: accel, gyro: gyro)

                        // 🧠 Naive double-tap detection example
                        let threshold = 2.0
                        if abs(accel.x) > threshold || abs(accel.y) > threshold || abs(accel.z) > threshold {
                            print(
                                "👋 Detected sudden motion — sending double tap!"
                            )
                            WatchOSConnectivity.shared
                                .sendMessage(["doubleTap": true])
                        }
                    }
            } else {
                messages.append("DeviceMotion ❌ Not available")
            }

            DispatchQueue.main.async {
                self.statusMessage = messages.joined(separator: "\n")
            }
        }
    }

    
    //    func startUpdates() {
    //        var messages: [String] = []
    //        
    //        // 🏥 Request HealthKit + start workout session
    //        workoutManager.requestAuthorization()
    //        workoutManager.startWorkout()
    //        
    //        // 🆕 Start the extended runtime session
    //        runtimeSession = WKExtendedRuntimeSession()
    //        runtimeSession?.delegate = self
    //        runtimeSession?.start()
    //        
    //        if manager.isDeviceMotionAvailable {
    //            messages.append("Using DeviceMotion ✅")
    //            manager.deviceMotionUpdateInterval = 0.1
    //            manager.startDeviceMotionUpdates(using: .xArbitraryZVertical, to: queue) { [weak self] data, _ in // 🆕 Better orientation mode
    //                guard let self = self, let data = data else { return }
    //                
    //                let accel = data.userAcceleration
    //                let gyro = data.rotationRate
    //                
    //                DispatchQueue.main.async {
    //                    self.accelX = accel.x
    //                    self.accelY = accel.y
    //                    self.accelZ = accel.z
    //                    
    //                    self.gyroX = gyro.x
    //                    self.gyroY = gyro.y
    //                    self.gyroZ = gyro.z
    //                }
    //                
    //                // 🔄 Send to iPhone
    //                self.connectivity.sendMotionData(
    //                    accel: accel,
    //                    gyro: gyro
    //                )
    //            }
    //        } else {
    //            messages.append("DeviceMotion ❌ Not available")
    //        }
    //        
    //        DispatchQueue.main.async {
    //            self.statusMessage = messages.joined(separator: "\n")
    //        }
    //    }
    
    func stopUpdates() {
        manager.stopDeviceMotionUpdates()
        manager.stopAccelerometerUpdates()
        manager.stopGyroUpdates()
        
        // ⛔️ Stop runtime + workout session
        runtimeSession?.invalidate()
        runtimeSession = nil
        workoutManager.endWorkout()

        DispatchQueue.main.async {
            self.statusMessage = "Stopped motion updates."
        }
    }
    
    // MARK: - 🆕 WKExtendedRuntimeSessionDelegate
    
    func extendedRuntimeSessionDidStart(_ session: WKExtendedRuntimeSession) {
        print("✅ Extended runtime session started")
    }

    func extendedRuntimeSessionWillExpire(_ session: WKExtendedRuntimeSession) {
        print("⚠️ Extended runtime session will expire soon")
        DispatchQueue.main.async {
            self.statusMessage = "Runtime session expiring..."
        }
        stopUpdates()
    }

    func extendedRuntimeSessionDidInvalidate(
        _ session: WKExtendedRuntimeSession
    ) {
        print("❌ Extended runtime session invalidated")
        DispatchQueue.main.async {
            self.statusMessage = "Runtime session ended."
        }
    }
    
    
}

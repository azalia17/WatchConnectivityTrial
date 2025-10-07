////
////  ContentView.swift
////  WatchController
////
////  Created by Azalia Amanda on 02/10/25.
////
//
//import SwiftUI
//
//struct ContentView: View {
//    let connectivity = iOSConnectivity.shared
//    
//    var body: some View {
//        ScrollView {
//            VStack(spacing: 16) {
//                Text("📱 Motion Data")
//                    .font(.headline)
//                    .padding(.top)
//                
//                Group {
//                    Text("Accelerometer")
//                        .font(.subheadline)
//                        .foregroundStyle(.pink)
//                    Text("x: \(connectivity., specifier: "%.2f")")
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
//    }
//}
//
//#Preview {
//    ContentView()
//}


//
//  ContentView.swift
//  WatchController
//
//  Created by Azalia Amanda on 02/10/25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject private var connectivity = iOSConnectivity.shared
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("📲 Received Motion Data from Watch")
                    .font(.headline)
                    .padding(.top)
                
                Text("Double Taps: \(connectivity.tapCount)")
                    .font(.title)
                    .bold()
                    .padding(.bottom)
                
                // ✅ Status / connection indicator
                if connectivity.latestAccel.isEmpty && connectivity.latestGyro.isEmpty {
                    Text("Waiting for data from Watch ⏳")
                        .foregroundColor(.gray)
                        .font(.footnote)
                }
                
                // ✅ Accelerometer Section
                Group {
                    Text("Accelerometer")
                        .font(.subheadline)
                        .foregroundStyle(.pink)
                    
                    Text("x: \(connectivity.latestAccel["x"] ?? 0, specifier: "%.2f")")
                    Text("y: \(connectivity.latestAccel["y"] ?? 0, specifier: "%.2f")")
                    Text("z: \(connectivity.latestAccel["z"] ?? 0, specifier: "%.2f")")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Divider()
                
                // ✅ Gyroscope Section
                Group {
                    Text("Gyroscope")
                        .font(.subheadline)
                        .foregroundStyle(.mint)
                    
                    Text("x: \(connectivity.latestGyro["x"] ?? 0, specifier: "%.2f")")
                    Text("y: \(connectivity.latestGyro["y"] ?? 0, specifier: "%.2f")")
                    Text("z: \(connectivity.latestGyro["z"] ?? 0, specifier: "%.2f")")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer(minLength: 20)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}

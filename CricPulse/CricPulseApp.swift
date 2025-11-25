//
//  CricPulseApp.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//

import SwiftUI
import Firebase

@main
struct CricPulseApp: App {

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .preferredColorScheme(.dark)
        }
    }
}


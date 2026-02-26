//
//  TrackCNCApp.swift
//  TrackCNC
//
//  Created by Sunny Chen on 11/30/24.
//

import SwiftUI
import FirebaseCore

@main
struct TrackCNCApp: App {
    
    @State private var authManager: AuthManager // <-- Create a state managed authManager property

    init() {
        FirebaseApp.configure()
        authManager = AuthManager() // <-- Initialize the authManager property (needs to be done after FirebaseApp.configure())
    }
    
    var body: some Scene {
        WindowGroup {
            if authManager.isSplashScreenVisible {
                // Show SplashScreenView first
                SplashScreenView()
            } else if authManager.user != nil {
                // If user is logged in, show ContentView
                ContentView()
                    .environment(authManager) // Pass authManager as an environment object
            } else {
                // Otherwise, show LoginView
                LoginView()
                    .environment(authManager)
            }
        }
    }
}


//
//  LoginView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 11/30/24.
//


import SwiftUI

struct LoginView: View {
    
    @Environment(AuthManager.self) var authManager // Access the authManager from the environment
    
    @State private var email: String = ""
    @State private var password: String = ""
    
    var body: some View {
        VStack {
            Image(systemName: "gearshape.arrow.trianglehead.2.clockwise.rotate.90") // Replace with your app logo
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                .foregroundColor(.blue)
                .symbolEffect(.rotate)
                .symbolEffect(.breathe)
            
            Text("Welcome to TrackCNC!")
                .font(.largeTitle)
                .foregroundColor(.primary)
                .padding(.top, 20)
            
            Text("Sunny Chen Z23304224")
                .font(.title)
                .foregroundColor(.primary)
                .padding(.top, 10)
            
            // Email + password fields
            VStack {
                TextField("Email", text: $email)
                SecureField("Password", text: $password)
            }
            // Style text fields (applies to both text field within the VStack)
            .textFieldStyle(.roundedBorder)
            // Not auto capitalization (can be annoying for email and passwords
            .textInputAutocapitalization(.never)
            .padding(40)
            
            // Sign up + Login buttons
            HStack {
                Button("Sign Up") {
                    print("sign up user: \(email), \(password)")
                    // TODO: Sign up user
                    // Sign up user via authManager
                    authManager.signUp(email: email, password: password)
                    
                }
                .buttonStyle(.borderedProminent) // Style button
                
                Button("Login") {
                    print("Login user: \(email), \(password)")
                    
                    // TODO: Login user
                    // Sign in user via authManager
                    authManager.signIn(email: email, password: password)
                    
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

#Preview {
    LoginView()
        .environment(AuthManager()) // For the preview to work, pass an instance of AuthManager into the environment
}

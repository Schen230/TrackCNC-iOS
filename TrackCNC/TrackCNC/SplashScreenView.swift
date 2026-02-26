//
//  SplashScreenView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 11/30/24.
//


import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false
    @State private var logoScale: CGFloat = 0.8
    @State private var opacity: Double = 0.5

    var body: some View {
        if isActive {
            ContentView()
        } else {
            VStack {
                Image(systemName: "gearshape.arrow.trianglehead.2.clockwise.rotate.90")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 275, height: 275)
                    .scaleEffect(logoScale)
                    .foregroundColor(.blue)
                    .onAppear {
                        withAnimation(.easeIn(duration: 1.0)) {
                            self.logoScale = 1.0
                        }
                    }
                    .symbolEffect(.rotate)
                    .symbolEffect(.breathe)
                
                Spacer()
                    .frame(height: 50)
                
                Text("TrackCNC")
                    .font(Font.system(size: 40, design: .default))
                    .fontWeight(.bold)
                    .opacity(opacity)
                    .onAppear {
                        withAnimation(.easeIn(duration: 1.2)) {
                            self.opacity = 1.0
                        }
                    }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

struct SplashScreenView_Previews: PreviewProvider {
    static var previews: some View {
        SplashScreenView()
    }
}

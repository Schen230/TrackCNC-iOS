//
//  FloatingAddButton.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//

import SwiftUI

struct FloatingAddButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "plus.circle.fill")
                .resizable()
                .frame(width: 60, height: 60)
                .foregroundColor(.blue)
                .shadow(radius: 4)
        }
        .padding([.bottom], 20)
        .padding([.trailing], 25)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
    }
}

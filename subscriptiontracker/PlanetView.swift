//
//  PlanetView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct PlanetView: View {
    @State private var rotation: Double = 0
    
    var body: some View {
        ZStack {
            // Orbiting ring
            Circle()
                .stroke(Color.purple.opacity(0.3), lineWidth: 1)
                .frame(width: 220, height: 220)
                .rotationEffect(.degrees(rotation))
            
            // Orbiting dots - 4 dots at corners
            ForEach(0..<4) { index in
                Circle()
                    .fill(Color.white)
                    .frame(width: 6, height: 6)
                    .offset(x: 110)
                    .rotationEffect(.degrees(Double(index) * 90 + rotation))
            }
            
            // Main planet - larger size to match image
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 1.0, green: 0.6, blue: 0.2),
                            Color(red: 1.0, green: 0.4, blue: 0.6)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(width: 120, height: 120)
                .shadow(color: Color.orange.opacity(0.5), radius: 30, x: 0, y: 0)
        }
        .onAppear {
            withAnimation(.linear(duration: 25).repeatForever(autoreverses: false)) {
                rotation = 360
            }
        }
    }
}


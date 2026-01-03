//
//  PlanetView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct PlanetView: View {
    let theme: PlanetTheme
    
    var body: some View {
        ZStack {
            // Rings
            if theme == .moon {
                Circle()
                    .stroke(ringColor.opacity(0.3), lineWidth: 1)
                    .frame(width: 220, height: 220)
                Circle()
                    .stroke(ringColor.opacity(0.2), lineWidth: 1)
                    .frame(width: 200, height: 200)
            } else {
                Circle()
                    .stroke(ringColor.opacity(0.3), lineWidth: 1)
                    .frame(width: 220, height: 220)
            }
            
            // Orbiting elements
            if theme != .moon {
                ForEach(Array(0..<orbitingCount), id: \.self) { index in
                    let angle = Double(index) * (360.0 / Double(orbitingCount))
                    orbitingElement(at: index)
                        .offset(x: 110)
                        .rotationEffect(.degrees(angle))
                        .rotationEffect(.degrees(theme == .heart ? -angle : 0))
                }
            }
            
            // Main planet
            planetBody
                .frame(width: 120, height: 120)
                .shadow(color: shadowColor.opacity(0.5), radius: 30, x: 0, y: 0)
        }
    }
    
    // MARK: - Theme-specific properties
    
    private var ringColor: Color {
        switch theme {
        case .sun: return .purple
        case .heart: return .pink
        case .moon: return .blue
        }
    }
    
    private var orbitingCount: Int {
        switch theme {
        case .sun: return 4
        case .heart: return 4
        case .moon: return 0
        }
    }
    
    @ViewBuilder
    private func orbitingElement(at index: Int) -> some View {
        switch theme {
        case .sun:
            Circle()
                .fill(Color.white)
                .frame(width: sunSizes[index % sunSizes.count], height: sunSizes[index % sunSizes.count])
        case .heart:
            HeartShape()
                .fill(Color.pink)
                .frame(width: heartSizes[index % heartSizes.count], height: heartSizes[index % heartSizes.count])
        case .moon:
            EmptyView()
        }
    }
    
    private var sunSizes: [CGFloat] {
        [8, 12, 10, 14]
    }
    
    private var heartSizes: [CGFloat] {
        [22, 24, 26, 28]
    }
    
    @ViewBuilder
    private var planetBody: some View {
        switch theme {
        case .sun:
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
        case .heart:
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 1.0, green: 0.4, blue: 0.6),
                            Color(red: 1.0, green: 0.2, blue: 0.4)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        case .moon:
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.95, green: 0.95, blue: 0.98),
                                Color(red: 0.85, green: 0.85, blue: 0.9)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Circle()
                    .fill(Color(red: 0.7, green: 0.7, blue: 0.75))
                    .frame(width: 25, height: 25)
                    .offset(x: -15, y: -10)
                
                Circle()
                    .fill(Color(red: 0.75, green: 0.75, blue: 0.8))
                    .frame(width: 18, height: 18)
                    .offset(x: 20, y: 15)
                
                Circle()
                    .fill(Color(red: 0.7, green: 0.7, blue: 0.75))
                    .frame(width: 15, height: 15)
                    .offset(x: -25, y: 20)
                
                Circle()
                    .fill(Color(red: 0.72, green: 0.72, blue: 0.77))
                    .frame(width: 12, height: 12)
                    .offset(x: 10, y: -25)
                
                Circle()
                    .fill(Color(red: 0.68, green: 0.68, blue: 0.73))
                    .frame(width: 20, height: 20)
                    .offset(x: 0, y: 10)
            }
        }
    }
    
    private var shadowColor: Color {
        switch theme {
        case .sun: return .orange
        case .heart: return .pink
        case .moon: return .blue
        }
    }
}

struct HeartShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height

        // Scale to fit nicely
        let scale: CGFloat = min(width, height) / 24.0
        let xOffset = width / 2
        let yOffset = height / 2

        // Wider heart shape coordinates (scaled)
        path.move(to: CGPoint(x: xOffset, y: yOffset + 5 * scale))

        // Left curve (left lobe) - made wider
        path.addCurve(
            to: CGPoint(x: xOffset - 7.5 * scale, y: yOffset - 7 * scale),
            control1: CGPoint(x: xOffset - 6 * scale, y: yOffset + 2 * scale),
            control2: CGPoint(x: xOffset - 7.5 * scale, y: yOffset - 3 * scale)
        )

        // Left top curve - made wider
        path.addCurve(
            to: CGPoint(x: xOffset, y: yOffset - 9 * scale),
            control1: CGPoint(x: xOffset - 7.5 * scale, y: yOffset - 11 * scale),
            control2: CGPoint(x: xOffset - 3.5 * scale, y: yOffset - 11 * scale)
        )

        // Right top curve - made wider
        path.addCurve(
            to: CGPoint(x: xOffset + 7.5 * scale, y: yOffset - 7 * scale),
            control1: CGPoint(x: xOffset + 3.5 * scale, y: yOffset - 11 * scale),
            control2: CGPoint(x: xOffset + 7.5 * scale, y: yOffset - 11 * scale)
        )

        // Right curve (right lobe) - made wider
        path.addCurve(
            to: CGPoint(x: xOffset, y: yOffset + 5 * scale),
            control1: CGPoint(x: xOffset + 7.5 * scale, y: yOffset - 3 * scale),
            control2: CGPoint(x: xOffset + 6 * scale, y: yOffset + 2 * scale)
        )

        path.closeSubpath()
        return path
    }
}
